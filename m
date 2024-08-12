From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] casadi: build on darwin
Date: Mon, 12 Aug 2024 08:31:19 +0000
Message-ID: <333314.rc1713357132@nixpkgs.nixlore.dev>
In-Reply-To: <333314.rc1712748866@nixpkgs.nixlore.dev>
References: <333314@nixpkgs.nixlore.dev> <333314.rc1712748866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333314#discussion_r1713357132
X-GitHub-Login: nim65s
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

Hum, I packaged this looking at the CMakeLists.txt of 0.1.3, but in 0-unstable-2024-07-30 it was greatly improved. BUILD_SHARED_LIBS is already there :),
