From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openblas: support CPUs with more than 64 cores
Date: Thu, 27 Jun 2024 14:33:13 +0000
Message-ID: <322906.rc1657254059@nixpkgs.nixlore.dev>
In-Reply-To: <322906.rc1657226775@nixpkgs.nixlore.dev>
References: <322906@nixpkgs.nixlore.dev> <322906.rc1657226775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322906#discussion_r1657254059
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -219,7 +219,7 @@ stdenv.mkDerivation (finalAttrs: {
>        CC = "${stdenv.cc.targetPrefix}${if stdenv.cc.isClang then "clang" else "cc"}";
>        PREFIX = placeholder "out";
>        OPENBLAS_INCLUDE_DIR = "${placeholder "dev"}/include";
> -      NUM_THREADS = 64;
> +      NUM_THREADS = 128;

Maybe not yet (let's not do anything before we find we need it), just a general observation that if I had to override this locally I'd have to `builtins.filter` the makeFlags...
