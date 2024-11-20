From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: do not allow version skew when cross-building gcc
Date: Wed, 20 Nov 2024 22:27:56 +0000
Message-ID: <352821.rc1851062447@nixpkgs.nixlore.dev>
In-Reply-To: <352821.rc1850454887@nixpkgs.nixlore.dev>
References: <352821@nixpkgs.nixlore.dev> <352821.rc1850454887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352821#discussion_r1851062447
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/all.nix b/pkgs/development/compilers/gcc/all.nix
> @@ -27,9 +27,25 @@ let
> [...]
> +        # Similar problems (but on a smaller scale) happen when a `gcc`
> +        # cross-compiler is built (`build` == `host` && `host` != `target`) built
> +        # by a mismatching version of a native compiler (`build` == `host` &&
> +        # `host` == `target`).
> +        #
> +        # Let's fix both problems by requiring the same compiler version for
> +        # cross-case.
> +        stdenv = if (stdenv.targetPlatform != stdenv.buildPlatform) && stdenv.cc.isGNU then pkgs."gcc${majorVersion}Stdenv" else stdenv;

> Do you think there’s a way to make it viable to do this as an assertion on the version instead, and wire things up so that the correct stdenv is used by default in all-packages.nix or similar? It seems like this would silently eat overridden stdenvs for cross‐compilers, which seems a little sad.

I would prefer not to fiddle with asserts (they would need to be not just version-specific, but probably target-specific as well to avoid mixing cross vs native `--build` `gcc`, which is so easy to get wrong when passing things explicitly in `all-packages.nix`).

Note that current `all-packages.nix` is this entry:

```nix
  inherit (callPackage ../development/compilers/gcc/all.nix { inherit noSysDirs; })
    gcc7 gcc8 gcc9 gcc10 gcc11 gcc12 gcc13 gcc14;
```

It's not easy to inject version-specific overrides here.

> (And: We seem to build cross GCCs with Clang without issue on Darwin, is that just us getting lucky?)

My guess is that `gcc` is present somewhere in the closure and it happens to work most of the time. Having said that `pkgsCross.aarch64-multiplatform.gcc14` fails on `x86_64-darwin` for me (just like on `x86_64-linux`):

> aarch64-unknown-linux-gnu-g++: error: unrecognized command-line option '-std=gnu++26'; did you mean '-std=gnu++20'?

It clearly pulls `gcc13`'s cross-compiler from somewhere to build `gcc-14`.
