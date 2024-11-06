From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add an option to control the inclusion of xdg-desktop-portal-gtk
Date: Wed, 06 Nov 2024 21:03:28 +0000
Message-ID: <354021.c2460775142@nixpkgs.nixlore.dev>
In-Reply-To: <354021@nixpkgs.nixlore.dev>
References: <354021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354021#issuecomment-2460775142
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, this portal pulls in a huge amount of dependencies and I want to be able to disable it. But since we import the generic wayland module internally in the module, I cannot easily change the options passed to it.

I mean, you could do `xdg.portal.extraPortals = lib.mkForce [];`, and just specify exactly which portals you want installed in there? That also requires you to restate all your other portals, which ought to be like, `xdp-gnome` and `gnome-keyring`? If your concern is about dependency count, then this seems to be a good solution, actually.

> Maybe other compositors could also use such an option, but I'm not using those so I don't know about them.

I mean, is it causing some problem to *have* `xdp-gtk`? It's necessary for some portals to be implemented, such as the inhibit portal (which isn't implemented in `xdp-gnome` at all), or the Access portal (which [doesn't work in niri with `xdp-gnome`](https://github.com/YaLTeR/niri/commit/b9d14a9eda2a971d8a518a9fe5b31d94126fba21)). Removing it will cause issues.

Removing necessary portals seems like a more general "wayland compositor" option than anything niri-specific. If you want to add it as a wider wayland option, i would not actually object to that. But it can already be accomplished with `lib.mkForce`, so i also don't see a reason to do so. I'm indifferent on having this as a wider wayland option, but i don't think it belongs in the niri module.
