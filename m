From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: build with RTS -A64M options
Date: Tue, 04 Jun 2024 17:32:53 +0000
Message-ID: <317251.rc1626382642@nixpkgs.nixlore.dev>
In-Reply-To: <317251.patch.32863001bb38@nixpkgs.nixlore.dev>
References: <317251@nixpkgs.nixlore.dev> <317251.patch.32863001bb38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317251#discussion_r1626382642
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
> +    (optionalString useCpphs ("--with-cpphs=${cpphs}/bin/cpphs" + (makeGhcOptions [ "-cpp"  "-pgmP${cpphs}/bin/cpphs" "-optP--cpp" ])))

It seems like the `useCpphs` hat received the memo on how to pass multiple options via `--ghc-option` already. In any case, I added this `makeGhcOptions` helper to avoid somebody tripping over this in the future.
