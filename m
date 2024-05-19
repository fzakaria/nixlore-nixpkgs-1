From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shibboleth-sp: fix build on darwin
Date: Sun, 19 May 2024 07:20:00 +0000
Message-ID: <312686.rc1605965425@nixpkgs.nixlore.dev>
In-Reply-To: <312686.rc1605911288@nixpkgs.nixlore.dev>
References: <312686@nixpkgs.nixlore.dev> <312686.rc1605911288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312686#discussion_r1605965425
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/shibboleth-sp/default.nix b/pkgs/development/libraries/shibboleth-sp/default.nix
> @@ -20,7 +24,7 @@ stdenv.mkDerivation rec {
>      "--with-fastcgi"
>    ];
>  
> -  env.NIX_CFLAGS_COMPILE = lib.optionalString (!stdenv.isDarwin) "-std=c++14";
> +  env.NIX_CFLAGS_COMPILE = if stdenv.isDarwin then "-D_LIBCPP_ENABLE_CXX17_REMOVED_AUTO_PTR" else "-std=c++14";

@annaleeleaves , thank you, works like a charm.
