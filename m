From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gltron: fix cross build
Date: Fri, 27 Dec 2024 00:51:56 +0000
Message-ID: <367717.rc1898164926@nixpkgs.nixlore.dev>
In-Reply-To: <367717.patch.8048791309cf@nixpkgs.nixlore.dev>
References: <367717@nixpkgs.nixlore.dev> <367717.patch.8048791309cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367717#discussion_r1898164926
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/gltron/package.nix b/pkgs/by-name/gl/gltron/package.nix
> @@ -39,6 +39,12 @@ stdenv.mkDerivation rec {
>    # The build fails, unless we disable the default -Wall -Werror
>    configureFlags = [ "--disable-warn" ];
>  
> +  makeFlags = [ "AR=${stdenv.cc.targetPrefix}ar" ];
> +
> +  nativeBuildInputs = [
> +    SDL # sdl-config

despite running on the build machine, if it's `sdl-config` you want, you'll want the one from cross-compiled `SDL.dev` output. otherwise, `sdl-config --libs` will be giving info about how to link against the build SDL instead of the host SDL.

try e.g.:
```sh
$ nix-build -A pkgsCross.aarch64-multiplatform.SDL.dev
$ ./result/bin/sdl-config --libs
-L/nix/store/a4xxnx2f179fxgwhh0l08pz7q2106ikp-SDL-aarch64-unknown-linux-gnu-1.2.15/lib ...
```
v.s. the same for `nix-build -A SDL.dev` (which gives a -L flag, and others, which point to the build SDL).

if it works here too i'd say go with the same `SDL_CONFIG` env fix you did over in https://github.com/NixOS/nixpkgs/pull/367712
