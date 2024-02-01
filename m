From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-modules: remove version checks for unsupported GHC
Date: Thu, 01 Feb 2024 16:36:01 +0000
Message-ID: <284477.rc1474760673@nixpkgs.nixlore.dev>
In-Reply-To: <284477.rc1473443080@nixpkgs.nixlore.dev>
References: <284477@nixpkgs.nixlore.dev> <284477.rc1473443080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284477#discussion_r1474760673
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -233,19 +227,18 @@ let
>      (optionalString (enableSharedExecutables && stdenv.isDarwin) "--ghc-option=-optl=-Wl,-headerpad_max_install_names")
>      (optionalString enableParallelBuilding "--ghc-options=${parallelBuildingFlags}")
>      (optionalString useCpphs "--with-cpphs=${cpphs}/bin/cpphs --ghc-options=-cpp --ghc-options=-pgmP${cpphs}/bin/cpphs --ghc-options=-optP--cpp")
> -    (enableFeature (enableDeadCodeElimination && !stdenv.hostPlatform.isAarch32 && !stdenv.hostPlatform.isAarch64 && (versionAtLeast "8.0.1" ghc.version)) "split-objs")

Thanks, that helped a lot. `nix-diff` revealed a lot more whitespace change than I was aware of. I have split it cleanly now, the first commit should not cause a set rebuild.
