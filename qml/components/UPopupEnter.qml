import QtQuick
import Unisic.Kit

// The enter transition of the flyouts and dialogs that had none
// (`enter: UPopupEnter {}`): a short fade with a slight grow, so a popup
// visibly comes from somewhere instead of blinking in. The menus and combos
// keep their own fade in and out. No exit here: `visible` would stay true
// through it for anything that waits on a popup to close.
Transition {
    NumberAnimation { property: "opacity"; from: 0; to: 1; duration: Theme.animFast; easing.type: Easing.OutCubic }
    NumberAnimation { property: "scale"; from: 0.96; to: 1; duration: Theme.animFast; easing.type: Easing.OutCubic }
}
