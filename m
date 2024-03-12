From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Tue, 12 Mar 2024 01:31:05 +0000
Message-ID: <295155.rc1520686155@nixpkgs.nixlore.dev>
In-Reply-To: <295155.rc1520627416@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev> <295155.rc1520627416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#discussion_r1520686155
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
> @@ -146,9 +146,8 @@ stdenv.mkDerivation (finalAttrs: {
>        --prefix PATH : ${lib.makeBinPath [binutils-unwrapped harec qbe]}
>    '';
>  
> -  setupHook = ./setup-hook.sh;
> -
>    passthru = {
> +    hook = callPackage ./hook.nix { hare = finalAttrs.finalPackage; };

@onemoresuza i think i fixed this to support cross compilation (i.e. `pkgsCross.aarch64-multiplatform.<pname>`), also in the process made it so that `hare` _is_ the setupHook (much like how `meson`, `cmake` work). tested it with `bonsai`, and also built but didn't run `haredo`.

https://github.com/onemoresuza/nixpkgs/compare/hare-hook...uninsane:nixpkgs:hare-hook-cross
