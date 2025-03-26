From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weylus: unstable-2022-06-07 -> 0.11.4-unstable-2025-02-24; modernize derivation; move to by-name
Date: Wed, 26 Mar 2025 09:16:44 +0000
Message-ID: <391603.rc2013690972@nixpkgs.nixlore.dev>
In-Reply-To: <391603.rc2013552346@nixpkgs.nixlore.dev>
References: <391603@nixpkgs.nixlore.dev> <391603.rc2013552346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391603#discussion_r2013690972
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/weylus.nix b/nixos/modules/programs/weylus.nix
> @@ -28,21 +26,25 @@ in
> [...]
> +      type = package;
> +      default = pkgs.callPackage ../../../pkgs/by-name/we/weylus/package.nix { };
> +      defaultText = lib.literalExpression "pkgs.callPackage ../../../pkgs/by-name/we/weylus/package.nix {}";
> +      description = ''
> +        The weylus package to use.
> +      '';
> +    };
>    };

It gave some errors otherwise because of the change to by-name/package.nix
Tho I'm not sure if that's the best way to do it
