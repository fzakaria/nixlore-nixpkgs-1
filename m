From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: fix cross compilation
Date: Sun, 25 Feb 2024 01:29:21 +0000
Message-ID: <290761.rc1501725021@nixpkgs.nixlore.dev>
In-Reply-To: <290761.rc1501703137@nixpkgs.nixlore.dev>
References: <290761@nixpkgs.nixlore.dev> <290761.rc1501703137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290761#discussion_r1501725021
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/icu/make-icu.nix b/pkgs/development/libraries/icu/make-icu.nix
> @@ -1,11 +1,11 @@
> -{ stdenv, lib, fetchurl, fixDarwinDylibNames, testers }:
> +{ version, hash, patches ? [], patchFlags ? [] }:
>  
> -{ version, hash, patches ? [], patchFlags ? []
> -# Cross-compiled icu4c requires a build-root of a native compile
> -, buildRootOnly ? false, nativeBuildRoot
> -}:
> +{ stdenv, lib, buildPackages, fetchurl, fixDarwinDylibNames, testers }:

applied
