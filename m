From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpng: fix build on FreeBSD
Date: Mon, 17 Jun 2024 05:52:08 +0000
Message-ID: <318172.rc1642215184@nixpkgs.nixlore.dev>
In-Reply-To: <318172.rc1642206197@nixpkgs.nixlore.dev>
References: <318172@nixpkgs.nixlore.dev> <318172.rc1642206197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318172#discussion_r1642215184
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpng/default.nix b/pkgs/development/libraries/libpng/default.nix
> @@ -22,6 +22,12 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
>    postPatch = whenPatched "gunzip < ${patch_src} | patch -Np1";
> 
> +  # feenableexcept is locked behind BSD_VISIBLE on FreeBSD, but enabling it
> +  # messes up basically everything else. Just punt on implicit declarations.
> +  env.CFLAGS = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
> +    -Wno-implicit-function-declaration
> +  '';
> +

Looks like that worked :) Let's see what ofborg has to say!
