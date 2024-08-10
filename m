From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] casadi: build on darwin
Date: Sat, 10 Aug 2024 21:44:14 +0000
Message-ID: <333314.rc1712748866@nixpkgs.nixlore.dev>
In-Reply-To: <333314.patch.0f74c478965d@nixpkgs.nixlore.dev>
References: <333314@nixpkgs.nixlore.dev> <333314.patch.0f74c478965d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333314#discussion_r1712748866
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hpipm/package.nix b/pkgs/by-name/hp/hpipm/package.nix
> @@ -29,6 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ] ++ lib.optionals (!stdenv.isx86_64) [ "-DTARGET=GENERIC" ];
>  
> +  postPatch = ''
> +    # build shared lib
> +    substituteInPlace CMakeLists.txt --replace-fail \
> +      "add_library(hpipm " \
> +      "add_library(hpipm SHARED "
> +  '';

Hmm it would be nice if upstream would have supported that naturally. Perhaps something a bit more elegant could be done with [`BUILD_SHARED_LIBS`](https://cmake.org/cmake/help/latest/variable/BUILD_SHARED_LIBS.html)?
