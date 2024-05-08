From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: add protontricks submodule
Date: Wed, 08 May 2024 13:08:39 +0000
Message-ID: <309585.rc1594003230@nixpkgs.nixlore.dev>
In-Reply-To: <309585.rc1592704565@nixpkgs.nixlore.dev>
References: <309585@nixpkgs.nixlore.dev> <309585.rc1592704565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309585#discussion_r1594003230
X-GitHub-Login: Atemu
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

It's not that it's bad it's just odd/unnecessary.

The purpose of `apply` is to apply some transformation to value that it is the ground truth for external modules too. The need for this is quite rare though. If you only use the transformed value inside the module itself, just do so in the implementation part.
