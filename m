From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/eval-config: Add warning when masking pkgs
Date: Sun, 08 Dec 2024 11:04:20 +0000
Message-ID: <349453.rc1874749887@nixpkgs.nixlore.dev>
In-Reply-To: <349453.r2486889843@nixpkgs.nixlore.dev>
References: <349453@nixpkgs.nixlore.dev> <349453.r2486889843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349453#discussion_r1874749887
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -54,7 +54,7 @@
>            - `system`: Legacy alias for `nixpkgs.hostPlatform`, but this is already set in the generated `hardware-configuration.nix`, included by `configuration.nix`.
>            - `pkgs`: Legacy alias for `nixpkgs.pkgs`; use `nixpkgs.pkgs` and `nixosModules.readOnlyPkgs` instead.
>          */
> -        nixosSystem = args:
> +        nixosSystem = args: final.warnIf (args?specialArgs && args.specialArgs?pkgs && !(args?allowPkgMasking && args.allowPkgMasking)) "nixosSystem: Masking pkgs in specialArgs is not recommended, as it can lead to unexpected behavior. Use overlays instead. If this is really the behavior you want, set allowPkgMasking = true in nixosSystem."

This applies to all entrypoints, so it'd be better to do this in `misc/nixpkgs.nix`.
