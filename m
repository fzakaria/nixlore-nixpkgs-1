From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgsCross.mingwW64.libimobiledevice: fix build
Date: Sat, 13 Jul 2024 20:27:52 +0000
Message-ID: <326880.rc1676940473@nixpkgs.nixlore.dev>
In-Reply-To: <326880.rc1676905362@nixpkgs.nixlore.dev>
References: <326880@nixpkgs.nixlore.dev> <326880.rc1676905362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326880#discussion_r1676940473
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

Link to aforementioned issue: https://github.com/openssl/openssl/issues/9922

It might be possible to use `-z noexecstack` at the linking stage instead. At least thats the only other entrypoint I can think of worth testing. If neither works its likely still very much unsupported
