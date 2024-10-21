From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Mon, 21 Oct 2024 06:10:28 +0000
Message-ID: <348193.rc1808155836@nixpkgs.nixlore.dev>
In-Reply-To: <348193.rc1807021012@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.rc1807021012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1808155836
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -0,0 +1,90 @@
> [...]
> +    };
> +
> +    # Recommended by upstream
> +    # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
> +    portalPackage = lib.mkPackageOption pkgs "xdg-desktop-portal-gnome" {
> +      # https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1798515394
> +      extraDescription = "Note: `xdg-desktop-portal-gnome` is required for screencast support";
> +    };

> It'd be nice for Niri users who want to modify the GNOME portal package easily without an overlay and not potentially cause mass rebuilds

`xdp-gnome` doesn't cause mass-rebuilds to my knowledge, it's nowhere near the root of nixpkgs.

> I don't know how many people are enabling both Niri and GNOME at once "in practice"

I think it's more than you'd expect, especially given that niri is still missing some features like proper rootless Xwayland and floating support, which "just work" on GNOME and some users prefer it as a fallback; although not very commonly with "specifically GNOME* I've seen dozens of configs in the wild with nori and at least one other desktop environment or compositor enabled. This isn't particularly uncommon.

> If you're just trying out someone's work, it makes sense that you wouldn't test on GNOME.

That's fair, I guess.

> You also might not be working on the package at all, and just upgrading it to get a new feature early

But `xdp-gnome` isn't built around niri. New features won't be supported by niri. This isn't applicable to niri use.

> or pinning it to a specific version to avoid bugs

yeah I guess.

> If you *really* want this removed though, I'll just do it at this point to get this merged

Honestly, yes I want it removed, but I also don't know how much my opinion ought to matter in that.

At the very least, I don't think this option makes any sense in the niri module when the GNOME module doesn't also have it (and neither does any other compositor except for Hyprland, which has its own portal so in general it makes a lot more sense to be able to change it out for e.g. another branch with some feature)

If this option were standard in other compositors, and especially present in GNOME, I'd agree that it checks out. But it isn't, so i think it should be removed from this.
