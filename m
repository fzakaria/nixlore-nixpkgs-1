From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: build with RTS -A64M options
Date: Sun, 09 Jun 2024 20:13:34 +0000
Message-ID: <317251.rc1632383936@nixpkgs.nixlore.dev>
In-Reply-To: <317251.rc1632358443@nixpkgs.nixlore.dev>
References: <317251@nixpkgs.nixlore.dev> <317251.rc1632358443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317251#discussion_r1632383936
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

`git-annex` with `doCheck=false` on aarch64-darwin:
- without -A64M: 1:13 wall-clock / 280 user
- with -A64M: 1:13 wall-clock / 280 user

This looks a lot like it's enabled anyway. The "without" was with `stdenv.buildPlatform.isLinux`. But something is odd here: When I replaced that with a constant `false` - nix was going to rebuild all dependencies (still running). This means that it was still passing `-A64M`, even though I thought it was disabled.

Since I am running this on the darwin community-builder via remote builder.. is it possible that any "isLinux" from my local linux system leaks into that? That doesn't make much sense, I guess.

My build command was:

```
nix-build -j1 -E 'with import ./.  {}; haskell.lib.overrideCabal haskellPackages.git-annex { doCheck = false; }' --argstr system "aarch64-darwin"
```

I would expect this to be "full darwin", so no `-A64M`.

---

Edit: argh, I was building locally :see_no_evil:.

`system` instead of `localSystem`.

And of course this only works with an `-E` expression, when I put that **in** the expression's `{}`.

I will try this again tomorrow...
