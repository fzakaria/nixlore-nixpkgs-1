From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: don't use vendored libs in tests
Date: Wed, 13 Nov 2024 16:03:52 +0000
Message-ID: <355345.rc1840699670@nixpkgs.nixlore.dev>
In-Reply-To: <355345.rc1840634246@nixpkgs.nixlore.dev>
References: <355345@nixpkgs.nixlore.dev> <355345.rc1840634246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355345#discussion_r1840699670
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openjpeg/package.nix b/pkgs/by-name/op/openjpeg/package.nix
> @@ -52,12 +63,17 @@ stdenv.mkDerivation rec {
>      ++ lib.optionals jpipServerSupport [ curl fcgi ]
>      ++ lib.optional (jpipLibSupport) jdk;
>  
> -  doCheck = (!stdenv.hostPlatform.isAarch64 && !stdenv.hostPlatform.isPower64); # tests fail on aarch64-linux and powerpc64
> +  # tests fail on aarch64-linux and powerpc64

thanks. I made a couple of tweaks to the `cmakeFlags` and removed `"-DCMAKE_INSTALL_NAME_DIR=\${CMAKE_INSTALL_PREFIX}/lib"` running the `passthru.tests` -- everything in `-dev` looks fine.
