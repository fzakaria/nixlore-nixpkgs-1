From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sun, 20 Oct 2024 18:36:52 +0000
Message-ID: <348193.rc1807919607@nixpkgs.nixlore.dev>
In-Reply-To: <348193.rc1807021012@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.rc1807021012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1807919607
X-GitHub-Login: r-vdp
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

I don't think it adds a lot of complexity, and it can indeed be useful for people to be able to modify the derivation.
Even if they'd have to stay with the gnome portal, someone might want to use a different version, or build it differently.
