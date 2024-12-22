From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/release.nix: enable pkgsLLVM
Date: Sun, 22 Dec 2024 16:19:27 +0000
Message-ID: <330567.rc1894984590@nixpkgs.nixlore.dev>
In-Reply-To: <330567.patch.f30794e0d528@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev> <330567.patch.f30794e0d528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567#discussion_r1894984590
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -252,7 +256,7 @@ let
>  
>      # All packages built for i686 Linux.
>      # Used by wine, firefox with debugging version of Flash, ...
> -    pkgsi686Linux = if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86 then nixpkgsFun {
> +    pkgsi686Linux = if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86 then nixpkgsFunSub {

I assume some of the pkgsi686Linux packages are cached by hydra, because they are referenced in `pkgs/`, e.g. `all-packages.nix`.

This would suddenly remove those from hydra, right?

I guess the same applies to pkgsStatic and pkgsMusl and maybe others as well.
