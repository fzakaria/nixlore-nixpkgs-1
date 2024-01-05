From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: split outputs to reduce closure sizes w/ cmake fixup
Date: Fri, 05 Jan 2024 07:28:42 +0000
Message-ID: <278643.rc1442569227@nixpkgs.nixlore.dev>
In-Reply-To: <278643.patch.960a1f663ea7@nixpkgs.nixlore.dev>
References: <278643@nixpkgs.nixlore.dev> <278643.patch.960a1f663ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278643#discussion_r1442569227
X-GitHub-Login: jonringer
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

would be nice if they use `GnuInstallDirs` and not use bespoke re-implementations.... but facebook does what facebook does....
Would also simplify the `.pc` (e.g. https://github.com/protocolbuffers/protobuf/blob/main/cmake/protobuf.pc.cmake)

Also, they pretty much don't look at public feedback: https://github.com/facebook/folly/pull/1715
