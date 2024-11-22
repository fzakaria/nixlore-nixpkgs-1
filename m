From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fixes for pkgsCross.ucrt64
Date: Fri, 22 Nov 2024 09:44:03 +0000
Message-ID: <357744.rc1853635651@nixpkgs.nixlore.dev>
In-Reply-To: <357744.rc1851225790@nixpkgs.nixlore.dev>
References: <357744@nixpkgs.nixlore.dev> <357744.rc1851225790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357744#discussion_r1853635651
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -109,6 +109,7 @@
>          # they seem to lead to `too many sections` errors when building base for
>          # profiling.
>          ++ lib.optionals (!stdenv.targetPlatform.isWindows) [ "split_sections" ]
> +        ++ lib.optionals stdenv.targetPlatform.isWindows [ "no_split_sections" ]

Hm we can probably convert this into an `if … else …` thing no w to be more explicit. We don't use the default behavior at any point now.
