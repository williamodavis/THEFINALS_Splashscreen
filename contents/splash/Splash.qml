import QtQuick
import QtQuick.Effects

Item {
    id: root
    property int stage: 0

    Rectangle {
        id: background
        anchors.fill: parent
        color: "#000000"

        Item {
            id: logoContainer
            width: 150
            height: 150
            anchors.bottom: parent.bottom
            anchors.right: parent.right
            anchors.margins: 60
            Image {
                source: "images/logo_outer.png"
                anchors.fill: parent
                fillMode: Image.PreserveAspectFit
                opacity: 0.15
            }
            Image {
                source: "images/logo_inner.png"
                anchors.fill: parent
                fillMode: Image.PreserveAspectFit
                opacity: 0.15
            }
            Image {
                id: maskOuter
                source: "images/logo_outer.png"
                anchors.fill: parent
                fillMode: Image.PreserveAspectFit
                visible: false
                layer.enabled: true
            }
            Image {
                id: maskInner
                source: "images/logo_inner.png"
                anchors.fill: parent
                fillMode: Image.PreserveAspectFit
                visible: false
                layer.enabled: true
            }

            Item {
                id: sweepContainerOuter
                anchors.fill: parent
                visible: false
                layer.enabled: true

                Rectangle {
                    id: scanner1Rect
                    width: 50
                    height: 250
                    y: -50
                    x: -150
                    rotation: 13
                    color: "#D0D0D0"
                }
            }
            MultiEffect {
                source: sweepContainerOuter
                anchors.fill: parent
                maskEnabled: true
                maskSource: maskOuter
            }

            Item {
                id: sweepContainerInner
                anchors.fill: parent
                visible: false
                layer.enabled: true

                Rectangle {
                    id: scanner2Rect
                    width: 40
                    height: 250
                    y: -50
                    x: -150
                    rotation: 13
                    color: "#D0D0D0"
                }
            }
            MultiEffect {
                source: sweepContainerInner
                anchors.fill: parent
                maskEnabled: true
                maskSource: maskInner
            }
        }
    }

    Timer {
        id: choppyTimer
        interval: 50
        running: true
        repeat: true
        property int timeElapsed: 0
        property int loopDuration: 1050

        onTriggered: {
            timeElapsed += interval;

            if (timeElapsed >= loopDuration) {
                timeElapsed -= loopDuration;
            }
            if (timeElapsed <= 600) {
                var pct1 = timeElapsed / 600.0;
                scanner1Rect.x = -150 + (250 * pct1);
            }
            else if (timeElapsed <= 1000) {
                var pct2 = (timeElapsed - 600) / 400.0;
                scanner1Rect.x = 100 + (83 * pct2);
            }
            else {
                scanner1Rect.x = 300;
            }
            if (timeElapsed >= 290 && timeElapsed <= 915) {
                var pctInner1 = (timeElapsed - 290) / 625.0;
                scanner2Rect.x = -150 + (260 * pctInner1);
            }
            else if (timeElapsed > 915 && timeElapsed <= 1125) {
                var pctInner2 = (timeElapsed - 915) / 210.0;
                scanner2Rect.x = 110 + (70 * pctInner2);
            }
            else if (timeElapsed < 290) {
                scanner2Rect.x = -150;
            }
            else {
                scanner2Rect.x = 300;
            }
        }
    }
}
