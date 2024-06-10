From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: build with RTS -A64M options
Date: Mon, 10 Jun 2024 06:44:46 +0000
Message-ID: <317251.rc1632661203@nixpkgs.nixlore.dev>
In-Reply-To: <317251.rc1632358443@nixpkgs.nixlore.dev>
References: <317251@nixpkgs.nixlore.dev> <317251.rc1632358443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317251#discussion_r1632661203
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -256,8 +256,9 @@ let
>      "--package-db=$packageConfDir"
>      (optionalString (enableSharedExecutables && stdenv.isLinux) "--ghc-option=-optl=-Wl,-rpath=$out/${ghcLibdir}/${pname}-${version}")
>      (optionalString (enableSharedExecutables && stdenv.isDarwin) "--ghc-option=-optl=-Wl,-headerpad_max_install_names")
> -    (optionalString enableParallelBuilding "--ghc-options=${parallelBuildingFlags}")
> -    (optionalString useCpphs "--with-cpphs=${cpphs}/bin/cpphs --ghc-options=-cpp --ghc-options=-pgmP${cpphs}/bin/cpphs --ghc-options=-optP--cpp")
> +    (optionalString enableParallelBuilding "--ghc-option=-j$NIX_BUILD_CORES")
> +    (optionalString (enableParallelBuilding && stdenv.isLinux) (makeGhcOptions [ "+RTS" "-A64M" "-RTS" ]))

So with a fresh mind:

`lens` with `doCheck=false` on aarch64-darwin:
- without -A64M: buildPhase 0:38
- with -A64M: buildPhase 0:33

`lens` with `doCheck=true` on aarch64-darwin:
- without -A64M: buildPhase 1:09
- with -A64M: buildPhase 1:00

`pandoc` with `doCheck=false` on aarch64-darwin:
- without -A64M: buildPhase 3:58
- with -A64M: buildPhase 3:20

Seems like this works on darwin just as well and also gives improvements.
