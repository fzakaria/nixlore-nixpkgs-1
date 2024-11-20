From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Need to export NIX_XDG_DESKTOP_PORTAL_DIR to user systemd environment under sway too
Date: Wed, 20 Nov 2024 04:44:58 +0000
Message-ID: <357464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357464
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Can't share screen under sway as xdg-desktop-portal in 24.05 as it is not hooking up to the wlr backend correctly. Running `chromium --enable-logging --v=2` and then trying to stare the screen in google meet, for example logs
```
[126457:126457:1119/232626.542132:ERROR:screen_capture_portal_interface.cc(48)] Failed to request session: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.ScreenCast” on object at path /org/freedesktop/portal/desktop
```

Overriding the systemd user `xdg-desktop-portal.service` to start it with the `-v` option (make a copy under _~/.config/systemd/user_, add the verbose flag, and restart it) reveals that it is not loading the portals from the _/run/current-system/sw/share/xdg-desktop-portal/portals_ directory
```
Nov 19 23:16:03 tux xdg-desktop-portal[126508]: XDP: Looking for portals configuration in '/home/tyson/.config/xdg-desktop-portal/sway-portals.conf'
Nov 19 23:16:03 tux xdg-desktop-portal[126508]: XDP: Looking for portals configuration in '/home/tyson/.config/xdg-desktop-portal/portals.conf'
Nov 19 23:16:03 tux xdg-desktop-portal[126508]: XDP: Looking for portals configuration in '/etc/xdg/xdg-desktop-portal/sway-portals.conf'
Nov 19 23:16:03 tux xdg-desktop-portal[126508]: XDP: Preferred portals for interface 'default': gtk
Nov 19 23:16:03 tux xdg-desktop-portal[126508]: XDP: Preferred portals for interface 'org.freedesktop.impl.portal.Inhibit': none
Nov 19 23:16:03 tux xdg-desktop-portal[126508]: XDP: Preferred portals for interface 'org.freedesktop.impl.portal.ScreenCast': wlr
Nov 19 23:16:03 tux xdg-desktop-portal[126508]: XDP: Preferred portals for interface 'org.freedesktop.impl.portal.Screenshot': wlr
Nov 19 23:16:03 tux xdg-desktop-portal[126508]: XDP: Using portal configuration file '/etc/xdg/xdg-desktop-portal/sway-portals.conf' for desktop 'sway'
Nov 19 23:16:03 tux xdg-desktop-portal[126508]: XDP: load portals from /nix/store/yhf8h0pqdabwpl4gjg66bnj7j7bprylq-xdg-desktop-portal-1.18.4/share/xdg-desktop-portal/portals
Nov 19 23:16:03 tux xdg-desktop-portal[126508]: XDP: providing portal org.freedesktop.portal.MemoryMonitor
Nov 19 23:16:03 tux xdg-desktop-portal[126508]: XDP: providing portal org.freedesktop.portal.PowerProfileMonitor
Nov 19 23:16:03 tux xdg-desktop-portal[126508]: XDP: providing portal org.freedesktop.portal.NetworkMonitor
Nov 19 23:16:03 tux xdg-desktop-portal[126508]: XDP: providing portal org.freedesktop.portal.ProxyResolver
Nov 19 23:16:03 tux xdg-desktop-portal[126508]: XDP: providing portal org.freedesktop.portal.Trash
Nov 19 23:16:03 tux xdg-desktop-portal[126508]: XDP: providing portal org.freedesktop.portal.GameMode
Nov 19 23:16:03 tux xdg-desktop-portal[126508]: XDP: providing portal org.freedesktop.portal.Realtime
Nov 19 23:16:03 tux xdg-desktop-portal[126508]: XDP: Found 'none' in configuration for org.freedesktop.impl.portal.Inhibit
Nov 19 23:16:03 tux .xdg-desktop-po[126508]: No skeleton to export
Nov 19 23:16:03 tux systemd[2247]: Started Portal service.
Nov 19 23:16:03 tux xdg-desktop-portal[126508]: XDP: org.freedesktop.portal.Desktop acquired
```
because `NIX_XDG_DESKTOP_PORTAL_DIR` is not being exported to the systemd in /etc/sway/config.d/nixos.conf
```
# Import the most important environment variables into the D-Bus and systemd
# user environments (e.g. required for screen sharing and Pinentry prompts):
exec dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP
```
@laalsaas @primeos as people who show up on the relevant module line.

I'll do a pull request shortly too. Would be great if this could make it into 24.11 and maybe be backported to 24.05 too.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357464
