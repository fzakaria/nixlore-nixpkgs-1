From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperlib: init at 3.1.6
Date: Sat, 06 Jul 2024 16:13:50 +0000
Message-ID: <323958.rc1667388379@nixpkgs.nixlore.dev>
In-Reply-To: <323958.patch.d4c29687cbd2@nixpkgs.nixlore.dev>
References: <323958@nixpkgs.nixlore.dev> <323958.patch.d4c29687cbd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323958#discussion_r1667388379
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperlib/package.nix b/pkgs/by-name/pa/paperlib/package.nix
> @@ -0,0 +1,57 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, pkgs
> +, appimageTools
> +}:

AFAICT, this file is still not formatted according to the style specified by [*Nix RFC 166*](https://github.com/NixOS/rfcs/blob/master/rfcs/0166-nix-formatting.md#reformat-nixpkgs), which is a style that all `.nix` files in Nixpkgs must adhere to.

The following is quoted from *Nix RFC 166* section [*Reformat Nixpkgs*](https://github.com/NixOS/rfcs/blob/master/rfcs/0166-nix-formatting.md#reformat-nixpkgs):
> For formatting Nixpkgs itself, a pinned release version of the official Nix formatter must be used. CI must generally enforce all Nix files in Nixpkgs to be formatted with this version at all times. Automatically generated files may be handled differently, see [this sub-section](https://github.com/NixOS/rfcs/blob/master/rfcs/0166-nix-formatting.md#automatically-generated-files).

To ensure that the Nix expression in this file follows the *Nix RFC 116*, please format it with `pkgs.nixfmt-rfc-style`:

```bash
nix run .#nixfmt-rfc-style -- pkgs/by-name/pa/paperlib/package.nix
```

Or if you do not use flakes,

```bash
NIX_PATH="nixpkgs=$PWD" nix-shell -p nixfmt-rfc-style --run "nixfmt pkgs/by-name/pa/paperlib/package.nix"
```
