From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/eval-config: Add warning when masking pkgs
Date: Sun, 08 Dec 2024 11:16:32 +0000
Message-ID: <349453.rc1874752818@nixpkgs.nixlore.dev>
In-Reply-To: <349453.rc1874749887@nixpkgs.nixlore.dev>
References: <349453@nixpkgs.nixlore.dev> <349453.rc1874749887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349453#discussion_r1874752818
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

```suggestion
        nixosSystem = args: final.warnIf (args?specialArgs && args.specialArgs?pkgs && !(args?allowPkgMasking && args.allowPkgMasking)) "You have set specialArgs.pkgs, which means that options like nixpkgs.config and nixpkgs.overlays will be ignored. If you wish to reuse an already created pkgs, which you know is configured correctly for this NixOS configuration, please import the `nixosModules.pkgsReadOnly` module from the nixpkgs flake or `(modulesPath + "/misc/nixpkgs/read-only.nix"), and set `{ nixpkgs.pkgs = <your pkgs>; }`. This properly disables the ignored options to prevent future surprises."
```
Reusing a `pkgs` across configurations is a valid strategy for making sure the same package set is used between multiple configuration and/or other things in a project. It can also improve evaluation performance when those things are evaluated in one go.
