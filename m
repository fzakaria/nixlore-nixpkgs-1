From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.sway.enable` and `programs.niri.enable` conflict
Date: Wed, 23 Apr 2025 13:01:41 +0000
Message-ID: <372034.c2824226726@nixpkgs.nixlore.dev>
In-Reply-To: <372034@nixpkgs.nixlore.dev>
References: <372034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372034#issuecomment-2824226726
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, there is a reason: it does absolutely nothing helpful other than provide an inferior screen cast implementation: niri integrates with xdp-gnome, not xdp-wlr.

If I understand correctly (assuming Niri is a Wayland compositor and sets / is normally run with `XDG_CURRENT_DESKTOP=niri`, which [seems to be the case](https://github.com/YaLTeR/niri/blob/6ab055a4b968ccf115a1be3b65b0d5ec4d7c33f1/src/main.rs#L88-L89), note the comment there...), that would mean niri wants an `/etc/xdg/xdg-desktop-portal/niri-portals.conf` that points at the gnome portal for screencasting purposes (looks like niri provides [such a file](https://github.com/YaLTeR/niri/blob/6ab055a4b968ccf115a1be3b65b0d5ec4d7c33f1/resources/niri-portals.conf): the `default=gnome;gtk;` there means "prefer the gnome xdg-desktop-portal implementation").

But it should not be necessary for Niri to disable the wlr portal outright, which (if I understand correctly, sorry, just got here after having had my 24.11 flake build broken by this change...) is what this change seems to be trying to do. It should be possible to have a system with multiple Wayland compositors and multiple portal implementations installed, with the correct one selected via /etc/xdg/xdg-desktop-portal/*.conf files selected based on the one currently running. (I think https://flatpak.github.io/xdg-desktop-portal/docs/portals.conf.html is the upstream documentation for this).

In NixOS, for Sway, that's configured around [here](https://github.com/NixOS/nixpkgs/blob/da86276039195b091a73840b33aa043843e02b28/nixos/modules/programs/wayland/sway.nix#L185-L198): that results in an /etc/xdg/xdg-desktop-portal/sway-portals.conf that sets (among other things) `org.freedesktop.impl.portal.ScreenCast=wlr` that results in Sway using the `wlr` backend.

At first glance, the [niri module in NixOS](https://github.com/NixOS/nixpkgs/blob/adf7bd992e4ac2799e57281eed0c8a7bd01f19d8/nixos/modules/programs/wayland/niri.nix#L32-L40) does not do anything equivalent. If NixOS also does not install niri upstream's previously mentioned xdg-desktop-portal configuration, that might result in it using the wlr portal when it should not. But I don't think "prevent installation of the wlr portal" should be necessary here: NixOS should be able to provide the equivalent of upstream's niri-portals.conf, and that should be sufficient to get niri to use the gnome instead of wlr desktop-portal even if both are installed.

(I'll try to find time to investigate this further and see if I can send a PR with a better fix, but it'll likely take a few days at least...)
