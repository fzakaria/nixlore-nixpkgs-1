From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't find xdg-desktop-portal
Date: Mon, 13 Jan 2025 10:36:39 +0000
Message-ID: <359533.c2586745062@nixpkgs.nixlore.dev>
In-Reply-To: <359533@nixpkgs.nixlore.dev>
References: <359533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2586745062
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ArchLinux (and some other distros) packages `/usr/share/xdg-desktop-portal/sway-portals.conf`, with some settings. This isn't upstreamed and in NixOS this file is not configured by default. See https://gitlab.archlinux.org/archlinux/packaging/packages/sway/-/commit/c85a455eb653256b57b0b1661e398a48946e85b4 and https://github.com/swaywm/sway/issues/7773. NixOS has other ways to configure this (as configuration in NixOS is usually separate from packages).
These files are controlled by home-manager's `xdg.portal.config.sway`, which writes to `~/.config/xdg-desktop-portal/sway-portals.conf`. This file contains a mapping of interface and in which portal it should find that interface' implementation.

To find which packages provide which portals:

```
$ nix-locate --at-root --top-level /share/xdg-desktop-portal/portals/
...
/nix/store/756ywnm2ca1cb60dshs1gjkxlbfkpl8a-xdg-desktop-portal-wlr-0.7.1/share/xdg-desktop-portal/portals/wlr.portal
...
$ cat /nix/store/756ywnm2ca1cb60dshs1gjkxlbfkpl8a-xdg-desktop-portal-wlr-0.7.1/share/xdg-desktop-portal/portals/wlr.portal
[portal]
DBusName=org.freedesktop.impl.portal.desktop.wlr
Interfaces=org.freedesktop.impl.portal.Screenshot;org.freedesktop.impl.portal.ScreenCast;
UseIn=wlroots;sway;Wayfire;river;phosh;Hyprland;
```

Here, `Interfaces` shows which interfaces the portal implementation provides. Note that some portals have overlapping interfaces (gnome + wlr = conflicting screencast implementations).

In addition, `UseIn` shows in which desktops the portal should be used, however this option has been deprecated (but it might still work, I don't know :shrug:) and instead the `~/.config/xdg-desktop-portal/${desktop}-portals.conf` should be used. See https://github.com/flatpak/xdg-desktop-portal/issues/906

Because of these two confusing things I opted to list all of them in my config and comment out those that I do not want to use. Nix will yell at me for any duplicate interface keys in the attrset, so no implicit overlapping configs :+1:

---

As for how I know about the zoom configs, I found them online and recently found the Pipewire config under Advanced settings. I don't think there is official documentation for these. I just tried combinations of these options to see what behaviour they resulted in. `xwayland` seems to be only for the GUI and (it seemed) has nothing to do with the way screensharing is handled.
