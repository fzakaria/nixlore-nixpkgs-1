From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: add protontricks submodule
Date: Wed, 08 May 2024 13:16:10 +0000
Message-ID: <309585.rc1594016666@nixpkgs.nixlore.dev>
In-Reply-To: <309585.rc1592704565@nixpkgs.nixlore.dev>
References: <309585@nixpkgs.nixlore.dev> <309585.rc1592704565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309585#discussion_r1594016666
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -141,6 +143,28 @@ in {
> [...]
> +          package = mkOption {
> +            type = types.package;
> +            default = pkgs.protontricks;
> +            defaultText = literalExpression "pkgs.protontricks";
> +            apply = protontricks: protontricks.overrideAttrs (prev: {
> +              makeWrapperArgs = prev.makeWrapperArgs ++ (lib.optional (cfg.extraCompatPackages != [ ])
> +                "--set STEAM_EXTRA_COMPAT_TOOLS_PATHS ${extraCompatPath}");
> +            });

Then again, why is it used for the steam package?
