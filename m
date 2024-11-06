From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add an option to control the inclusion of xdg-desktop-portal-gtk
Date: Wed, 06 Nov 2024 21:45:47 +0000
Message-ID: <354021.c2460846681@nixpkgs.nixlore.dev>
In-Reply-To: <354021@nixpkgs.nixlore.dev>
References: <354021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354021#issuecomment-2460846681
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean, you could do xdg.portal.extraPortals = lib.mkForce [];

I agree this is probably what should be done (or maybe even better, an `xdg.portal.gtk.enable` option), especially with what options were removed in the initial PR for this module

> Yeah, this portal pulls in a huge amount of dependencies

Compared to `xdg-desktop-portal-gnome`? Taking a quick look at both portals in `nix-tree`, it seems the GTK portal only pulls in `gtk3` and `gnome-settings-daemon` over the GNOME portal's `gtk4`, `libadwaita`, etc. This should only result in ~200mb added to the closure by the GTK implementation (when including `niri` and both portals)

I would also caution against officially supporting this as an option in general, since upstream [specifically falls back to it](https://github.com/YaLTeR/niri/blob/8867a4f84c4bd07235abd37828b0d724321facbe/resources/niri-portals.conf#L2) in all cases, and even prefers it [for the access portal](https://github.com/YaLTeR/niri/blob/8867a4f84c4bd07235abd37828b0d724321facbe/resources/niri-portals.conf#L2) due to issues with the GNOME implementation
