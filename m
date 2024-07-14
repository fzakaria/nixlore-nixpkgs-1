From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgsCross.mingwW64.libimobiledevice: fix build
Date: Sun, 14 Jul 2024 15:09:21 +0000
Message-ID: <326880.rc1677153479@nixpkgs.nixlore.dev>
In-Reply-To: <326880.rc1676905362@nixpkgs.nixlore.dev>
References: <326880@nixpkgs.nixlore.dev> <326880.rc1676905362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326880#discussion_r1677153479
X-GitHub-Login: eclairevoyant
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

> Tried the NIX_LDFLAGS as well?

Didn't, I'll try that.

> there's some cases where host platform will not equal to your target

Hm I'll have to think about that one carefully
