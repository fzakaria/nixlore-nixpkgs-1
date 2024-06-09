From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: build with RTS -A64M options
Date: Sun, 09 Jun 2024 18:06:11 +0000
Message-ID: <317251.rc1632362312@nixpkgs.nixlore.dev>
In-Reply-To: <317251.rc1632358443@nixpkgs.nixlore.dev>
References: <317251@nixpkgs.nixlore.dev> <317251.rc1632358443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317251#discussion_r1632362312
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

Right... but why do we need the check at all? What is it about other build platforms that doesn't allow us to do that?
