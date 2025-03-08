From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs-flake: pass full flake to registry if possible
Date: Sat, 08 Mar 2025 12:52:20 +0000
Message-ID: <388090.rc1986072140@nixpkgs.nixlore.dev>
In-Reply-To: <388090.rc1986050790@nixpkgs.nixlore.dev>
References: <388090@nixpkgs.nixlore.dev> <388090.rc1986050790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388090#discussion_r1986072140
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs-flake.nix b/nixos/modules/misc/nixpkgs-flake.nix
> @@ -92,10 +103,15 @@ in
> [...]
> +        nix.registry.nixpkgs = lib.mkDefault (
> +          if (lib.hasAttr "narHash" cfg.source) then
> +            { flake = cfg.source; }
> +          else
> +            {
> +              type = "path";
> +              path = cfg.source;
> +            }

As said above, [that's what the `flake` option does](https://github.com/NixOS/nixpkgs/blob/22d1592a3d52119452cb1f1b632907d4d317fc91/nixos/modules/config/nix-flakes.nix#L83-L91)
