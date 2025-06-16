From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: missing portals if autologin enabled
Date: Mon, 16 Jun 2025 21:39:32 +0000
Message-ID: <411781.c2978237858@nixpkgs.nixlore.dev>
In-Reply-To: <411781@nixpkgs.nixlore.dev>
References: <411781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411781#issuecomment-2978237858
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those errors are fine. What does `journalctl -b 0 | grep cosmic` show?

Output:
```
systemd[1]: Starting cosmic-greeter-daemon.service...
systemd[1]: Started cosmic-greeter-daemon.service.
cosmic-session[1928]: Starting cosmic-session
cosmic-session[1928]: starting process ' COSMIC_SESSION_SOCK=12 cosmic-comp '
cosmic-session[1928]: 2025-06-16T21:38:11.536076Z  INFO cosmic_session: Starting cosmic-session
cosmic-session[1928]: 2025-06-16T21:38:11.536157Z  INFO launch_pad: starting process ' COSMIC_SESSION_SOCK=12 cosmic-comp '
.cosmic-comp-wrapped[1944]: Key-Binding 'Period' only matched case insensitive for "period"
.cosmic-comp-wrapped[1944]: Key-Binding 'Comma' only matched case insensitive for "comma"
.cosmic-comp-wrapped[1944]: tiling exceptions custom config error: GetKey("tiling_exception_custom", Os { code: 2, kind: NotFound, message: "No such file or directory" })
.cosmic-comp-wrapped[1944]: Unable to become drm master, assuming unprivileged mode
.cosmic-comp-wrapped[1944]: pinned workspace: PinnedWorkspace { output: OutputMatch { name: "HDMI-A-1", edid: Some(EdidProduct { manufacturer: ['G', 'S', 'M'], product: 23224, serial: Some(16843009), manufacture_week: 1, manufacture_year: 2014, model_year: None }) }, tiling_enabled: true }
cosmic-session[1928]: got environmental variables from cosmic-comp: [("DISPLAY", ":0"), ("WAYLAND_DISPLAY", "wayland-1")]
cosmic-session[1928]: 2025-06-16T21:38:12.006210Z  INFO cosmic_session: got environmental variables from cosmic-comp: [("DISPLAY", ":0"), ("WAYLAND_DISPLAY", "wayland-1")]
cosmic-session[1928]: starting process ' cosmic-settings-daemon '
cosmic-session[1928]: 2025-06-16T21:38:12.011421Z  INFO launch_pad: starting process ' cosmic-settings-daemon '
cosmic-session[1928]: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland DAEMON_NOTIFICATIONS_FD=23 WAYLAND_SOCKET=25 cosmic-notifications '
cosmic-session[1928]: 2025-06-16T21:38:12.027771Z  INFO launch_pad: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland DAEMON_NOTIFICATIONS_FD=23 WAYLAND_SOCKET=25 cosmic-notifications '
cosmic-session[1928]: sending 1 fds
cosmic-session[1928]: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland PANEL_NOTIFICATIONS_FD=21 WAYLAND_SOCKET=25 cosmic-panel '
cosmic-session[1928]: 2025-06-16T21:38:12.028836Z  INFO cosmic_session::comp: sending 1 fds
cosmic-session[1928]: 2025-06-16T21:38:12.028857Z  INFO launch_pad: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland PANEL_NOTIFICATIONS_FD=21 WAYLAND_SOCKET=25 cosmic-panel '
cosmic-session[1928]: sending 1 fds
cosmic-session[1928]: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=25 cosmic-app-library '
cosmic-session[1928]: 2025-06-16T21:38:12.029913Z  INFO cosmic_session::comp: sending 1 fds
cosmic-session[1928]: 2025-06-16T21:38:12.029929Z  INFO launch_pad: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=25 cosmic-app-library '
cosmic-session[1928]: sending 1 fds
cosmic-session[1928]: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=40 cosmic-launcher '
cosmic-session[1928]: 2025-06-16T21:38:12.033819Z  INFO cosmic_session::comp: sending 1 fds
cosmic-session[1928]: 2025-06-16T21:38:12.033838Z  INFO launch_pad: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=40 cosmic-launcher '
cosmic-session[1928]: sending 1 fds
cosmic-session[1928]: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=44 cosmic-workspaces '
cosmic-session[1928]: 2025-06-16T21:38:12.040162Z  INFO cosmic_session::comp: sending 1 fds
cosmic-session[1928]: 2025-06-16T21:38:12.040182Z  INFO launch_pad: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=44 cosmic-workspaces '
cosmic-session[1928]: sending 1 fds
cosmic-session[1928]: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=51 cosmic-osd '
cosmic-session[1928]: 2025-06-16T21:38:12.048964Z  INFO cosmic_session::comp: sending 1 fds
cosmic-session[1928]: 2025-06-16T21:38:12.048987Z  INFO launch_pad: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=51 cosmic-osd '
cosmic-session[1928]: sending 1 fds
cosmic-session[1928]: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=57 cosmic-bg '
cosmic-session[1928]: 2025-06-16T21:38:12.053366Z  INFO cosmic_session::comp: sending 1 fds
cosmic-session[1928]: 2025-06-16T21:38:12.053395Z  INFO launch_pad: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=57 cosmic-bg '
systemd[1874]: Started cosmic-app-library.scope.
systemd[1874]: Started cosmic-launcher.scope.
cosmic-session[1928]: sending 1 fds
cosmic-session[1928]: 2025-06-16T21:38:12.079075Z  INFO cosmic_session::comp: sending 1 fds
cosmic-session[1928]: 2025-06-16T21:38:12.079103Z  INFO launch_pad: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=25 cosmic-greeter '
cosmic-session[1928]: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=25 cosmic-greeter '
cosmic-session[1928]: sending 1 fds
cosmic-session[1928]: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=67 cosmic-files-applet '
cosmic-session[1928]: 2025-06-16T21:38:12.087855Z  INFO cosmic_session::comp: sending 1 fds
cosmic-session[1928]: 2025-06-16T21:38:12.087872Z  INFO launch_pad: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=67 cosmic-files-applet '
systemd[1874]: Started cosmic-workspaces.scope.
cosmic-session[1928]: sending 1 fds
cosmic-session[1928]: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=71 cosmic-idle '
cosmic-session[1928]: 2025-06-16T21:38:12.091571Z  INFO cosmic_session::comp: sending 1 fds
cosmic-session[1928]: 2025-06-16T21:38:12.091589Z  INFO launch_pad: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=71 cosmic-idle '
systemd[1874]: Started cosmic-bg.scope.
systemd[1874]: Started cosmic-osd.scope.
cosmic-session[1928]: sending 1 fds
cosmic-session[1928]: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=78 PORTAL_WAYLAND_SOCKET=57 /nix/store/sybwmbl6dcqwjfppq6br5h98c6nyg3m9-xdg-desktop-portal-cosmic-1.0.0-alpha.7/libexec/xdg-desktop-portal-cosmic '
cosmic-session[1928]: 2025-06-16T21:38:12.099979Z  INFO cosmic_session::comp: sending 1 fds
cosmic-session[1928]: 2025-06-16T21:38:12.100008Z  INFO launch_pad: starting process ' DISPLAY=:0 WAYLAND_DISPLAY=wayland-1 XDG_SESSION_TYPE=wayland WAYLAND_SOCKET=78 PORTAL_WAYLAND_SOCKET=57 /nix/store/sybwmbl6dcqwjfppq6br5h98c6nyg3m9-xdg-desktop-portal-cosmic-1.0.0-alpha.7/libexec/xdg-desktop-portal-cosmic '
.cosmic-launcher-wrapped[2026]: Failed to activate another instance
cosmic-session[1928]: sending 2 fds
cosmic-session[1928]: 2025-06-16T21:38:12.106079Z  INFO cosmic_session::comp: sending 2 fds
systemd[1874]: Started cosmic-files-applet.scope.
systemd[1874]: Started cosmic-greeter.scope.
systemd[1874]: Started cosmic-idle.scope.
systemd[1874]: Started xdg-desktop-portal-cosmic.scope.
cosmic-session[1928]: [2025-06-16T21:38:12Z ERROR cosmic_settings_config::shortcuts] failed to read system shortcuts config 'system_actions': RonSpanned(SpannedError { code: NoSuchEnumVariant { expected: ["AppLibrary", "BrightnessDown", "BrightnessUp", "HomeFolder", "KeyboardBrightnessDown", "KeyboardBrightnessUp", "Launcher", "LockScreen", "Mute", "MuteMic", "PlayPause", "PlayNext", "PlayPrev", "Screenshot", "Terminal", "VolumeLower", "VolumeRaise", "WebBrowser", "WindowSwitcher", "WindowSwitcherPrevious", "WorkspaceOverview"], found: "InputSourceSwitch", outer: Some("System") }, position: Position { line: 9, col: 22 } })
cosmic-session[1928]: [2025-06-16T21:38:12Z ERROR cosmic_settings_config::shortcuts] failed to read local shortcuts config 'system_actions': RonSpanned(SpannedError { code: NoSuchEnumVariant { expected: ["AppLibrary", "BrightnessDown", "BrightnessUp", "HomeFolder", "KeyboardBrightnessDown", "KeyboardBrightnessUp", "Launcher", "LockScreen", "Mute", "MuteMic", "PlayPause", "PlayNext", "PlayPrev", "Screenshot", "Terminal", "VolumeLower", "VolumeRaise", "WebBrowser", "WindowSwitcher", "WindowSwitcherPrevious", "WorkspaceOverview"], found: "InputSourceSwitch", outer: Some("System") }, position: Position { line: 9, col: 22 } })
cosmic-session[1928]: 2025-06-16T21:38:12.126115Z  WARN cosmic-idle: cosmic_session: [2025-06-16T21:38:12Z ERROR cosmic_settings_config::shortcuts] failed to read system shortcuts config 'system_actions': RonSpanned(SpannedError { code: NoSuchEnumVariant { expected: ["AppLibrary", "BrightnessDown", "BrightnessUp", "HomeFolder", "KeyboardBrightnessDown", "KeyboardBrightnessUp", "Launcher", "LockScreen", "Mute", "MuteMic", "PlayPause", "PlayNext", "PlayPrev", "Screenshot", "Terminal", "VolumeLower", "VolumeRaise", "WebBrowser", "WindowSwitcher", "WindowSwitcherPrevious", "WorkspaceOverview"], found: "InputSourceSwitch", outer: Some("System") }, position: Position { line: 9, col: 22 } })
cosmic-session[1928]: 2025-06-16T21:38:12.126133Z  WARN cosmic-idle: cosmic_session: [2025-06-16T21:38:12Z ERROR cosmic_settings_config::shortcuts] failed to read local shortcuts config 'system_actions': RonSpanned(SpannedError { code: NoSuchEnumVariant { expected: ["AppLibrary", "BrightnessDown", "BrightnessUp", "HomeFolder", "KeyboardBrightnessDown", "KeyboardBrightnessUp", "Launcher", "LockScreen", "Mute", "MuteMic", "PlayPause", "PlayNext", "PlayPrev", "Screenshot", "Terminal", "VolumeLower", "VolumeRaise", "WebBrowser", "WindowSwitcher", "WindowSwitcherPrevious", "WorkspaceOverview"], found: "InputSourceSwitch", outer: Some("System") }, position: Position { line: 9, col: 22 } })
dbus-daemon[1155]: [system] Activating via systemd: service name='org.freedesktop.UPower' unit='upower.service' requested by ':1.26' (uid=1000 pid=2041 comm="cosmic-idle")
dbus-daemon[1155]: [system] Activating via systemd: service name='org.freedesktop.locale1' unit='dbus-org.freedesktop.locale1.service' requested by ':1.27' (uid=1000 pid=2017 comm="cosmic-settings-daemon")
cosmic-session[1928]: [2025-06-16T21:38:12Z WARN  cosmic_files] failed to locate desktop directory, falling back to "/home/tornax/Desktop"
cosmic-session[1928]: 2025-06-16T21:38:12.206909Z  WARN cosmic-files-applet: cosmic_session: [2025-06-16T21:38:12Z WARN  cosmic_files] failed to locate desktop directory, falling back to "/home/tornax/Desktop"
cosmic-session[1928]: Failed to reset the application of the theme to gtk. Io(Os { code: 2, kind: NotFound, message: "No such file or directory" })
cosmic-session[1928]: 2025-06-16T21:38:12.718727Z  WARN cosmic-settings-daemon: cosmic_session: Failed to reset the application of the theme to gtk. Io(Os { code: 2, kind: NotFound, message: "No such file or directory" })
dbus-daemon[1155]: [system] Activating via systemd: service name='org.freedesktop.timedate1' unit='dbus-org.freedesktop.timedate1.service' requested by ':1.41' (uid=1000 pid=2039 comm="cosmic-greeter")
cosmic-session[1928]: Failed to watch theme org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.GeoClue2 was not provided by any .service files. Will try again in 0s
cosmic-session[1928]: 2025-06-16T21:38:12.721459Z  WARN cosmic-settings-daemon: cosmic_session: Failed to watch theme org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.GeoClue2 was not provided by any .service files. Will try again in 0s
cosmic-session[1928]: [2025-06-16T21:38:12Z ERROR cosmic_settings_subscriptions::upower::kbdbacklight] Error listening to KbdBacklight: org.freedesktop.DBus.Error.UnknownMethod: Object does not exist at path “/org/freedesktop/UPower/KbdBacklight”
cosmic-session[1928]: 2025-06-16T21:38:12.724952Z  WARN cosmic-osd: cosmic_session: [2025-06-16T21:38:12Z ERROR cosmic_settings_subscriptions::upower::kbdbacklight] Error listening to KbdBacklight: org.freedesktop.DBus.Error.UnknownMethod: Object does not exist at path “/org/freedesktop/UPower/KbdBacklight”
polkitd[1309]: Registered Authentication Agent for unix-session:1 (system bus name :1.48 [cosmic-osd], object path /com/system76/CosmicOsd, locale en_US)
cosmic-session[1928]: [2025-06-16T21:38:12Z WARN  cosmic_files::tab] failed to get item for "/home/tornax/Desktop": failed to read metadata for "/home/tornax/Desktop": No such file or directory (os error 2)
cosmic-session[1928]: 2025-06-16T21:38:12.770010Z  WARN cosmic-files-applet: cosmic_session: [2025-06-16T21:38:12Z WARN  cosmic_files::tab] failed to get item for "/home/tornax/Desktop": failed to read metadata for "/home/tornax/Desktop": No such file or directory (os error 2)
dbus-daemon[1902]: [session uid=1000 pid=1902] Activating via systemd: service name='org.gtk.vfs.UDisks2VolumeMonitor' unit='gvfs-udisks2-volume-monitor.service' requested by ':1.64' (uid=1000 pid=2040 comm="cosmic-files-applet")
cosmic-session[1928]: Failed to reset the application of the theme to gtk. Io(Os { code: 2, kind: NotFound, message: "No such file or directory" })
cosmic-session[1928]: 2025-06-16T21:38:12.822486Z  WARN cosmic-settings-daemon: cosmic_session: Failed to reset the application of the theme to gtk. Io(Os { code: 2, kind: NotFound, message: "No such file or directory" })
cosmic-session[1928]: Failed to watch theme org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.GeoClue2 was not provided by any .service files. Will try again in 0s
cosmic-session[1928]: 2025-06-16T21:38:12.823195Z  WARN cosmic-settings-daemon: cosmic_session: Failed to watch theme org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.GeoClue2 was not provided by any .service files. Will try again in 0s
cosmic-session[1928]: [2025-06-16T21:38:12Z WARN  wgpu_hal::gles::egl] Re-initializing Gles context due to Wayland window
cosmic-session[1928]: 2025-06-16T21:38:12.854499Z  WARN xdg-desktop-portal-cosmic: cosmic_session: [2025-06-16T21:38:12Z WARN  wgpu_hal::gles::egl] Re-initializing Gles context due to Wayland window
cosmic-session[1928]: [2025-06-16T21:38:12Z WARN  wgpu_hal::gles::egl] Re-initializing Gles context due to Wayland window
cosmic-session[1928]: 2025-06-16T21:38:12.860269Z  WARN cosmic-files-applet: cosmic_session: [2025-06-16T21:38:12Z WARN  wgpu_hal::gles::egl] Re-initializing Gles context due to Wayland window
dbus-daemon[1902]: [session uid=1000 pid=1902] Activating via systemd: service name='org.gtk.vfs.MTPVolumeMonitor' unit='gvfs-mtp-volume-monitor.service' requested by ':1.64' (uid=1000 pid=2040 comm="cosmic-files-applet")
dbus-daemon[1902]: [session uid=1000 pid=1902] Activating via systemd: service name='org.gtk.vfs.GPhoto2VolumeMonitor' unit='gvfs-gphoto2-volume-monitor.service' requested by ':1.64' (uid=1000 pid=2040 comm="cosmic-files-applet")
dbus-daemon[1902]: [session uid=1000 pid=1902] Activating via systemd: service name='org.gtk.vfs.GoaVolumeMonitor' unit='gvfs-goa-volume-monitor.service' requested by ':1.64' (uid=1000 pid=2040 comm="cosmic-files-applet")
cosmic-session[1928]: Failed to reset the application of the theme to gtk. Io(Os { code: 2, kind: NotFound, message: "No such file or directory" })
cosmic-session[1928]: 2025-06-16T21:38:13.025333Z  WARN cosmic-settings-daemon: cosmic_session: Failed to reset the application of the theme to gtk. Io(Os { code: 2, kind: NotFound, message: "No such file or directory" })
cosmic-session[1928]: Failed to watch theme org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.GeoClue2 was not provided by any .service files. Will try again in 0s
cosmic-session[1928]: 2025-06-16T21:38:13.029311Z  WARN cosmic-settings-daemon: cosmic_session: Failed to watch theme org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.GeoClue2 was not provided by any .service files. Will try again in 0s
.cosmic-panel-wrapped[2024]: com.system76.CosmicAppletStatusArea: Acquired bus name: org.kde.StatusNotifierWatcher
dbus-daemon[1902]: [session uid=1000 pid=1902] Activating via systemd: service name='org.gtk.vfs.AfcVolumeMonitor' unit='gvfs-afc-volume-monitor.service' requested by ':1.64' (uid=1000 pid=2040 comm="cosmic-files-applet")
cosmic-session[1928]: Failed to reset the application of the theme to gtk. Io(Os { code: 2, kind: NotFound, message: "No such file or directory" })
cosmic-session[1928]: 2025-06-16T21:38:13.431078Z  WARN cosmic-settings-daemon: cosmic_session: Failed to reset the application of the theme to gtk. Io(Os { code: 2, kind: NotFound, message: "No such file or directory" })
cosmic-session[1928]: Failed to watch theme org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.GeoClue2 was not provided by any .service files. Will try again in 0s
cosmic-session[1928]: 2025-06-16T21:38:13.431788Z  WARN cosmic-settings-daemon: cosmic_session: Failed to watch theme org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.GeoClue2 was not provided by any .service files. Will try again in 0s
cosmic-session[1928]: [2025-06-16T21:38:13Z WARN  cosmic_files] failed to locate desktop directory, falling back to "/home/tornax/Desktop"
cosmic-session[1928]: 2025-06-16T21:38:13.928053Z  WARN cosmic-files-applet: cosmic_session: [2025-06-16T21:38:13Z WARN  cosmic_files] failed to locate desktop directory, falling back to "/home/tornax/Desktop"
cosmic-session[1928]: 2025-06-16T21:38:13.928108Z  WARN cosmic-files-applet: cosmic_session: [2025-06-16T21:38:13Z WARN  cosmic_files::tab] failed to get item for "/home/tornax/Desktop": failed to read metadata for "/home/tornax/Desktop": No such file or directory (os error 2)
cosmic-session[1928]: [2025-06-16T21:38:13Z WARN  cosmic_files::tab] failed to get item for "/home/tornax/Desktop": failed to read metadata for "/home/tornax/Desktop": No such file or directory (os error 2)
cosmic-session[1928]: [2025-06-16T21:38:13Z WARN  cosmic_files::tab] failed to get item for "/home/tornax/Desktop/": failed to read metadata for "/home/tornax/Desktop/": No such file or directory (os error 2)
cosmic-session[1928]: [2025-06-16T21:38:13Z WARN  cosmic_files::tab] failed to get item for "/home/tornax/Desktop/": failed to read metadata for "/home/tornax/Desktop/": No such file or directory (os error 2)
cosmic-session[1928]: 2025-06-16T21:38:13.928610Z  WARN cosmic-files-applet: cosmic_session: [2025-06-16T21:38:13Z WARN  cosmic_files::tab] failed to get item for "/home/tornax/Desktop/": failed to read metadata for "/home/tornax/Desktop/": No such file or directory (os error 2)
cosmic-session[1928]: 2025-06-16T21:38:13.928623Z  WARN cosmic-files-applet: cosmic_session: [2025-06-16T21:38:13Z WARN  cosmic_files::tab] failed to get item for "/home/tornax/Desktop/": failed to read metadata for "/home/tornax/Desktop/": No such file or directory (os error 2)
cosmic-session[1928]: Failed to reset the application of the theme to gtk. Io(Os { code: 2, kind: NotFound, message: "No such file or directory" })
cosmic-session[1928]: 2025-06-16T21:38:14.233327Z  WARN cosmic-settings-daemon: cosmic_session: Failed to reset the application of the theme to gtk. Io(Os { code: 2, kind: NotFound, message: "No such file or directory" })
cosmic-session[1928]: Failed to watch theme org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.GeoClue2 was not provided by any .service files. Will try again in 1s
cosmic-session[1928]: 2025-06-16T21:38:14.234190Z  WARN cosmic-settings-daemon: cosmic_session: Failed to watch theme org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.GeoClue2 was not provided by any .service files. Will try again in 1s
cosmic-session[1928]: Failed to reset the application of the theme to gtk. Io(Os { code: 2, kind: NotFound, message: "No such file or directory" })
cosmic-session[1928]: 2025-06-16T21:38:15.835322Z  WARN cosmic-settings-daemon: cosmic_session: Failed to reset the application of the theme to gtk. Io(Os { code: 2, kind: NotFound, message: "No such file or directory" })
cosmic-session[1928]: Failed to watch theme org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.GeoClue2 was not provided by any .service files. Will try again in 3s
cosmic-session[1928]: 2025-06-16T21:38:15.835982Z  WARN cosmic-settings-daemon: cosmic_session: Failed to watch theme org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.GeoClue2 was not provided by any .service files. Will try again in 3s
cosmic-session[1928]: Failed to reset the application of the theme to gtk. Io(Os { code: 2, kind: NotFound, message: "No such file or directory" })
cosmic-session[1928]: 2025-06-16T21:38:19.037345Z  WARN cosmic-settings-daemon: cosmic_session: Failed to reset the application of the theme to gtk. Io(Os { code: 2, kind: NotFound, message: "No such file or directory" })
cosmic-session[1928]: Failed to watch theme org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.GeoClue2 was not provided by any .service files. Will try again in 6s
cosmic-session[1928]: 2025-06-16T21:38:19.038068Z  WARN cosmic-settings-daemon: cosmic_session: Failed to watch theme org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.GeoClue2 was not provided by any .service files. Will try again in 6s
cosmic-session[1928]: Failed to reset the application of the theme to gtk. Io(Os { code: 2, kind: NotFound, message: "No such file or directory" })
cosmic-session[1928]: 2025-06-16T21:38:25.439600Z  WARN cosmic-settings-daemon: cosmic_session: Failed to reset the application of the theme to gtk. Io(Os { code: 2, kind: NotFound, message: "No such file or directory" })
cosmic-session[1928]: Failed to watch theme org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.GeoClue2 was not provided by any .service files. Will try again in 12s
cosmic-session[1928]: 2025-06-16T21:38:25.441832Z  WARN cosmic-settings-daemon: cosmic_session: Failed to watch theme org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.GeoClue2 was not provided by any .service files. Will try again in 12s
cosmic-session[1928]: Failed to reset the application of the theme to gtk. Io(Os { code: 2, kind: NotFound, message: "No such file or directory" })
cosmic-session[1928]: 2025-06-16T21:38:38.243011Z  WARN cosmic-settings-daemon: cosmic_session: Failed to reset the application of the theme to gtk. Io(Os { code: 2, kind: NotFound, message: "No such file or directory" })
cosmic-session[1928]: Failed to watch theme org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.GeoClue2 was not provided by any .service files. Will try again in 25s
cosmic-session[1928]: 2025-06-16T21:38:38.246011Z  WARN cosmic-settings-daemon: cosmic_session: Failed to watch theme org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.GeoClue2 was not provided by any .service files. Will try again in 25s
```
