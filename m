From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Fri, 18 Oct 2024 21:12:48 +0000
Message-ID: <348193.rc1807021012@nixpkgs.nixlore.dev>
In-Reply-To: <348193.patch.942b12cabae1@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.patch.942b12cabae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1807021012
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

again, is there really a point to having this be an option? there's no reason ever to switch it out for a non-`gnome` desktop portal, as that just breaks screencast support.
