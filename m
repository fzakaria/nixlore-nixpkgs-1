From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjpeg_turbo: Add mingw support
Date: Fri, 02 Feb 2024 08:15:27 +0000
Message-ID: <285604.rc1475709838@nixpkgs.nixlore.dev>
In-Reply-To: <285604.patch.7f34f90a6678@nixpkgs.nixlore.dev>
References: <285604@nixpkgs.nixlore.dev> <285604.patch.7f34f90a6678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285604#discussion_r1475709838
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjpeg-turbo/default.nix b/pkgs/development/libraries/libjpeg-turbo/default.nix
> @@ -42,9 +42,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  patches = [ ./0001-Compile-transupp.c-as-part-of-the-library.patch ]
> -    ++ lib.optional stdenv.hostPlatform.isMinGW
> -    ./mingw-boolean.patch;
> +  patches =
> +    lib.optionals (!stdenv.hostPlatform.isMinGW) [
> +      ./0001-Compile-transupp.c-as-part-of-the-library.patch
> +    ] ++ lib.optionals stdenv.hostPlatform.isMinGW [
> +      ./mingw-boolean.patch

missing patch?
