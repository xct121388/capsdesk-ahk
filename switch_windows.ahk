#Requires AutoHotkey v2.0
#SingleInstance Force

CoordMode("Mouse", "Screen")

; CapsLock: short press → Win+Space (switch input method)
;           long press (0.8s+) → CapsLock toggle
$CapsLock:: {
    if (KeyWait("CapsLock", "T0.8")) {
        Send "#{Space}"
    } else {
        SetCapsLockState(!GetKeyState("CapsLock", "T"))
    }
}

; Mouse wheel on taskbar → switch virtual desktop
~WheelUp:: {
    if IsOnTaskbar()
        Send "^#{Left}"
}

~WheelDown:: {
    if IsOnTaskbar()
        Send "^#{Right}"
}

IsOnTaskbar() {
    MouseGetPos(&mx, &my)
    ; Check primary taskbar
    if WinExist("ahk_class Shell_TrayWnd") {
        WinGetPos(&tx, &ty, &tw, &th, "ahk_class Shell_TrayWnd")
        if (mx >= tx && mx < tx+tw && my >= ty && my < ty+th)
            return true
    }
    ; Check secondary taskbar (multi-monitor)
    if WinExist("ahk_class Shell_SecondaryTrayWnd") {
        WinGetPos(&tx, &ty, &tw, &th, "ahk_class Shell_SecondaryTrayWnd")
        if (mx >= tx && mx < tx+tw && my >= ty && my < ty+th)
            return true
    }
    return false
}
