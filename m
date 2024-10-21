From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Mon, 21 Oct 2024 03:09:33 +0000
Message-ID: <348193.rc1808046173@nixpkgs.nixlore.dev>
In-Reply-To: <348193.rc1807021012@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.rc1807021012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1808046173
X-GitHub-Login: getchoo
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

> and i'd imagine if you're testing some custom version of xdp-gnome, it is probably common to want to test it with not just niri but also GNOME.
>
> in particular, enabling niri from this PR and changing the xdp-gnome version using this option alongside enabling GNOME causes the following build failure:

I'm sure there are countless other incompatibilities when enabling specific options together in nixpkgs. I don't think this should be a blocker over that, really

> as such, i struggle to see this option ever being useful for anyone?

It'd be nice for Niri users who want to modify the GNOME portal package easily without an overlay and not potentially cause mass rebuilds -- again, like `programs.niri.package`

> the ability to swap it out for a different portal implementation is bad

I mean that's just a side effect of has customizability. Are overlays also a bad solution because you could do `xdg-desktop-portal-gnome = final.xdg-desktop-portal-wlr`?

> it's rather just kinda confusing and makes it trivial to outright lose capabilities

That's why there's a note explaining what the GNOME implementation is required for

> currently basically just screencast

Which is an optional feature

> but in practice that is going to conflict with the GNOME module and cause your system build to fail

I don't know how many people are enabling both Niri and GNOME at once "in practice"

> so the only time i see this option making sense if if you're working on xdp-gnome or trying out someone else's work

If you're just trying out someone's work, it makes sense that you wouldn't test on GNOME. You also might not be working on the package at all, and just upgrading it to get a new feature early or pinning it to a specific version to avoid bugs

If you *really* want this removed though, I'll just do it at this point to get this merged
