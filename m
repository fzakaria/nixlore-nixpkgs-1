From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: split outputs to reduce closure sizes w/ cmake fixup
Date: Sat, 06 Jan 2024 01:31:11 +0000
Message-ID: <278643.rc1443555582@nixpkgs.nixlore.dev>
In-Reply-To: <278643.rc1442569227@nixpkgs.nixlore.dev>
References: <278643@nixpkgs.nixlore.dev> <278643.rc1442569227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278643#discussion_r1443555582
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/folly/default.nix b/pkgs/development/libraries/folly/default.nix
> @@ -64,12 +63,21 @@ stdenv.mkDerivation rec {
>      # temporary hack until folly builds work on aarch64,
>      # see https://github.com/facebook/folly/issues/1880
>      "-DCMAKE_LIBRARY_ARCHITECTURE=${if stdenv.isx86_64 then "x86_64" else "dummy"}"
> +
> +    # ensure correct dirs in $dev/lib/pkgconfig/libfolly.pc
> +    # see https://github.com/NixOS/nixpkgs/issues/144170
> +    "-DCMAKE_INSTALL_INCLUDEDIR=include"
> +    "-DCMAKE_INSTALL_LIBDIR=lib"

> facebook does what facebook does....

Yeah! They also use a [homemade build system with thousands of LoCs](https://github.com/facebook/folly/tree/main/build/fbcode_builder) to wrap cmake, which is impossible to comprehend for amateurs like me... Oh, and they actually [discourage packaging](https://github.com/facebook/folly/issues/938). So there is nothing much we could do... I will try to raise an issue upstream and see if anything happens.
