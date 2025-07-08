From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Tue, 08 Jul 2025 15:10:51 +0000
Message-ID: <422342.rc2192794417@nixpkgs.nixlore.dev>
In-Reply-To: <422342.patch.7b5b5fe515d4@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev> <422342.patch.7b5b5fe515d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#discussion_r2192794417
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -24,6 +24,13 @@
> [...]
>  
> +- The `ghcInfo` and `controlPhases` functions have been removed from `haskell.lib.compose` and `haskell.lib`. They were unused and would return incorrect results.
> +
> +  - Instead of using `controlPhases`, the `doCheck` attribute of derivations can be accessed which is more accurate. `doBenchmark` can't be introspected at the moment.
> +  - To detect cross compilation, the relevant platforms exposed by `stdenv` should be compared instead of using `ghcInfo`.
> +  - Nixpkgs no longer packages any `ghcjs` compiler.
> +  - To find a suitable `nativeGhc`, `buildHaskellPackages` should be used. If that is not possible, users can fall back to `ghc.bootPkgs.ghc` unless not cross compiling.
> +

`unless not`  as in, `when`  ?
