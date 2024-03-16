From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasmashell needs long to start (Plasma6)
Date: Sat, 16 Mar 2024 12:24:12 +0000
Message-ID: <294595.c2001971485@nixpkgs.nixlore.dev>
In-Reply-To: <294595@nixpkgs.nixlore.dev>
References: <294595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294595#issuecomment-2001971485
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the output from `journalctl --user -b0` from the login time:
```
Mär 16 13:03:46 Ni systemd[3156]: Starting KDE Configuration Module Initialization (Phase 1)...
Mär 16 13:03:46 Ni kcminit_startup[3227]: Initializing  "/nix/store/q1rjc139mxdbfgqrkhkfpjxgzkzajfnm-plasma-desktop-6.0.2/lib/qt-6/plugins/plasma/kcms/systemsettings/kcm_touchpad.so"
Mär 16 13:03:46 Ni kcminit_startup[3227]: kcm_touchpad: Using X11 backend
Mär 16 13:03:46 Ni systemd[3156]: Finished KDE Configuration Module Initialization (Phase 1).
Mär 16 13:03:46 Ni systemd[3156]: Started KDE Session Management Server.
Mär 16 13:03:46 Ni systemd[3156]: Starting KDE Plasma Workspace...
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): AOC Q27G2G4 (DFP-0): connected
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): AOC Q27G2G4 (DFP-0): Internal TMDS
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): AOC Q27G2G4 (DFP-0): 600.0 MHz maximum pixel clock
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0):
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): AOC U34G2G4R3 (DFP-1): connected
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): AOC U34G2G4R3 (DFP-1): Internal TMDS
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): AOC U34G2G4R3 (DFP-1): 600.0 MHz maximum pixel clock
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0):
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): DFP-2: disconnected
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): DFP-2: Internal DisplayPort
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): DFP-2: 1440.0 MHz maximum pixel clock
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0):
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): DFP-3: disconnected
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): DFP-3: Internal TMDS
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): DFP-3: 165.0 MHz maximum pixel clock
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0):
Mär 16 13:03:46 Ni kwin_x11[3277]: kwin_xkbcommon: XKB: inet:323:58: unrecognized keysym "XF86EmojiPicker"
Mär 16 13:03:46 Ni kwin_x11[3277]: kwin_xkbcommon: XKB: inet:324:58: unrecognized keysym "XF86Dictate"
Mär 16 13:03:46 Ni kwin_x11[3277]: kwin_xkbcommon: XKB: inet:325:58: unrecognized keysym "XF86CameraAccessEnable"
Mär 16 13:03:46 Ni kwin_x11[3277]: kwin_xkbcommon: XKB: inet:326:58: unrecognized keysym "XF86CameraAccessDisable"
Mär 16 13:03:46 Ni kwin_x11[3277]: kwin_xkbcommon: XKB: inet:327:58: unrecognized keysym "XF86CameraAccessToggle"
Mär 16 13:03:46 Ni kwin_x11[3277]: kwin_xkbcommon: XKB: inet:357:58: unrecognized keysym "XF86NextElement"
Mär 16 13:03:46 Ni kwin_x11[3277]: kwin_xkbcommon: XKB: inet:358:58: unrecognized keysym "XF86PreviousElement"
Mär 16 13:03:46 Ni kwin_x11[3277]: kwin_xkbcommon: XKB: inet:359:58: unrecognized keysym "XF86AutopilotEngageToggle"
Mär 16 13:03:46 Ni kwin_x11[3277]: kwin_xkbcommon: XKB: inet:360:58: unrecognized keysym "XF86MarkWaypoint"
Mär 16 13:03:46 Ni kwin_x11[3277]: kwin_xkbcommon: XKB: inet:361:58: unrecognized keysym "XF86Sos"
Mär 16 13:03:46 Ni kwin_x11[3277]: kwin_xkbcommon: XKB: inet:362:58: unrecognized keysym "XF86NavChart"
Mär 16 13:03:46 Ni kwin_x11[3277]: kwin_xkbcommon: XKB: inet:363:58: unrecognized keysym "XF86FishingChart"
Mär 16 13:03:46 Ni kwin_x11[3277]: kwin_xkbcommon: XKB: inet:364:58: unrecognized keysym "XF86SingleRangeRadar"
Mär 16 13:03:46 Ni kwin_x11[3277]: kwin_xkbcommon: XKB: inet:365:58: unrecognized keysym "XF86DualRangeRadar"
Mär 16 13:03:46 Ni kwin_x11[3277]: kwin_xkbcommon: XKB: inet:366:58: unrecognized keysym "XF86RadarOverlay"
Mär 16 13:03:46 Ni kwin_x11[3277]: kwin_xkbcommon: XKB: inet:367:58: unrecognized keysym "XF86TraditionalSonar"
Mär 16 13:03:46 Ni kwin_x11[3277]: kwin_xkbcommon: XKB: inet:368:58: unrecognized keysym "XF86ClearvuSonar"
Mär 16 13:03:46 Ni kwin_x11[3277]: kwin_xkbcommon: XKB: inet:369:58: unrecognized keysym "XF86SidevuSonar"
Mär 16 13:03:46 Ni kwin_x11[3277]: kwin_xkbcommon: XKB: inet:370:58: unrecognized keysym "XF86NavInfo"
Mär 16 13:03:46 Ni kded6[3276]: QDBusObjectPath: invalid path "/modules/plasma-session-shortcuts"
Mär 16 13:03:46 Ni kded6[3276]: kf.dbusaddons: The kded module name "plasma-session-shortcuts" is invalid!
Mär 16 13:03:46 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Activating via systemd: service name='ca.desrt.dconf' unit='dconf.service' requested by ':1.17' (uid=1001 pid=3276 comm="/nix/store/mmgpxnpdjbz2bp8mr9mkrgvxhm8w8rwl-kded-6" label="kernel")
Mär 16 13:03:46 Ni systemd[3156]: Starting User preferences database...
Mär 16 13:03:46 Ni systemd[3156]: Started KDE Window Manager.
Mär 16 13:03:46 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Successfully activated service 'ca.desrt.dconf'
Mär 16 13:03:46 Ni systemd[3156]: Started User preferences database.
Mär 16 13:03:46 Ni kded6[3276]: org.kde.plasma.printmanager.kded: unable to register service to dbus
Mär 16 13:03:46 Ni kded6[3276]: kcm_touchpad: Using X11 backend
Mär 16 13:03:46 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Activating via systemd: service name='org.kde.KScreen' unit='plasma-kscreen.service' requested by ':1.12' (uid=1001 pid=3276 comm="/nix/store/mmgpxnpdjbz2bp8mr9mkrgvxhm8w8rwl-kded-6" label="kernel")
Mär 16 13:03:46 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Activating via systemd: service name='org.bluez.obex' unit='dbus-org.bluez.obex.service' requested by ':1.12' (uid=1001 pid=3276 comm="/nix/store/mmgpxnpdjbz2bp8mr9mkrgvxhm8w8rwl-kded-6" label="kernel")
Mär 16 13:03:46 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Activating via systemd: service name='org.kde.ActivityManager' unit='plasma-kactivitymanagerd.service' requested by ':1.16' (uid=1001 pid=3297 comm="/nix/store/5xr7dyja7b0r4dsiavlx8ff04wrwmasz-plasma" label="kernel")
Mär 16 13:03:46 Ni systemd[3156]: Starting Bluetooth OBEX service...
Mär 16 13:03:46 Ni systemd[3156]: Starting KScreen...
Mär 16 13:03:46 Ni systemd[3156]: Starting KActivityManager Activity manager Service...
Mär 16 13:03:46 Ni obexd[3338]: OBEX daemon 5.72
Mär 16 13:03:46 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Successfully activated service 'org.bluez.obex'
Mär 16 13:03:46 Ni systemd[3156]: Started Bluetooth OBEX service.
Mär 16 13:03:46 Ni plasmashell[3297]: kf.svg: Could not locate KSvg image set "lightly-plasma-git" in "plasma/desktoptheme/" using search path QList("/home/sven/.local/share", "/nix/store/5xr7dyja7b0r4dsiavlx8ff04wrwmasz-plasma-workspace-6.0.2/share", "/nix/store/6k148jmml1yik5iaj8y1zvwdlzsygsm6-desktops/share", "/home/sven/.local/share/flatpak/exports/share", "/var/lib/flatpak/exports/share", "/home/sven/.nix-profile/share", "/nix/profile/share", "/home/sven/.local/state/nix/profile/share", "/etc/profiles/per-user/sven/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
Mär 16 13:03:46 Ni plasmashell[3297]: kf.plasma.core: Could not locate plasma theme "lightly-plasma-git" in plasma/desktoptheme/ using search path QList("/home/sven/.local/share", "/nix/store/5xr7dyja7b0r4dsiavlx8ff04wrwmasz-plasma-workspace-6.0.2/share", "/nix/store/6k148jmml1yik5iaj8y1zvwdlzsygsm6-desktops/share", "/home/sven/.local/share/flatpak/exports/share", "/var/lib/flatpak/exports/share", "/home/sven/.nix-profile/share", "/nix/profile/share", "/home/sven/.local/state/nix/profile/share", "/etc/profiles/per-user/sven/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
Mär 16 13:03:46 Ni plasmashell[3297]: kf.svg: Could not locate KSvg image set "lightly-plasma-git" in "plasma/desktoptheme/" using search path QList("/home/sven/.local/share", "/nix/store/5xr7dyja7b0r4dsiavlx8ff04wrwmasz-plasma-workspace-6.0.2/share", "/nix/store/6k148jmml1yik5iaj8y1zvwdlzsygsm6-desktops/share", "/home/sven/.local/share/flatpak/exports/share", "/var/lib/flatpak/exports/share", "/home/sven/.nix-profile/share", "/nix/profile/share", "/home/sven/.local/state/nix/profile/share", "/etc/profiles/per-user/sven/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
Mär 16 13:03:46 Ni plasmashell[3297]: kf.plasma.core: Could not locate plasma theme "lightly-plasma-git" in plasma/desktoptheme/ using search path QList("/home/sven/.local/share", "/nix/store/5xr7dyja7b0r4dsiavlx8ff04wrwmasz-plasma-workspace-6.0.2/share", "/nix/store/6k148jmml1yik5iaj8y1zvwdlzsygsm6-desktops/share", "/home/sven/.local/share/flatpak/exports/share", "/var/lib/flatpak/exports/share", "/home/sven/.nix-profile/share", "/nix/profile/share", "/home/sven/.local/state/nix/profile/share", "/etc/profiles/per-user/sven/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
Mär 16 13:03:46 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Successfully activated service 'org.kde.KScreen'
Mär 16 13:03:46 Ni systemd[3156]: Started KScreen.
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): AOC Q27G2G4 (DFP-0): connected
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): AOC Q27G2G4 (DFP-0): Internal TMDS
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): AOC Q27G2G4 (DFP-0): 600.0 MHz maximum pixel clock
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0):
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): AOC U34G2G4R3 (DFP-1): connected
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): AOC U34G2G4R3 (DFP-1): Internal TMDS
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): AOC U34G2G4R3 (DFP-1): 600.0 MHz maximum pixel clock
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0):
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): DFP-2: disconnected
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): DFP-2: Internal DisplayPort
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): DFP-2: 1440.0 MHz maximum pixel clock
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0):
Mär 16 13:03:46 Ni systemd[3156]: Started KDE Plasma Workspace.
Mär 16 13:03:46 Ni systemd[3156]: Reached target KDE Plasma Workspace Core.
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): DFP-3: disconnected
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): DFP-3: Internal TMDS
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0): DFP-3: 165.0 MHz maximum pixel clock
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (--) NVIDIA(GPU-0):
Mär 16 13:03:46 Ni systemd[3156]: Starting Consume pending crashes using DrKonqi...
Mär 16 13:03:46 Ni systemd[3156]: Started Proxies GTK DBus menus to a Plasma readable format.
Mär 16 13:03:46 Ni systemd[3156]: Starting KDE PolicyKit Authentication Agent...
Mär 16 13:03:46 Ni systemd[3156]: Starting Powerdevil...
Mär 16 13:03:46 Ni systemd[3156]: Starting Xdg Desktop Portal For KDE...
Mär 16 13:03:46 Ni systemd[3156]: Started Handle legacy xembed system tray icons.
Mär 16 13:03:46 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: Connected output 444 to CRTC 440
Mär 16 13:03:46 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: Connected output 479 to CRTC 441
Mär 16 13:03:46 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: Detected XRandR 1.6
Mär 16 13:03:46 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: Event Base:  89
Mär 16 13:03:46 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: Event Error:  147
Mär 16 13:03:46 Ni kded6[3276]: kscreen.kded: PowerDevil SuspendSession action not available!
Mär 16 13:03:46 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandR::setConfig
Mär 16 13:03:46 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: Requested screen size is QSize(6000, 1440)
Mär 16 13:03:46 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: Needed CRTCs:  2
Mär 16 13:03:46 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: Actions to perform:
                                                             Priorities: true
Mär 16 13:03:46 Ni kscreen_backend_launcher[3339]: kscreen.xrandr:         Output 444 
                                                                     Old: "0" 
                                                                     New: "2"
Mär 16 13:03:46 Ni kscreen_backend_launcher[3339]: kscreen.xrandr:         Output 479 
                                                                     Old: "0" 
                                                                     New: "1"
Mär 16 13:03:46 Ni kscreen_backend_launcher[3339]: kscreen.xrandr:         Change Screen Size: false
Mär 16 13:03:46 Ni kscreen_backend_launcher[3339]: kscreen.xrandr:         Disable outputs: false
Mär 16 13:03:46 Ni kscreen_backend_launcher[3339]: kscreen.xrandr:         Change outputs: true
Mär 16 13:03:46 Ni kscreen_backend_launcher[3339]: kscreen.xrandr:                  QList(444, 479)
Mär 16 13:03:46 Ni kscreen_backend_launcher[3339]: kscreen.xrandr:         Enable outputs: false
Mär 16 13:03:46 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: RRSetCrtcConfig (change output) 
                                                             Output: 444 ( "DVI-D-0" ) 
                                                             CRTC: 440 
                                                             Pos: QPoint(3440,0) 
                                                             Mode: KScreen::Mode(Id: "448" , Size: QSize(2560, 1440) @ 99.9464 ) Preferred: "445" 
                                                             Rotation: KScreen::Output::None
Mär 16 13:03:46 Ni xserver-wrapper[3185]: (II) NVIDIA(0): Setting mode "DVI-D-0: 2560x1440_100 @2560x1440 +3440+0 {ViewPortIn=2560x1440, ViewPortOut=2560x1440+0+0}, HDMI-0: nvidia-auto-select @3440x1440 +2560+0 {ViewPortIn=3440x1440, ViewPortOut=3440x1440+0+0}"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandRCrtc  440  m_timestamp update  0  =>  49158
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr:         Result:  0  timestamp:  49158
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandROutput 444 update 
                                                             m_connected: 0 
                                                             m_crtc XRandRCrtc(0x2184d30) 
                                                             CRTC: 440 
                                                             MODE: 448 
                                                             Connection: 0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: RRSetCrtcConfig (change output) 
                                                             Output: 479 ( "HDMI-0" ) 
                                                             CRTC: 441 
                                                             Pos: QPoint(0,0) 
                                                             Mode: KScreen::Mode(Id: "483" , Size: QSize(3440, 1440) @ 99.9816 ) Preferred: "480" 
                                                             Rotation: KScreen::Output::None
Mär 16 13:03:47 Ni xserver-wrapper[3185]: (II) NVIDIA(0): Setting mode "DVI-D-0: 2560x1440_100 @2560x1440 +3440+0 {ViewPortIn=2560x1440, ViewPortOut=2560x1440+0+0}, HDMI-0: 3440x1440_100 @3440x1440 +0+0 {ViewPortIn=3440x1440, ViewPortOut=3440x1440+0+0}"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandRCrtc  441  m_timestamp update  0  =>  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr:         Result:  0  timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandROutput 479 update 
                                                             m_connected: 0 
                                                             m_crtc XRandRCrtc(0x2184e80) 
                                                             CRTC: 441 
                                                             MODE: 483 
                                                             Connection: 0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: RRSetOutputPrimary 
                                                             New priority: 2
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: RRSetOutputPrimary 
                                                             New priority: 1
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: RRSetOutputPrimary 
                                                             New priority: 0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: RRSetOutputPrimary 
                                                             New priority: 0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandR::setConfig done!
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_CrtcChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  44592
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  440
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  448
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Geometry:  3440 0 2560 1440
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRScreenChangeNotify
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  44592
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Config_timestamp:  44592
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Window: 29360135
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Root: 499
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Size ID: 65535
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Size:  6000 1440
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         SizeMM:  1411 342
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_CrtcChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  44592
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  440
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  448
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Geometry:  3440 0 2560 1440
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_OutputProperty (ignored)
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Output:  444
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Property:  "_KDE_SCREEN_INDEX"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         State (newValue, Deleted):  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_OutputProperty (ignored)
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Output:  444
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Property:  "_KDE_SCREEN_INDEX"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         State (newValue, Deleted):  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_CrtcChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49158
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  441
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  483
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Geometry:  0 0 3440 1440
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRScreenChangeNotify
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49158
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Config_timestamp:  44592
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Window: 29360135
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Root: 499
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Size ID: 65535
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Size:  6000 1440
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         SizeMM:  1411 342
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_CrtcChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49158
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  441
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  483
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Geometry:  0 0 3440 1440
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_OutputProperty (ignored)
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49320
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Output:  479
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Property:  "_KDE_SCREEN_INDEX"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         State (newValue, Deleted):  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_OutputProperty (ignored)
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49320
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Output:  479
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Property:  "_KDE_SCREEN_INDEX"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         State (newValue, Deleted):  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_OutputChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Output:  444
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  440
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  448
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Connection:  "Connected"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Subpixel Order:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_OutputChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Output:  479
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  441
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  483
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Connection:  "Connected"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Subpixel Order:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRScreenChangeNotify
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Config_timestamp:  44592
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Window: 29360135
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Root: 499
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Size ID: 65535
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Size:  6000 1440
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         SizeMM:  1411 342
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_OutputChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Output:  444
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  440
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  448
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Connection:  "Connected"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Subpixel Order:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_OutputChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Output:  479
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  441
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  483
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Connection:  "Connected"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Subpixel Order:  0
Mär 16 13:03:47 Ni plasmashell[3297]: kde.plasmashell: Aborting shell load: The activity manager daemon (kactivitymanagerd) is not running.
Mär 16 13:03:47 Ni plasmashell[3297]: kde.plasmashell: If this Plasma has been installed into a custom prefix, verify that its D-Bus services dir is known to the system for the daemon to be activatable.
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_CrtcChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  440
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  448
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Geometry:  3440 0 2560 1440
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_CrtcChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  441
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  483
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Geometry:  0 0 3440 1440
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_CrtcChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  442
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Geometry:  0 0 0 0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_CrtcChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  443
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Geometry:  0 0 0 0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_OutputChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Output:  444
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  440
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  448
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Connection:  "Connected"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Subpixel Order:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_OutputChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Output:  479
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  441
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  483
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Connection:  "Connected"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Subpixel Order:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_OutputChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Output:  493
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Connection:  "Disconnected"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Subpixel Order:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_OutputChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Output:  494
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Connection:  "Disconnected"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Subpixel Order:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_CrtcChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  440
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  448
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Geometry:  3440 0 2560 1440
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_CrtcChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  441
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  483
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Geometry:  0 0 3440 1440
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_CrtcChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  442
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Geometry:  0 0 0 0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_CrtcChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  443
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Geometry:  0 0 0 0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_OutputChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Output:  444
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  440
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  448
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Connection:  "Connected"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Subpixel Order:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_OutputChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Output:  479
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  441
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  483
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Connection:  "Connected"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Subpixel Order:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_OutputChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Output:  493
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Connection:  "Disconnected"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Subpixel Order:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper: RRNotify_OutputChange
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Timestamp:  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Output:  494
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         CRTC:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Mode:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Connection:  "Disconnected"
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xcb.helper:         Subpixel Order:  0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandRCrtc  440  m_configTimestamp update 0  =>  44592
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandRCrtc  441  m_configTimestamp update 0  =>  49158
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandROutput 444 update 
                                                             m_connected: 0 
                                                             m_crtc XRandRCrtc(0x2184d30) 
                                                             CRTC: 440 
                                                             MODE: 448 
                                                             Connection: 0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: Output 444 : connected = true , enabled = true
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandROutput 479 update 
                                                             m_connected: 0 
                                                             m_crtc XRandRCrtc(0x2184e80) 
                                                             CRTC: 441 
                                                             MODE: 483 
                                                             Connection: 0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: Output 479 : connected = true , enabled = true
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandROutput 444 update 
                                                             m_connected: 0 
                                                             m_crtc XRandRCrtc(0x2184d30) 
                                                             CRTC: 440 
                                                             MODE: 448 
                                                             Connection: 0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: Output 444 : connected = true , enabled = true
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandROutput 479 update 
                                                             m_connected: 0 
                                                             m_crtc XRandRCrtc(0x2184e80) 
                                                             CRTC: 441 
                                                             MODE: 483 
                                                             Connection: 0
Mär 16 13:03:47 Ni systemd[3156]: Started KDE PolicyKit Authentication Agent.
Mär 16 13:03:47 Ni polkit-kde-authentication-agent-1[3348]: New PolkitAgentListener  0x8fdfd0
Mär 16 13:03:47 Ni polkit-kde-authentication-agent-1[3348]: Adding new listener  PolkitQt1::Agent::Listener(0xb39bc0) for  0x8fdfd0
Mär 16 13:03:47 Ni polkit-kde-authentication-agent-1[3348]: Listener online
Mär 16 13:03:47 Ni polkit-kde-authentication-agent-1[3348]: Authentication agent result: true
Mär 16 13:03:47 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Successfully activated service 'org.freedesktop.impl.portal.desktop.kde'
Mär 16 13:03:47 Ni systemd[3156]: Started Xdg Desktop Portal For KDE.
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: Output 479 : connected = true , enabled = true
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandRCrtc  440  m_configTimestamp update 44592  =>  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandRCrtc  441  m_configTimestamp update 49158  =>  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandRCrtc  442  m_configTimestamp update 0  =>  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandRCrtc  443  m_configTimestamp update 0  =>  49252
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandROutput 444 update 
                                                             m_connected: 0 
                                                             m_crtc XRandRCrtc(0x2184d30) 
                                                             CRTC: 440 
                                                             MODE: 448 
                                                             Connection: 0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: Output 444 : connected = true , enabled = true
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandROutput 479 update 
                                                             m_connected: 0 
                                                             m_crtc XRandRCrtc(0x2184e80) 
                                                             CRTC: 441 
                                                             MODE: 483 
                                                             Connection: 0
Mär 16 13:03:47 Ni kwin_x11[3277]: OpenGL vendor string:                   NVIDIA Corporation
Mär 16 13:03:47 Ni kwin_x11[3277]: OpenGL renderer string:                 NVIDIA GeForce GTX 1050 Ti/PCIe/SSE2
Mär 16 13:03:47 Ni kwin_x11[3277]: OpenGL version string:                  3.1.0 NVIDIA 550.54.14
Mär 16 13:03:47 Ni kwin_x11[3277]: OpenGL shading language version string: 1.40 NVIDIA via Cg compiler
Mär 16 13:03:47 Ni kwin_x11[3277]: Driver:                                 NVIDIA
Mär 16 13:03:47 Ni kwin_x11[3277]: Driver version:                         550.54.14
Mär 16 13:03:47 Ni kwin_x11[3277]: GPU class:                              Unknown
Mär 16 13:03:47 Ni kwin_x11[3277]: OpenGL version:                         3.1
Mär 16 13:03:47 Ni kwin_x11[3277]: GLSL version:                           1.40
Mär 16 13:03:47 Ni kwin_x11[3277]: Requires strict binding:                no
Mär 16 13:03:47 Ni kwin_x11[3277]: Virtual Machine:                        no
Mär 16 13:03:47 Ni kwin_x11[3277]: Timer query support:                    yes
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: Output 479 : connected = true , enabled = true
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandROutput 493 update 
                                                             m_connected: 1 
                                                             m_crtc QObject(0x0) 
                                                             CRTC: 0 
                                                             MODE: 0 
                                                             Connection: 1
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: Output 493 : connected = false , enabled = false
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandROutput 494 update 
                                                             m_connected: 1 
                                                             m_crtc QObject(0x0) 
                                                             CRTC: 0 
                                                             MODE: 0 
                                                             Connection: 1
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: Output 494 : connected = false , enabled = false
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandROutput 444 update 
                                                             m_connected: 0 
                                                             m_crtc XRandRCrtc(0x2184d30) 
                                                             CRTC: 440 
                                                             MODE: 448 
                                                             Connection: 0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: Output 444 : connected = true , enabled = true
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandROutput 479 update 
                                                             m_connected: 0 
                                                             m_crtc XRandRCrtc(0x2184e80) 
                                                             CRTC: 441 
                                                             MODE: 483 
                                                             Connection: 0
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: Output 479 : connected = true , enabled = true
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandROutput 493 update 
                                                             m_connected: 1 
                                                             m_crtc QObject(0x0) 
                                                             CRTC: 0 
                                                             MODE: 0 
                                                             Connection: 1
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: Output 493 : connected = false , enabled = false
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: XRandROutput 494 update 
                                                             m_connected: 1 
                                                             m_crtc QObject(0x0) 
                                                             CRTC: 0 
                                                             MODE: 0 
                                                             Connection: 1
Mär 16 13:03:47 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: Output 494 : connected = false , enabled = false
Mär 16 13:03:47 Ni org_kde_powerdevil[3349]: org.kde.powerdevil: org.kde.powerdevil.chargethresholdhelper.getthreshold failed "Charge thresholds are not supported by the kernel for this hardware"
Mär 16 13:03:47 Ni org_kde_powerdevil[3349]: org.kde.powerdevil: org.kde.powerdevil.backlighthelper.brightness failed
Mär 16 13:03:47 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Successfully activated service 'org.kde.ActivityManager'
Mär 16 13:03:47 Ni systemd[3156]: Started KActivityManager Activity manager Service.
Mär 16 13:03:47 Ni plasmashell[3297]: kde.plasmashell: Aborting shell load: The activity manager daemon (kactivitymanagerd) is not running.
Mär 16 13:03:47 Ni plasmashell[3297]: kde.plasmashell: If this Plasma has been installed into a custom prefix, verify that its D-Bus services dir is known to the system for the daemon to be activatable.
Mär 16 13:03:47 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Activating via systemd: service name='org.kde.ksystemstats1' unit='plasma-ksystemstats.service' requested by ':1.16' (uid=1001 pid=3297 comm="/nix/store/5xr7dyja7b0r4dsiavlx8ff04wrwmasz-plasma" label="kernel")
Mär 16 13:03:47 Ni systemd[3156]: Starting Track hardware statistics...
Mär 16 13:03:47 Ni systemd[3156]: Started PipeWire Multimedia Service.
Mär 16 13:03:47 Ni systemd[3156]: Started Multimedia Service Session Manager.
Mär 16 13:03:47 Ni ksystemstats[3412]: Loaded plugin "ksystemstats_plugin_cpu" from file "/nix/store/nyyq63g839p76nrqz0x8jwnb5bv7nq0d-ksystemstats-6.0.2/lib/qt-6/plugins/ksystemstats/ksystemstats_plugin_cpu.so"
Mär 16 13:03:47 Ni ksystemstats[3412]: Loaded plugin "ksystemstats_plugin_memory" from file "/nix/store/nyyq63g839p76nrqz0x8jwnb5bv7nq0d-ksystemstats-6.0.2/lib/qt-6/plugins/ksystemstats/ksystemstats_plugin_memory.so"
Mär 16 13:03:47 Ni pipewire[3415]: mod.jackdbus-detect: Failed to receive jackdbus reply: org.freedesktop.DBus.Error.ServiceUnknown: The name org.jackaudio.service was not provided by any .service files
Mär 16 13:03:47 Ni .xdg-desktop-po[3231]: Choosing gtk.portal for org.freedesktop.impl.portal.Wallpaper as a last-resort fallback
Mär 16 13:03:48 Ni systemd[3156]: Started Powerdevil.
Mär 16 13:03:48 Ni systemd[3156]: Reached target KDE Plasma Workspace.
Mär 16 13:03:48 Ni systemd[3156]: Reached target Current graphical user session.
Mär 16 13:03:48 Ni systemd[3156]: Reached target plasma-workspace-x11.target.
Mär 16 13:03:48 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Successfully activated service 'org.freedesktop.portal.Desktop'
Mär 16 13:03:48 Ni systemd[3156]: Starting Caffeine-ng...
Mär 16 13:03:48 Ni systemd[3156]: Starting Discord...
Mär 16 13:03:48 Ni systemd[3156]: Starting Nextcloud Desktop...
Mär 16 13:03:48 Ni systemd[3156]: Starting Accessibility...
Mär 16 13:03:48 Ni systemd[3156]: Starting KDE Connect...
Mär 16 13:03:48 Ni systemd[3156]: Starting Solaar...
Mär 16 13:03:48 Ni systemd[3156]: Starting User folders update...
Mär 16 13:03:48 Ni systemd[3156]: Starting KSplash "ready" Stage...
Mär 16 13:03:48 Ni systemd[3156]: Starting KDE Session Restoration...
Mär 16 13:03:48 Ni systemd[3156]: Started Caffeine-ng.
Mär 16 13:03:48 Ni systemd[3156]: Started Discord.
Mär 16 13:03:48 Ni systemd[3156]: Started Nextcloud Desktop.
Mär 16 13:03:48 Ni systemd[3156]: Started KDE Connect.
Mär 16 13:03:48 Ni systemd[3156]: Started Portal service.
Mär 16 13:03:48 Ni systemd[3156]: Started Solaar.
Mär 16 13:03:48 Ni systemd[3156]: Started User folders update.
Mär 16 13:03:48 Ni systemd[3156]: Started Accessibility.
Mär 16 13:03:48 Ni systemd[3156]: Reached target Startup of XDG autostart applications.
Mär 16 13:03:48 Ni systemd[3156]: Finished KSplash "ready" Stage.
Mär 16 13:03:48 Ni org_kde_powerdevil[3349]: org.kde.powerdevil: Handle button events action could not check for screen configuration
Mär 16 13:03:48 Ni kaccess[3450]: Xlib XKB extension major= 1  minor= 0
Mär 16 13:03:48 Ni ksystemstats[3412]: Loaded plugin "ksystemstats_plugin_disk" from file "/nix/store/nyyq63g839p76nrqz0x8jwnb5bv7nq0d-ksystemstats-6.0.2/lib/qt-6/plugins/ksystemstats/ksystemstats_plugin_disk.so"
Mär 16 13:03:48 Ni ksystemstats[3412]: Loaded plugin "ksystemstats_plugin_osinfo" from file "/nix/store/nyyq63g839p76nrqz0x8jwnb5bv7nq0d-ksystemstats-6.0.2/lib/qt-6/plugins/ksystemstats/ksystemstats_plugin_osinfo.so"
Mär 16 13:03:48 Ni ksystemstats[3412]: Loaded plugin "ksystemstats_plugin_power" from file "/nix/store/nyyq63g839p76nrqz0x8jwnb5bv7nq0d-ksystemstats-6.0.2/lib/qt-6/plugins/ksystemstats/ksystemstats_plugin_power.so"
Mär 16 13:03:48 Ni kscreen_backend_launcher[3339]: kscreen.xrandr: Emitting configChanged()
Mär 16 13:03:48 Ni org_kde_powerdevil[3349]: org.kde.powerdevil: org.kde.powerdevil.chargethresholdhelper.getthreshold failed "Charge thresholds are not supported by the kernel for this hardware"
Mär 16 13:03:48 Ni ksystemstats[3412]: Loaded plugin "ksystemstats_plugin_gpu" from file "/nix/store/nyyq63g839p76nrqz0x8jwnb5bv7nq0d-ksystemstats-6.0.2/lib/qt-6/plugins/ksystemstats/ksystemstats_plugin_gpu.so"
Mär 16 13:03:48 Ni kwin_x11[3277]: kf.config.core: "\"fsrestore1\" - conversion of \"0,0,0,0\" to QRect failed"
Mär 16 13:03:48 Ni kwin_x11[3277]: kf.config.core: "\"fsrestore2\" - conversion of \"0,0,0,0\" to QRect failed"
Mär 16 13:03:48 Ni kwin_x11[3277]: kf.config.core: "\"fsrestore3\" - conversion of \"0,0,0,0\" to QRect failed"
Mär 16 13:03:48 Ni kwin_x11[3277]: kf.config.core: "\"fsrestore4\" - conversion of \"0,0,0,0\" to QRect failed"
Mär 16 13:03:48 Ni kwin_x11[3277]: kf.config.core: "\"fsrestore5\" - conversion of \"0,0,0,0\" to QRect failed"
Mär 16 13:03:48 Ni systemd[3156]: Finished KDE Session Restoration.
Mär 16 13:03:48 Ni ksystemstats[3412]: Loaded plugin "ksystemstats_plugin_network" from file "/nix/store/nyyq63g839p76nrqz0x8jwnb5bv7nq0d-ksystemstats-6.0.2/lib/qt-6/plugins/ksystemstats/ksystemstats_plugin_network.so"
Mär 16 13:03:48 Ni ksystemstats[3412]: Loaded plugin "ksystemstats_plugin_lmsensors" from file "/nix/store/nyyq63g839p76nrqz0x8jwnb5bv7nq0d-ksystemstats-6.0.2/lib/qt-6/plugins/ksystemstats/ksystemstats_plugin_lmsensors.so"
Mär 16 13:03:48 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Successfully activated service 'org.kde.ksystemstats1'
Mär 16 13:03:48 Ni systemd[3156]: Started Track hardware statistics.
Mär 16 13:03:48 Ni kwin_x11[3277]: kf.svg: Could not locate KSvg image set "lightly-plasma-git" in "plasma/desktoptheme/" using search path QList("/home/sven/.local/share", "/nix/store/pfhqsw2x8ch0dpckavsjyac46z3zyycm-kwin-6.0.2/share", "/nix/store/5xr7dyja7b0r4dsiavlx8ff04wrwmasz-plasma-workspace-6.0.2/share", "/nix/store/6k148jmml1yik5iaj8y1zvwdlzsygsm6-desktops/share", "/home/sven/.local/share/flatpak/exports/share", "/var/lib/flatpak/exports/share", "/home/sven/.nix-profile/share", "/nix/profile/share", "/home/sven/.local/state/nix/profile/share", "/etc/profiles/per-user/sven/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
Mär 16 13:03:48 Ni kwin_x11[3277]: kf.plasma.core: Could not locate plasma theme "lightly-plasma-git" in plasma/desktoptheme/ using search path QList("/home/sven/.local/share", "/nix/store/pfhqsw2x8ch0dpckavsjyac46z3zyycm-kwin-6.0.2/share", "/nix/store/5xr7dyja7b0r4dsiavlx8ff04wrwmasz-plasma-workspace-6.0.2/share", "/nix/store/6k148jmml1yik5iaj8y1zvwdlzsygsm6-desktops/share", "/home/sven/.local/share/flatpak/exports/share", "/var/lib/flatpak/exports/share", "/home/sven/.nix-profile/share", "/nix/profile/share", "/home/sven/.local/state/nix/profile/share", "/etc/profiles/per-user/sven/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
Mär 16 13:03:48 Ni kwin_x11[3277]: qt.qml.typeresolution.cycle: Cyclic dependency detected between "qrc:/qt/qml/org/kde/desktop/private/TextFieldContextMenu.qml" and "qrc:/qt/qml/org/kde/desktop/MenuItem.qml"
Mär 16 13:03:48 Ni plasmashell[3297]: kf.plasma.quick: Applet preload policy set to 1
Mär 16 13:03:48 Ni plasmashell[3297]: file:///nix/store/q1rjc139mxdbfgqrkhkfpjxgzkzajfnm-plasma-desktop-6.0.2/share/plasma/plasmoids/org.kde.desktopcontainment/contents/ui/main.qml:196:25: QML FolderViewDropArea (parent or ancestor of QQuickLayoutAttached): Binding loop detected for property "minimumWidth"
Mär 16 13:03:48 Ni plasmashell[3297]: file:///nix/store/q1rjc139mxdbfgqrkhkfpjxgzkzajfnm-plasma-desktop-6.0.2/share/plasma/plasmoids/org.kde.desktopcontainment/contents/ui/main.qml:196:25: QML FolderViewDropArea (parent or ancestor of QQuickLayoutAttached): Binding loop detected for property "minimumWidth"
Mär 16 13:03:48 Ni wireplumber[3416]: [0:00:50.804259092] [3416]  INFO IPAManager ipa_manager.cpp:143 libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
Mär 16 13:03:48 Ni wireplumber[3416]: [0:00:50.806160929] [3416]  INFO Camera camera_manager.cpp:284 libcamera v0.2.0
Mär 16 13:03:48 Ni kaccess[3450]: X server XKB extension major= 1  minor= 0
Mär 16 13:03:48 Ni wireplumber[3416]: GetManagedObjects() failed: org.freedesktop.DBus.Error.NameHasNoOwner
Mär 16 13:03:49 Ni pipewire[3415]: [0:00:51.273770422] [3415]  INFO IPAManager ipa_manager.cpp:143 libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
Mär 16 13:03:49 Ni pipewire[3415]: [0:00:51.273930053] [3415]  INFO Camera camera_manager.cpp:284 libcamera v0.2.0
Mär 16 13:03:49 Ni wireplumber[3416]: <WpPortalPermissionStorePlugin:0x1581960> Failed to call Lookup: GDBus.Error:org.freedesktop.portal.Error.NotFound: No entry for camera
Mär 16 13:03:49 Ni wireplumber[3416]: <WpPortalPermissionStorePlugin:0x1581960> Failed to call Lookup: GDBus.Error:org.freedesktop.portal.Error.NotFound: No entry for camera
Mär 16 13:03:49 Ni .caffeine-wrapp[3437]: Failed to load module "appmenu-gtk-module"
Mär 16 13:03:49 Ni .solaar-wrapped[3445]: Failed to load module "appmenu-gtk-module"
Mär 16 13:03:49 Ni kdeconnectd[3444]: 2024-03-16T13:03:49 kdeconnect.core: Warning: KDE Connect private key file has too open permissions  "/home/sven/.config/kdeconnect/privateKey.pem"
Mär 16 13:03:49 Ni kdeconnectd[3444]: 2024-03-16T13:03:49 kdeconnect.core: Warning: KDE Connect certificate file has too open permissions  "/home/sven/.config/kdeconnect/certificate.pem"
Mär 16 13:03:49 Ni kdeconnectd[3444]: 2024-03-16T13:03:49 qt.dbus.integration: Could not connect "org.freedesktop.NetworkManager" to "stateChanged" : Type not registered with QtDBus in parameter list: QNetworkManagerInterface::NMState
Mär 16 13:03:49 Ni kdeconnectd[3444]: 2024-03-16T13:03:49 qt.dbus.integration: Could not connect "org.freedesktop.NetworkManager" to "connectivityChanged" : Type not registered with QtDBus in parameter list: QNetworkManagerInterface::NMConnectivityState
Mär 16 13:03:49 Ni kdeconnectd[3444]: 2024-03-16T13:03:49 qt.dbus.integration: Could not connect "org.freedesktop.NetworkManager" to "deviceTypeChanged" : Type not registered with QtDBus in parameter list: QNetworkManagerInterface::NMDeviceType
Mär 16 13:03:49 Ni kdeconnectd[3444]: 2024-03-16T13:03:49 qt.dbus.integration: Could not connect "org.freedesktop.NetworkManager" to "meteredChanged" : Type not registered with QtDBus in parameter list: QNetworkManagerInterface::NMMetered
Mär 16 13:03:49 Ni kded6[3276]: Registering ":1.39/org/ayatana/NotificationItem/indicator_solaar" to system tray
Mär 16 13:03:49 Ni plasmashell[3297]: file:///nix/store/5xr7dyja7b0r4dsiavlx8ff04wrwmasz-plasma-workspace-6.0.2/share/plasma/plasmoids/org.kde.plasma.private.systemtray/contents/ui/main.qml:162:21: QML KSortFilterProxyModel: Binding loop detected for property "sourceModel"
Mär 16 13:03:49 Ni plasmashell[3297]: file:///nix/store/5xr7dyja7b0r4dsiavlx8ff04wrwmasz-plasma-workspace-6.0.2/share/plasma/plasmoids/org.kde.plasma.private.systemtray/contents/ui/main.qml:162:21: QML KSortFilterProxyModel: Binding loop detected for property "sourceModel"
Mär 16 13:03:49 Ni plasmashell[3297]: qt.qml.typeresolution.cycle: Cyclic dependency detected between "file:///nix/store/5xr7dyja7b0r4dsiavlx8ff04wrwmasz-plasma-workspace-6.0.2/share/plasma/plasmoids/org.kde.plasma.notifications/contents/ui/global/Globals.qml" and "file:///nix/store/5xr7dyja7b0r4dsiavlx8ff04wrwmasz-plasma-workspace-6.0.2/share/plasma/plasmoids/org.kde.plasma.notifications/contents/ui/ThumbnailStrip.qml"
Mär 16 13:03:49 Ni plasmashell[3297]: qt.qml.typeresolution.cycle: Cyclic dependency detected between "file:///nix/store/5xr7dyja7b0r4dsiavlx8ff04wrwmasz-plasma-workspace-6.0.2/share/plasma/plasmoids/org.kde.plasma.notifications/contents/ui/global/Globals.qml" and "file:///nix/store/5xr7dyja7b0r4dsiavlx8ff04wrwmasz-plasma-workspace-6.0.2/share/plasma/plasmoids/org.kde.plasma.notifications/contents/ui/NotificationHeader.qml"
Mär 16 13:03:49 Ni kded6[3276]: Registering ":1.42/StatusNotifierItem" to system tray
Mär 16 13:03:49 Ni xembedsniproxy[3351]: Container window visible, stack below
Mär 16 13:03:49 Ni kded6[3276]: Service  ":1.42" unregistered
Mär 16 13:03:49 Ni kded6[3276]: Registering ":1.41/org/ayatana/NotificationItem/caffeine" to system tray
Mär 16 13:03:49 Ni systemd[3156]: Started PipeWire PulseAudio.
Mär 16 13:03:49 Ni plasmashell[3297]: qml: SystemTray ItemLoader: Invalid state, cannot determine source!
Mär 16 13:03:49 Ni plasmashell[3297]: file:///nix/store/0xqr3234s5c5fn81krwa7xbw4larmdpa-libksysguard-6.0.2/share/ksysguard/sensorfaces/org.kde.ksysguard.piechart/contents/ui/CompactRepresentation.qml:22:1: QML CompactRepresentation: Binding loop detected for property "implicitHeight"
Mär 16 13:03:49 Ni plasmashell[3297]: file:///nix/store/0xqr3234s5c5fn81krwa7xbw4larmdpa-libksysguard-6.0.2/share/ksysguard/sensorfaces/org.kde.ksysguard.piechart/contents/ui/CompactRepresentation.qml:22:1: QML CompactRepresentation: Binding loop detected for property "implicitHeight"
Mär 16 13:03:49 Ni plasmashell[3297]: file:///nix/store/0xqr3234s5c5fn81krwa7xbw4larmdpa-libksysguard-6.0.2/share/ksysguard/sensorfaces/org.kde.ksysguard.piechart/contents/ui/CompactRepresentation.qml:22:1: QML CompactRepresentation: Binding loop detected for property "implicitHeight"
Mär 16 13:03:50 Ni plasmashell[3297]: qt.qml.typeresolution.cycle: Cyclic dependency detected between "qrc:/qt/qml/org/kde/desktop/private/TextFieldContextMenu.qml" and "qrc:/qt/qml/org/kde/desktop/MenuItem.qml"
Mär 16 13:03:50 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Activating service name='org.kde.kdeconnect' requested by ':1.16' (uid=1001 pid=3297 comm="/nix/store/5xr7dyja7b0r4dsiavlx8ff04wrwmasz-plasma" label="kernel")
Mär 16 13:03:50 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Activating via systemd: service name='org.freedesktop.Flatpak' unit='flatpak-session-helper.service' requested by ':1.46' (uid=1001 pid=3441 comm="/run/current-system/sw/bin/flatpak run --branch=st" label="kernel")
Mär 16 13:03:50 Ni systemd[3156]: Starting flatpak session helper...
Mär 16 13:03:50 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Successfully activated service 'org.freedesktop.Flatpak'
Mär 16 13:03:50 Ni systemd[3156]: Started flatpak session helper.
Mär 16 13:03:50 Ni systemd[3156]: Started app-flatpak-com.discordapp.Discord-3441.scope.
Mär 16 13:03:50 Ni systemd[3156]: Started app-flatpak-com.nextcloud.desktopclient.nextcloud-3442.scope.
Mär 16 13:03:53 Ni flatpak[3581]: Disabling updates already done
Mär 16 13:03:53 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Activating via systemd: service name='org.freedesktop.portal.Flatpak' unit='flatpak-portal.service' requested by ':1.50' (uid=1001 pid=3562 comm="/nix/store/11vmalll1zwn6j8nxab5srbfn9hv3mdc-xdg-db" label="kernel")
Mär 16 13:03:53 Ni systemd[3156]: Starting flatpak portal...
Mär 16 13:03:53 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Successfully activated service 'org.freedesktop.portal.Flatpak'
Mär 16 13:03:53 Ni systemd[3156]: Started flatpak portal.
Mär 16 13:04:06 Ni flatpak[3571]: Qt: Session management error: Could not open network socket
Mär 16 13:04:06 Ni xdg-desktop-portal-kde[3350]: xdp-kde-settings: Key  "menuFont"  doesn't exist
Mär 16 13:04:06 Ni xdg-desktop-portal-kde[3350]: xdp-kde-settings: Key  "font"  doesn't exist
Mär 16 13:04:06 Ni xdg-desktop-portal-kde[3350]: xdp-kde-settings: Key  "activeFont"  doesn't exist
Mär 16 13:04:06 Ni xdg-desktop-portal-kde[3350]: xdp-kde-settings: Key  "toolBarFont"  doesn't exist
Mär 16 13:04:06 Ni xdg-desktop-portal-kde[3350]: xdp-kde-settings: Key  "smallestReadableFont"  doesn't exist
Mär 16 13:04:08 Ni systemd[3156]: Started app-flatpak-com.discordapp.Discord-3634.scope.
Mär 16 13:04:08 Ni flatpak[3571]: nextcloud.gui.application: Migrating old config from "/home/sven/.var/app/com.nextcloud.desktopclient.nextcloud/data/Nextcloud" to "/home/sven/.var/app/com.nextcloud.desktopclient.nextcloud/config/Nextcloud"
Mär 16 13:04:08 Ni flatpak[3571]: nextcloud.gui.application: Failed to move the old config directory to its new location ( "/home/sven/.var/app/com.nextcloud.desktopclient.nextcloud/data/Nextcloud" to "/home/sven/.var/app/com.nextcloud.desktopclient.nextcloud/config/Nextcloud" )
Mär 16 13:04:08 Ni flatpak[3571]: nextcloud.gui.application: Will move the individual files ("Nextcloud_sync.log")
Mär 16 13:04:08 Ni flatpak[3571]: nextcloud.gui.application: Fallback move of  "Nextcloud_sync.log" also failed
Mär 16 13:04:11 Ni kded6[3276]: kf.bluezqt: PendingCall Error: "Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken."
Mär 16 13:04:11 Ni kdeconnectd[3444]: 2024-03-16T13:04:11 default: Cannot find a compatible running Bluez. Please check the Bluez installation. QtBluetooth requires at least BlueZ version 5.
Mär 16 13:04:11 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Successfully activated service 'org.kde.kdeconnect'
Mär 16 13:04:11 Ni plasmashell[3297]: qt.dbus.integration: Could not connect "org.cups.cupsd.Notifier" to PrinterFinishingsChanged(QString, QString, QString, uint, QString, bool) :
Mär 16 13:04:15 Ni kded6[3276]: Registering ":1.55/StatusNotifierItem" to system tray
Mär 16 13:04:16 Ni flatpak[3606]: Discord 0.0.45
Mär 16 13:04:18 Ni Discord[3606]: Failed to load module "colorreload-gtk-module"
Mär 16 13:04:18 Ni Discord[3606]: Failed to load module "window-decorations-gtk-module"
Mär 16 13:04:18 Ni Discord[3606]: Failed to load module "appmenu-gtk-module"
Mär 16 13:04:18 Ni flatpak[3606]: [5:0316/130418.694504:ERROR:bus.cc(399)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
Mär 16 13:04:18 Ni flatpak[3606]: [5:0316/130418.694702:ERROR:bus.cc(399)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
Mär 16 13:04:19 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Activating via systemd: service name='org.kde.krunner' unit='plasma-krunner.service' requested by ':1.4' (uid=1001 pid=3221 comm="/nix/store/zhw3z2nd1718gcmlvschrhc2yvk9cy2h-kgloba" label="kernel")
Mär 16 13:04:19 Ni systemd[3156]: Starting KRunner...
Mär 16 13:04:19 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Successfully activated service 'org.kde.krunner'
Mär 16 13:04:19 Ni systemd[3156]: Started KRunner.
Mär 16 13:04:19 Ni krunner[3719]: kf.svg: Could not locate KSvg image set "lightly-plasma-git" in "plasma/desktoptheme/" using search path QList("/home/sven/.local/share", "/nix/store/5xr7dyja7b0r4dsiavlx8ff04wrwmasz-plasma-workspace-6.0.2/share", "/nix/store/6k148jmml1yik5iaj8y1zvwdlzsygsm6-desktops/share", "/home/sven/.local/share/flatpak/exports/share", "/var/lib/flatpak/exports/share", "/home/sven/.nix-profile/share", "/nix/profile/share", "/home/sven/.local/state/nix/profile/share", "/etc/profiles/per-user/sven/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
Mär 16 13:04:19 Ni krunner[3719]: kf.plasma.core: Could not locate plasma theme "lightly-plasma-git" in plasma/desktoptheme/ using search path QList("/home/sven/.local/share", "/nix/store/5xr7dyja7b0r4dsiavlx8ff04wrwmasz-plasma-workspace-6.0.2/share", "/nix/store/6k148jmml1yik5iaj8y1zvwdlzsygsm6-desktops/share", "/home/sven/.local/share/flatpak/exports/share", "/var/lib/flatpak/exports/share", "/home/sven/.nix-profile/share", "/nix/profile/share", "/home/sven/.local/state/nix/profile/share", "/etc/profiles/per-user/sven/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
Mär 16 13:04:19 Ni krunner[3719]: Connecting to deprecated signal QDBusConnectionInterface::serviceOwnerChanged(QString,QString,QString)
Mär 16 13:04:19 Ni flatpak[3606]: Starting app.
Mär 16 13:04:20 Ni flatpak[3711]: libva error: vaGetDriverNameByIndex() failed with unknown libva error, driver_name = (null)
Mär 16 13:04:20 Ni flatpak[3606]: Starting updater.
Mär 16 13:04:20 Ni flatpak[3606]: 2024-03-16T12:04:20.663Z [Modules] Modules initializing
Mär 16 13:04:20 Ni flatpak[3606]: 2024-03-16T12:04:20.663Z [Modules] Distribution: remote
Mär 16 13:04:20 Ni flatpak[3606]: 2024-03-16T12:04:20.664Z [Modules] Host updates: disabled
Mär 16 13:04:20 Ni flatpak[3606]: 2024-03-16T12:04:20.665Z [Modules] Module updates: enabled
Mär 16 13:04:20 Ni flatpak[3606]: 2024-03-16T12:04:20.666Z [Modules] Module install path: /home/sven/.var/app/com.discordapp.Discord/config/discord/0.0.45/modules
Mär 16 13:04:20 Ni flatpak[3606]: 2024-03-16T12:04:20.667Z [Modules] Module installed file path: /home/sven/.var/app/com.discordapp.Discord/config/discord/0.0.45/modules/installed.json
Mär 16 13:04:20 Ni flatpak[3606]: 2024-03-16T12:04:20.668Z [Modules] Module download path: /home/sven/.var/app/com.discordapp.Discord/config/discord/0.0.45/modules/pending
Mär 16 13:04:20 Ni flatpak[3606]: splashScreen.initSplash(false)
Mär 16 13:04:21 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Activating via systemd: service name='org.kde.runners.baloo' unit='plasma-baloorunner.service' requested by ':1.58' (uid=1001 pid=3719 comm="/nix/store/5xr7dyja7b0r4dsiavlx8ff04wrwmasz-plasma" label="kernel")
Mär 16 13:04:21 Ni systemd[3156]: Starting KRunner provider for baloo file indexer...
Mär 16 13:04:21 Ni flatpak[3606]: blackbox: 2024-03-16T12:04:21.178Z 0
Mär 16 13:04:21 Ni flatpak[3606]: ----------------------------------------------
Mär 16 13:04:21 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Successfully activated service 'org.kde.runners.baloo'
Mär 16 13:04:21 Ni systemd[3156]: Started KRunner provider for baloo file indexer.
Mär 16 13:04:21 Ni flatpak[3606]: blackbox: 2024-03-16T12:04:21.400Z 1 Discord starting: {"releaseChannel":"stable","version":"0.0.45"}, modulepath: /home/sven/.var/app/com.discordapp.Discord/config/discord/0.0.45/modules
Mär 16 13:04:21 Ni flatpak[3606]: blackbox: 2024-03-16T12:04:21.564Z 2 ✅ webContents.created web1 ""
Mär 16 13:04:21 Ni flatpak[3606]: blackbox: 2024-03-16T12:04:21.722Z 3 ✅ window.created win1 "discord"
Mär 16 13:04:21 Ni kwin_x11[3277]: qt.dbus.integration: QDBusConnection: couldn't handle call to Teardown, no slot matched
Mär 16 13:04:21 Ni kwin_x11[3277]: qt.dbus.integration: QDBusConnection: couldn't handle call to Teardown, no slot matched
Mär 16 13:04:21 Ni kwin_x11[3277]: qt.dbus.integration: Could not find slot Krunner1Adaptor::Teardown
Mär 16 13:04:21 Ni systemd[3156]: Started Brave - Web Browser.
Mär 16 13:04:21 Ni systemd[3156]: Started app-flatpak-com.brave.Browser-3808.scope.
Mär 16 13:04:24 Ni flatpak[3606]: splashScreen: SPLASH_SCREEN_READY
Mär 16 13:04:24 Ni flatpak[3606]: splashScreen.webContentsSend: SPLASH_SCREEN_QUOTE SPLASH_SCREEN_QUOTE [ 'Hold Tight — Loading Discord' ]
Mär 16 13:04:24 Ni flatpak[3606]: 2024-03-16T12:04:24.317Z [Modules] No updates to install
Mär 16 13:04:24 Ni flatpak[3606]: splashScreen: no-pending-updates
Mär 16 13:04:24 Ni flatpak[3606]: 2024-03-16T12:04:24.320Z [Modules] Host is up to date.
Mär 16 13:04:24 Ni flatpak[3606]: 2024-03-16T12:04:24.321Z [Modules] Checking for module updates at https://discord.com/api/modules/stable/versions.json
Mär 16 13:04:24 Ni flatpak[3606]: splashScreen: checking-for-updates
Mär 16 13:04:24 Ni flatpak[3606]: splashScreen.updateSplashState checking-for-updates checking-for-updates {}
Mär 16 13:04:24 Ni flatpak[3606]: splashScreen.webContentsSend: SPLASH_UPDATE_STATE SPLASH_UPDATE_STATE [ { status: 'checking-for-updates' } ]
Mär 16 13:04:25 Ni flatpak[3606]: 2024-03-16T12:04:25.662Z [Modules] No module updates available.
Mär 16 13:04:25 Ni flatpak[3606]: splashScreen: update-check-finished true 0 false
Mär 16 13:04:25 Ni flatpak[3606]: splashScreen.launchMainWindow: false
Mär 16 13:04:27 Ni flatpak[3606]: Optional module ./ElectronTestRpc was not included.
Mär 16 13:04:27 Ni kwin_x11[3277]: Module 'org.kde.kwin.decoration' does not contain a module identifier directive - it cannot be protected from external registrations.
Mär 16 13:04:27 Ni flatpak[3606]: splashScreen.updateSplashState launching launching {}
Mär 16 13:04:27 Ni flatpak[3606]: splashScreen.webContentsSend: SPLASH_UPDATE_STATE SPLASH_UPDATE_STATE [ { status: 'launching' } ]
Mär 16 13:04:27 Ni flatpak[3606]: [5:0316/130427.254076:ERROR:bus.cc(399)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
Mär 16 13:04:27 Ni flatpak[3606]: [5:0316/130427.254222:ERROR:bus.cc(399)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
Mär 16 13:04:27 Ni flatpak[3606]: [5:0316/130427.254331:ERROR:bus.cc(399)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
Mär 16 13:04:27 Ni flatpak[3606]: blackbox: 2024-03-16T12:04:27.254Z 4 ✅ webContents.created web2 ""
Mär 16 13:04:27 Ni flatpak[3711]: [51:0316/130427.266877:ERROR:shared_image_factory.cc(575)] Could not find SharedImageBackingFactory with params: usage: Gles2|Raster|DisplayRead|Scanout, format: BGRA_8888, share_between_threads: 0, gmb_type: shared_memory
Mär 16 13:04:27 Ni kded6[3276]: Registering "org.kde.StatusNotifierItem-5-1/StatusNotifierItem" to system tray
Mär 16 13:04:27 Ni flatpak[3606]: blackbox: 2024-03-16T12:04:27.637Z 5 ✅ window.created win2 "Discord"
Mär 16 13:04:27 Ni flatpak[3711]: [51:0316/130427.640379:ERROR:shared_image_factory.cc(575)] Could not find SharedImageBackingFactory with params: usage: Gles2|Raster|DisplayRead|Scanout, format: BGRA_8888, share_between_threads: 0, gmb_type: shared_memory
Mär 16 13:04:27 Ni flatpak[3711]: [51:0316/130427.645036:ERROR:shared_image_factory.cc(575)] Could not find SharedImageBackingFactory with params: usage: Gles2|Raster|DisplayRead|Scanout, format: BGRA_8888, share_between_threads: 0, gmb_type: shared_memory
Mär 16 13:04:27 Ni flatpak[3711]: [51:0316/130427.647858:ERROR:shared_image_factory.cc(575)] Could not find SharedImageBackingFactory with params: usage: Gles2|Raster|DisplayRead|Scanout, format: BGRA_8888, share_between_threads: 0, gmb_type: shared_memory
Mär 16 13:04:27 Ni flatpak[3711]: [51:0316/130427.651188:ERROR:shared_image_factory.cc(575)] Could not find SharedImageBackingFactory with params: usage: Gles2|Raster|DisplayRead|Scanout, format: BGRA_8888, share_between_threads: 0, gmb_type: shared_memory
Mär 16 13:04:27 Ni flatpak[3711]: [51:0316/130427.662816:ERROR:shared_image_factory.cc(575)] Could not find SharedImageBackingFactory with params: usage: Gles2|Raster|DisplayRead|Scanout, format: BGRA_8888, share_between_threads: 0, gmb_type: shared_memory
Mär 16 13:04:27 Ni flatpak[3872]: [127:0316/130427.689535:ERROR:node_bindings.cc(324)] Most NODE_OPTIONs are not supported in packaged apps. See documentation for more details.
Mär 16 13:04:27 Ni flatpak[3606]: blackbox: 2024-03-16T12:04:27.760Z 6 ✅ webContents.did-finish-load web1
Mär 16 13:04:27 Ni flatpak[3711]: [51:0316/130427.847793:ERROR:shared_image_factory.cc(575)] Could not find SharedImageBackingFactory with params: usage: Gles2|Raster|DisplayRead|Scanout, format: BGRA_8888, share_between_threads: 0, gmb_type: shared_memory
Mär 16 13:04:32 Ni flatpak[3606]: [5:0316/130432.675899:ERROR:object_proxy.cc(623)] Failed to call method: org.kde.KWallet.isEnabled: object_path= /modules/kwalletd: org.freedesktop.DBus.Error.ServiceUnknown: The name org.kde.kwalletd was not provided by any .service files
Mär 16 13:04:32 Ni flatpak[3606]: [5:0316/130432.675911:ERROR:kwallet_dbus.cc(100)] Error contacting kwalletd (isEnabled)
Mär 16 13:04:32 Ni flatpak[3606]: [5:0316/130432.677263:ERROR:object_proxy.cc(623)] Failed to call method: org.kde.KLauncher.start_service_by_desktop_name: object_path= /KLauncher: org.freedesktop.DBus.Error.ServiceUnknown: The name org.kde.klauncher was not provided by any .service files
Mär 16 13:04:32 Ni flatpak[3606]: [5:0316/130432.677271:ERROR:kwallet_dbus.cc(72)] Error contacting klauncher to start kwalletd
Mär 16 13:04:32 Ni flatpak[3606]: [5:0316/130432.678535:ERROR:object_proxy.cc(623)] Failed to call method: org.kde.KWallet.close: object_path= /modules/kwalletd: org.freedesktop.DBus.Error.ServiceUnknown: The name org.kde.kwalletd was not provided by any .service files
Mär 16 13:04:32 Ni flatpak[3606]: [5:0316/130432.678543:ERROR:kwallet_dbus.cc(418)] Error contacting kwalletd (close)
Mär 16 13:04:32 Ni flatpak[3606]: legacyModuleUpdater: installed-module discord_krisp 1 1 true
Mär 16 13:04:33 Ni flatpak[3606]: legacyModuleUpdater: installed-module discord_game_utils 1 1 true
Mär 16 13:04:33 Ni flatpak[3606]: mainScreen.UpdaterEvents: UPDATER_HISTORY_QUERY_AND_TRUNCATE
Mär 16 13:04:33 Ni flatpak[3606]: mainScreen.UpdaterEvents: UPDATER_HISTORY_QUERY_AND_TRUNCATE
Mär 16 13:04:36 Ni kdeconnectd[3444]: 2024-03-16T13:04:36 kdeconnect.core: No local bluetooth adapter found
Mär 16 13:04:36 Ni dbus-daemon[3177]: [session uid=1001 pid=3177] Activating service name='org.kde.KSplash' requested by ':1.16' (uid=1001 pid=3297 comm="/nix/store/5xr7dyja7b0r4dsiavlx8ff04wrwmasz-plasma" label="kernel")
Mär 16 13:04:36 Ni plasmashell[3297]: applications:com.discordapp.Discord.desktop: Progress value -100 is out of bounds!
Mär 16 13:04:36 Ni plasmashell[3297]: kdeconnect.interfaces: error while refreshing device list "Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken."
Mär 16 13:04:36 Ni plasmashell[3297]: kdeconnect.interfaces: error while refreshing device list "Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken."
Mär 16 13:04:36 Ni plasmashell[3297]: kdeconnect.interfaces: error while refreshing device list "Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken."
Mär 16 13:04:36 Ni plasmashell[3297]: kdeconnect.interfaces: error while refreshing device list "Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken."
Mär 16 13:04:37 Ni plasmashell[3297]: QQmlVMEMetaObject: Internal error - attempted to evaluate a function in an invalid context
Mär 16 13:04:37 Ni plasmashell[3297]: file:///nix/store/q1rjc139mxdbfgqrkhkfpjxgzkzajfnm-plasma-desktop-6.0.2/share/plasma/plasmoids/org.kde.plasma.taskmanager/contents/ui/main.qml:240: TypeError: Property 'modelIndex' of object Task_QMLTYPE_486(0x2ed5ee0) is not a function
Mär 16 13:04:37 Ni flatpak[3711]: [51:0316/130437.187473:ERROR:shared_image_factory.cc(575)] Could not find SharedImageBackingFactory with params: usage: Gles2|Raster|DisplayRead|Scanout, format: BGRA_8888, share_between_threads: 0, gmb_type: shared_memory
Mär 16 13:04:37 Ni plasmashell[3297]: file:///nix/store/5xr7dyja7b0r4dsiavlx8ff04wrwmasz-plasma-workspace-6.0.2/share/plasma/plasmoids/org.kde.plasma.battery/contents/ui/CompactRepresentation.qml:62:17: Unable to assign [undefined] to int
Mär 16 13:04:37 Ni systemd[3156]: Started app-flatpak-com.brave.Browser-3968.scope.
Mär 16 13:04:39 Ni flatpak[3872]: DiscordProcessObserver: Skipping ''
Mär 16 13:04:39 Ni flatpak[3872]: DiscordProcessObserver: Skipping ''
Mär 16 13:04:39 Ni flatpak[3872]: WEIGHT /home/sven/.var/app/com.discordapp.Discord/config/discord/0.0.45/modules/discord_krisp/NC_small_8k.thw
Mär 16 13:04:39 Ni flatpak[3872]: WEIGHT /home/sven/.var/app/com.discordapp.Discord/config/discord/0.0.45/modules/discord_krisp/NC_small_16k.thw
Mär 16 13:04:40 Ni flatpak[3872]: WEIGHT /home/sven/.var/app/com.discordapp.Discord/config/discord/0.0.45/modules/discord_krisp/c6.f.s.ced125.thw
Mär 16 13:04:40 Ni flatpak[3872]: WEIGHT /home/sven/.var/app/com.discordapp.Discord/config/discord/0.0.45/modules/discord_krisp/VAD_weight.thw
Mär 16 13:04:40 Ni flatpak[3606]: mainScreen.UpdaterEvents: UPDATER_HISTORY_QUERY_AND_TRUNCATE
Mär 16 13:04:42 Ni flatpak[3711]: [51:0316/130442.267316:ERROR:shared_image_factory.cc(575)] Could not find SharedImageBackingFactory with params: usage: Gles2|Raster|DisplayRead|Scanout, format: BGRA_8888, share_between_threads: 0, gmb_type: shared_memory
Mär 16 13:04:42 Ni flatpak[3606]: mainScreen.UpdaterEvents: CHECK_FOR_UPDATES UPDATE_NOT_AVAILABLE
Mär 16 13:04:42 Ni flatpak[3606]: 2024-03-16T12:04:42.470Z [Modules] Host is up to date.
Mär 16 13:04:42 Ni flatpak[3606]: 2024-03-16T12:04:42.470Z [Modules] Checking for module updates at https://discord.com/api/modules/stable/versions.json
Mär 16 13:04:42 Ni flatpak[3606]: 2024-03-16T12:04:42.473Z [Modules] No module updates available.
Mär 16 13:04:42 Ni flatpak[3606]: legacyModuleUpdater: update-check-finished
Mär 16 13:04:42 Ni flatpak[3606]: legacyModuleUpdater: installed-module discord_rpc 1 1 true
Mär 16 13:04:42 Ni flatpak[3606]: mainScreen.UpdaterEvents: UPDATER_HISTORY_QUERY_AND_TRUNCATE
Mär 16 13:04:42 Ni brave[3819]: Failed to load module "colorreload-gtk-module"
Mär 16 13:04:42 Ni brave[3819]: Failed to load module "window-decorations-gtk-module"
Mär 16 13:04:42 Ni brave[3819]: Failed to load module "appmenu-gtk-module"
Mär 16 13:04:42 Ni flatpak[3606]: mainScreen.on(did-finish-load) false false
Mär 16 13:04:42 Ni flatpak[3606]: splashScreen.pageReady
Mär 16 13:04:42 Ni flatpak[3606]: blackbox: 2024-03-16T12:04:42.954Z 7 ✅ webContents.did-finish-load web2
Mär 16 13:04:42 Ni flatpak[3711]: [51:0316/130442.958701:ERROR:shared_image_factory.cc(575)] Could not find SharedImageBackingFactory with params: usage: Gles2|Raster|DisplayRead|Scanout, format: BGRA_8888, share_between_threads: 0, gmb_type: shared_memory
Mär 16 13:04:42 Ni flatpak[3711]: [51:0316/130442.960061:ERROR:shared_image_factory.cc(575)] Could not find SharedImageBackingFactory with params: usage: Gles2|Raster|DisplayRead|Scanout, format: BGRA_8888, share_between_threads: 0, gmb_type: shared_memory
Mär 16 13:04:42 Ni flatpak[3711]: [51:0316/130442.962161:ERROR:shared_image_factory.cc(575)] Could not find SharedImageBackingFactory with params: usage: Gles2|Raster|DisplayRead|Scanout, format: BGRA_8888, share_between_threads: 0, gmb_type: shared_memory
Mär 16 13:04:42 Ni flatpak[3711]: [51:0316/130442.963889:ERROR:shared_image_factory.cc(575)] Could not find SharedImageBackingFactory with params: usage: Gles2|Raster|DisplayRead|Scanout, format: BGRA_8888, share_between_threads: 0, gmb_type: shared_memory
Mär 16 13:04:42 Ni flatpak[3711]: [51:0316/130442.965168:ERROR:shared_image_factory.cc(575)] Could not find SharedImageBackingFactory with params: usage: Gles2|Raster|DisplayRead|Scanout, format: BGRA_8888, share_between_threads: 0, gmb_type: shared_memory
Mär 16 13:04:43 Ni flatpak[3606]: blackbox: 2024-03-16T12:04:43.093Z 8 window.close win1
Mär 16 13:04:43 Ni flatpak[3606]: blackbox: 2024-03-16T12:04:43.202Z 9 webContents.destroyed web1
Mär 16 13:04:43 Ni flatpak[3606]: blackbox: 2024-03-16T12:04:43.292Z 10 window.closed win1
Mär 16 13:04:43 Ni flatpak[3606]: Error occurred in handler for 'bd-get-accent-color': TypeError: e.systemPreferences.getAccentColor is not a function
Mär 16 13:04:43 Ni flatpak[3606]:     at D (/home/sven/.var/app/com.discordapp.Discord/config/BetterDiscord/data/betterdiscord.asar/injector.js:1:6662)
Mär 16 13:04:43 Ni flatpak[3606]:     at node:electron/js2c/browser_init:2:97909
Mär 16 13:04:43 Ni flatpak[3606]:     at EventEmitter.<anonymous> (node:electron/js2c/browser_init:2:81422)
Mär 16 13:04:43 Ni flatpak[3606]:     at EventEmitter.emit (node:events:513:28)
Mär 16 13:04:43 Ni flatpak[3606]:     at EventEmitter.emit (node:domain:489:12)
Mär 16 13:04:43 Ni flatpak[3606]:     at emitter.emit (/app/discord/resources/app.asar/node_modules/@sentry/electron/main/integrations/electron-breadcrumbs.js:116:20)
Mär 16 13:04:43 Ni flatpak[3711]: [51:0316/130443.846367:ERROR:shared_image_factory.cc(575)] Could not find SharedImageBackingFactory with params: usage: Gles2|Raster|DisplayRead|Scanout, format: BGRA_8888, share_between_threads: 0, gmb_type: shared_memory
Mär 16 13:04:44 Ni flatpak[3711]: [51:0316/130444.311709:ERROR:shared_image_factory.cc(575)] Could not find SharedImageBackingFactory with params: usage: Gles2|Raster|DisplayRead|Scanout, format: BGRA_8888, share_between_threads: 0, gmb_type: shared_memory
Mär 16 13:04:44 Ni flatpak[3711]: [51:0316/130444.311866:ERROR:shared_image_factory.cc(575)] Could not find SharedImageBackingFactory with params: usage: Gles2|Raster|DisplayRead|Scanout, format: BGRA_8888, share_between_threads: 0, gmb_type: shared_memory
Mär 16 13:04:44 Ni flatpak[3711]: [51:0316/130444.311979:ERROR:shared_image_factory.cc(575)] Could not find SharedImageBackingFactory with params: usage: Gles2|Raster|DisplayRead|Scanout, format: BGRA_8888, share_between_threads: 0, gmb_type: shared_memory
Mär 16 13:04:44 Ni flatpak[3711]: [51:0316/130444.312047:ERROR:shared_image_factory.cc(575)] Could not find SharedImageBackingFactory with params: usage: Gles2|Raster|DisplayRead|Scanout, format: BGRA_8888, share_between_threads: 0, gmb_type: shared_memory
Mär 16 13:04:46 Ni krunner[3819]: [2:2:0316/130446.366480:ERROR:object_proxy.cc(576)] Failed to call method: org.kde.KWallet.isEnabled: object_path= /modules/kwalletd6: org.freedesktop.DBus.Error.ServiceUnknown: org.freedesktop.DBus.Error.ServiceUnknown
Mär 16 13:04:46 Ni krunner[3819]: [2:2:0316/130446.372739:ERROR:kwallet_dbus.cc(112)] Error contacting kwalletd6 (isEnabled)
Mär 16 13:04:46 Ni krunner[3819]: [2:2:0316/130446.439733:ERROR:object_proxy.cc(576)] Failed to call method: org.kde.KLauncher.start_service_by_desktop_name: object_path= /KLauncher: org.freedesktop.DBus.Error.ServiceUnknown: org.freedesktop.DBus.Error.ServiceUnknown
Mär 16 13:04:46 Ni krunner[3819]: [2:2:0316/130446.439750:ERROR:kwallet_dbus.cc(81)] Error contacting klauncher to start kwalletd6
Mär 16 13:04:46 Ni krunner[3819]: [2:2:0316/130446.439939:ERROR:object_proxy.cc(576)] Failed to call method: org.kde.KWallet.close: object_path= /modules/kwalletd6: org.freedesktop.DBus.Error.ServiceUnknown: org.freedesktop.DBus.Error.ServiceUnknown
Mär 16 13:04:46 Ni krunner[3819]: [2:2:0316/130446.439948:ERROR:kwallet_dbus.cc(503)] Error contacting kwalletd6 (close)
Mär 16 13:04:46 Ni krunner[3719]: kf.runner: Error requesting matches; calling "org.kde.runners.baloo"  : "org.freedesktop.DBus.Error.NoReply" "Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken."
Mär 16 13:04:46 Ni krunner[3819]: [2:2:0316/130446.547924:ERROR:policy_logger.cc(157)] :components/enterprise/browser/controller/chrome_browser_cloud_management_controller.cc(161) Cloud management controller initialization aborted as CBCM is not enabled. Please use the `--enable-chrome-browser-cloud-management` command line flag to enable it if you are not using the official Google Chrome build.
Mär 16 13:04:46 Ni systemd[3156]: Started Consume pending crashes using DrKonqi.
Mär 16 13:04:46 Ni drkonqi-coredump-processor[4093]: "/nix/store/i5al3090rjzbsa3gh20wfpcb9p1q2crh-powerdevil-6.0.0/libexec/.org_kde_powerdevil-wrapped" 3406 "/var/lib/systemd/coredump/core.\\x2eorg_kde_powerd.1001.c26300332f60440cb2e20381b67f27e0.3406.1709988626000000.zst"
Mär 16 13:04:46 Ni systemd[3156]: Started Launch DrKonqi for a systemd-coredump crash (PID 4093/UID 1001).
Mär 16 13:04:46 Ni drkonqi-coredump-processor[4093]: "/nix/store/i5al3090rjzbsa3gh20wfpcb9p1q2crh-powerdevil-6.0.0/libexec/.org_kde_powerdevil-wrapped" 3402 "/var/lib/systemd/coredump/core.\\x2eorg_kde_powerd.1001.84bb2b7d1b024345afce9a832b175378.3402.1710001481000000.zst"
Mär 16 13:04:46 Ni drkonqi-coredump-launcher[4097]: Unable to find file for pid 3406 expected at "kcrash-metadata/.org_kde_powerdevil-wrapped.c26300332f60440cb2e20381b67f27e0.3406.ini"
Mär 16 13:04:46 Ni systemd[3156]: Started Launch DrKonqi for a systemd-coredump crash (PID 4093/UID 1001).
Mär 16 13:04:47 Ni drkonqi-coredump-launcher[4098]: Unable to find file for pid 3402 expected at "kcrash-metadata/.org_kde_powerdevil-wrapped.84bb2b7d1b024345afce9a832b175378.3402.ini"
Mär 16 13:04:47 Ni drkonqi-coredump-processor[4093]: "/nix/store/i5al3090rjzbsa3gh20wfpcb9p1q2crh-powerdevil-6.0.0/libexec/.org_kde_powerdevil-wrapped" 3405 "/var/lib/systemd/coredump/core.\\x2eorg_kde_powerd.1001.b0e74a6480bf4f16883cc4ea740dc2bf.3405.1710023452000000.zst"
Mär 16 13:04:47 Ni systemd[3156]: Started Launch DrKonqi for a systemd-coredump crash (PID 4093/UID 1001).
Mär 16 13:04:47 Ni drkonqi-coredump-processor[4093]: "/nix/store/d9y7y0qk2zqpd6j779r7zl2jnpp366gp-kdeconnect-kde-24.02.0/libexec/.kdeconnectd-wrapped" 4193 "/var/lib/systemd/coredump/core.\\x2ekdeconnectd-wr.1001.7240412e849c47648074f3da379808f7.4193.1710026771000000.zst"
Mär 16 13:04:47 Ni drkonqi-coredump-launcher[4099]: Unable to find file for pid 3405 expected at "kcrash-metadata/.org_kde_powerdevil-wrapped.b0e74a6480bf4f16883cc4ea740dc2bf.3405.ini"
Mär 16 13:04:47 Ni systemd[3156]: Started Launch DrKonqi for a systemd-coredump crash (PID 4093/UID 1001).
Mär 16 13:04:47 Ni drkonqi-coredump-processor[4093]: "/nix/store/d9y7y0qk2zqpd6j779r7zl2jnpp366gp-kdeconnect-kde-24.02.0/libexec/.kdeconnectd-wrapped" 4209 "/var/lib/systemd/coredump/core.\\x2ekdeconnectd-wr.1001.7240412e849c47648074f3da379808f7.4209.1710026771000000.zst"
Mär 16 13:04:47 Ni drkonqi-coredump-launcher[4102]: Unable to find file for pid 4193 expected at "kcrash-metadata/.kdeconnectd-wrapped.7240412e849c47648074f3da379808f7.4193.ini"
Mär 16 13:04:47 Ni systemd[3156]: Started Launch DrKonqi for a systemd-coredump crash (PID 4093/UID 1001).
Mär 16 13:04:47 Ni drkonqi-coredump-processor[4093]: "/app/discord/Discord" 4980 "/var/lib/systemd/coredump/core.Discord.1001.7240412e849c47648074f3da379808f7.4980.1710026915000000.zst"
Mär 16 13:04:47 Ni drkonqi-coredump-launcher[4107]: Unable to find file for pid 4209 expected at "kcrash-metadata/.kdeconnectd-wrapped.7240412e849c47648074f3da379808f7.4209.ini"
Mär 16 13:04:47 Ni systemd[3156]: Started Launch DrKonqi for a systemd-coredump crash (PID 4093/UID 1001).
Mär 16 13:04:47 Ni drkonqi-coredump-processor[4093]: "/nix/store/7brazl8m0rhc8yacpw98flwaxs5g12qz-plasma-workspace-6.0.0/bin/.plasmashell-wrapped" 4546 "/var/lib/systemd/coredump/core.\\x2eplasmashell-wr.1001.7240412e849c47648074f3da379808f7.4546.1710026938000000.zst"
Mär 16 13:04:47 Ni drkonqi-coredump-launcher[4110]: Unable to find file for pid 4980 expected at "kcrash-metadata/Discord.7240412e849c47648074f3da379808f7.4980.ini"
Mär 16 13:04:47 Ni systemd[3156]: Started Launch DrKonqi for a systemd-coredump crash (PID 4093/UID 1001).
Mär 16 13:04:47 Ni drkonqi-coredump-processor[4093]: "/nix/store/9gly03qq63dik3x591m2gm528lkwdmd4-drkonqi-6.0.0/libexec/.drkonqi-wrapped" 5660 "/var/lib/systemd/coredump/core.\\x2edrkonqi-wrappe.1001.7240412e849c47648074f3da379808f7.5660.1710026940000000.zst"
Mär 16 13:04:47 Ni drkonqi-coredump-launcher[4111]: Unable to find file for pid 4546 expected at "kcrash-metadata/.plasmashell-wrapped.7240412e849c47648074f3da379808f7.4546.ini"
Mär 16 13:04:47 Ni systemd[3156]: Started Launch DrKonqi for a systemd-coredump crash (PID 4093/UID 1001).
Mär 16 13:04:47 Ni drkonqi-coredump-processor[4093]: "/nix/store/7brazl8m0rhc8yacpw98flwaxs5g12qz-plasma-workspace-6.0.0/bin/.plasmashell-wrapped" 5658 "/var/lib/systemd/coredump/core.\\x2eplasmashell-wr.1001.7240412e849c47648074f3da379808f7.5658.1710026940000000.zst"
Mär 16 13:04:47 Ni drkonqi-coredump-launcher[4112]: Unable to find file for pid 5660 expected at "kcrash-metadata/.drkonqi-wrapped.7240412e849c47648074f3da379808f7.5660.ini"
Mär 16 13:04:47 Ni systemd[3156]: Started Launch DrKonqi for a systemd-coredump crash (PID 4093/UID 1001).
Mär 16 13:04:47 Ni drkonqi-coredump-processor[4093]: "/nix/store/7brazl8m0rhc8yacpw98flwaxs5g12qz-plasma-workspace-6.0.0/bin/.plasmashell-wrapped" 5692 "/var/lib/systemd/coredump/core.\\x2eplasmashell-wr.1001.7240412e849c47648074f3da379808f7.5692.1710026940000000.zst"
Mär 16 13:04:47 Ni drkonqi-coredump-launcher[4117]: Unable to find file for pid 5658 expected at "kcrash-metadata/.plasmashell-wrapped.7240412e849c47648074f3da379808f7.5658.ini"
Mär 16 13:04:47 Ni systemd[3156]: Started Launch DrKonqi for a systemd-coredump crash (PID 4093/UID 1001).
Mär 16 13:04:47 Ni drkonqi-coredump-processor[4093]: "/nix/store/7brazl8m0rhc8yacpw98flwaxs5g12qz-plasma-workspace-6.0.0/bin/.plasmashell-wrapped" 5720 "/var/lib/systemd/coredump/core.\\x2eplasmashell-wr.1001.7240412e849c47648074f3da379808f7.5720.1710026940000000.zst"
Mär 16 13:04:47 Ni drkonqi-coredump-launcher[4120]: Unable to find file for pid 5692 expected at "kcrash-metadata/.plasmashell-wrapped.7240412e849c47648074f3da379808f7.5692.ini"
Mär 16 13:04:47 Ni systemd[3156]: Started Launch DrKonqi for a systemd-coredump crash (PID 4093/UID 1001).
Mär 16 13:04:47 Ni drkonqi-coredump-processor[4093]: "/nix/store/03kcx48jq96lxm7pjv2ap05596nwy00s-kwin-6.0.0/bin/.kwin_x11-wrapped" 6094 "/var/lib/systemd/coredump/core.\\x2ekwin_x11-wrapp.1001.7240412e849c47648074f3da379808f7.6094.1710027006000000.zst"
Mär 16 13:04:47 Ni drkonqi-coredump-launcher[4123]: Unable to find file for pid 5720 expected at "kcrash-metadata/.plasmashell-wrapped.7240412e849c47648074f3da379808f7.5720.ini"
Mär 16 13:04:47 Ni systemd[3156]: Started Launch DrKonqi for a systemd-coredump crash (PID 4093/UID 1001).
Mär 16 13:04:47 Ni drkonqi-coredump-processor[4093]: "/nix/store/03kcx48jq96lxm7pjv2ap05596nwy00s-kwin-6.0.0/bin/.kwin_x11-wrapped" 6113 "/var/lib/systemd/coredump/core.\\x2ekwin_x11-wrapp.1001.7240412e849c47648074f3da379808f7.6113.1710027006000000.zst"
Mär 16 13:04:47 Ni drkonqi-coredump-launcher[4128]: Unable to find file for pid 6094 expected at "kcrash-metadata/.kwin_x11-wrapped.7240412e849c47648074f3da379808f7.6094.ini"
Mär 16 13:04:47 Ni systemd[3156]: Started Launch DrKonqi for a systemd-coredump crash (PID 4093/UID 1001).
Mär 16 13:04:47 Ni drkonqi-coredump-processor[4093]: "/nix/store/03kcx48jq96lxm7pjv2ap05596nwy00s-kwin-6.0.0/bin/.kwin_x11-wrapped" 6140 "/var/lib/systemd/coredump/core.\\x2ekwin_x11-wrapp.1001.7240412e849c47648074f3da379808f7.6140.1710027007000000.zst"
Mär 16 13:04:47 Ni drkonqi-coredump-launcher[4129]: Unable to find file for pid 6113 expected at "kcrash-metadata/.kwin_x11-wrapped.7240412e849c47648074f3da379808f7.6113.ini"
Mär 16 13:04:47 Ni systemd[3156]: Started Launch DrKonqi for a systemd-coredump crash (PID 4093/UID 1001).
Mär 16 13:04:47 Ni drkonqi-coredump-processor[4093]: "/nix/store/03kcx48jq96lxm7pjv2ap05596nwy00s-kwin-6.0.0/bin/.kwin_x11-wrapped" 6164 "/var/lib/systemd/coredump/core.\\x2ekwin_x11-wrapp.1001.7240412e849c47648074f3da379808f7.6164.1710027007000000.zst"
Mär 16 13:04:47 Ni drkonqi-coredump-launcher[4130]: Unable to find file for pid 6140 expected at "kcrash-metadata/.kwin_x11-wrapped.7240412e849c47648074f3da379808f7.6140.ini"
Mär 16 13:04:47 Ni systemd[3156]: Started Launch DrKonqi for a systemd-coredump crash (PID 4093/UID 1001).
Mär 16 13:04:47 Ni drkonqi-coredump-processor[4093]: "/nix/store/03kcx48jq96lxm7pjv2ap05596nwy00s-kwin-6.0.0/bin/.kwin_x11-wrapped" 6179 "/var/lib/systemd/coredump/core.\\x2ekwin_x11-wrapp.1001.7240412e849c47648074f3da379808f7.6179.1710027008000000.zst"
Mär 16 13:04:47 Ni drkonqi-coredump-launcher[4132]: Unable to find file for pid 6164 expected at "kcrash-metadata/.kwin_x11-wrapped.7240412e849c47648074f3da379808f7.6164.ini"
Mär 16 13:04:47 Ni systemd[3156]: Started Launch DrKonqi for a systemd-coredump crash (PID 4093/UID 1001).
Mär 16 13:04:47 Ni drkonqi-coredump-launcher[4136]: Unable to find file for pid 6179 expected at "kcrash-metadata/.kwin_x11-wrapped.7240412e849c47648074f3da379808f7.6179.ini"
Mär 16 13:04:47 Ni drkonqi-coredump-processor[4093]: "/nix/store/i5al3090rjzbsa3gh20wfpcb9p1q2crh-powerdevil-6.0.0/libexec/.org_kde_powerdevil-wrapped" 3399 "/var/lib/systemd/coredump/core.\\x2eorg_kde_powerd.1001.f28769fb3dda43b8898f2124395ceea2.3399.1710028511000000.zst"
Mär 16 13:04:47 Ni systemd[3156]: Started Launch DrKonqi for a systemd-coredump crash (PID 4093/UID 1001).
Mär 16 13:04:47 Ni drkonqi-coredump-processor[4093]: "/nix/store/cll8x7yjsgj6zlnmyva057ryrzg6csbv-powerdevil-6.0.1/libexec/.org_kde_powerdevil-wrapped" 3425 "/var/lib/systemd/coredump/core.\\x2eorg_kde_powerd.1001.ddb42eb56ebf49069700550d4cbc2779.3425.1710362657000000.zst"
Mär 16 13:04:47 Ni drkonqi-coredump-launcher[4137]: Unable to find file for pid 3399 expected at "kcrash-metadata/.org_kde_powerdevil-wrapped.f28769fb3dda43b8898f2124395ceea2.3399.ini"
Mär 16 13:04:47 Ni systemd[3156]: Started Launch DrKonqi for a systemd-coredump crash (PID 4093/UID 1001).
Mär 16 13:04:47 Ni drkonqi-coredump-processor[4093]: "/app/discord/Discord" 3969 "/var/lib/systemd/coredump/core.Discord.1001.fc64a62c954e464981cb20554a275bf9.3969.1710364608000000.zst"
Mär 16 13:04:47 Ni drkonqi-coredump-launcher[4146]: Unable to find file for pid 3425 expected at "kcrash-metadata/.org_kde_powerdevil-wrapped.ddb42eb56ebf49069700550d4cbc2779.3425.ini"
Mär 16 13:04:47 Ni systemd[3156]: Started Launch DrKonqi for a systemd-coredump crash (PID 4093/UID 1001).
Mär 16 13:04:47 Ni drkonqi-coredump-launcher[4147]: Unable to find file for pid 3969 expected at "kcrash-metadata/Discord.fc64a62c954e464981cb20554a275bf9.3969.ini"
```
