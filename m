From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgsCross.mingwW64.libimobiledevice: fix build
Date: Sat, 13 Jul 2024 20:15:56 +0000
Message-ID: <326880.rc1676938053@nixpkgs.nixlore.dev>
In-Reply-To: <326880.rc1676905362@nixpkgs.nixlore.dev>
References: <326880@nixpkgs.nixlore.dev> <326880.rc1676905362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326880#discussion_r1676938053
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgcrypt/default.nix b/pkgs/development/libraries/libgcrypt/default.nix
> @@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
>    # aarch64
>    configurePlatforms = [ "host" "build" ];
>  
> -  postConfigure = ''
> +  postConfigure = lib.optionalString (!stdenv.hostPlatform.isMinGW) ''

It does not have an equivalent, from what I remember regarding an old OpenSSL bug on compiling under MINGW (no `--noexecstack` flag).
