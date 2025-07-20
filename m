From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] punes: migrate to by-name
Date: Sun, 20 Jul 2025 17:11:10 +0000
Message-ID: <425429.rc2217890521@nixpkgs.nixlore.dev>
In-Reply-To: <425429.patch.b5fda38b50f6@nixpkgs.nixlore.dev>
References: <425429@nixpkgs.nixlore.dev> <425429.patch.b5fda38b50f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425429#discussion_r2217890521
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/punes/package.nix b/pkgs/by-name/pu/punes/package.nix
> @@ -12,10 +12,9 @@
> [...]
> -  qttools,
> -  wrapQtAppsHook,
> +  libsForQt5,
> +  qt6Packages,
> +  withQt6 ? false,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {

```suggestion
let
  qtPackages = if withQt6 then qt6Packages else libsForQt5;
in
stdenv.mkDerivation (finalAttrs: {
```
