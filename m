From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fixes for pkgsCross.ucrt64
Date: Fri, 22 Nov 2024 14:57:22 +0000
Message-ID: <357744.rc1854042981@nixpkgs.nixlore.dev>
In-Reply-To: <357744.rc1851225790@nixpkgs.nixlore.dev>
References: <357744@nixpkgs.nixlore.dev> <357744.rc1851225790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357744#discussion_r1854042981
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -109,6 +109,7 @@
>          # they seem to lead to `too many sections` errors when building base for
>          # profiling.
>          ++ lib.optionals (!stdenv.targetPlatform.isWindows) [ "split_sections" ]
> +        ++ lib.optionals stdenv.targetPlatform.isWindows [ "no_split_sections" ]

Good point
