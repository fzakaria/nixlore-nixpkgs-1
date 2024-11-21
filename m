From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: do not allow version skew when cross-building gcc
Date: Thu, 21 Nov 2024 23:00:07 +0000
Message-ID: <352821.rc1853059837@nixpkgs.nixlore.dev>
In-Reply-To: <352821.rc1850454887@nixpkgs.nixlore.dev>
References: <352821@nixpkgs.nixlore.dev> <352821.rc1850454887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352821#discussion_r1853059837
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

At least by default `gcc` is used for cross-compilers on `darwin`.

```
$ nix eval --impure --expr 'with import ./. { system = "x86_64-darwin"; }; stdenv.cc.isGNU'
false

$ nix eval --impure --expr 'with import ./. { system = "x86_64-darwin"; }; pkgsCross.aarch64-multiplatform.stdenv.cc.isGNU'
true

$ nix eval --impure --expr 'with import ./. { system = "x86_64-darwin"; }; pkgsCross.aarch64-multiplatform.stdenv.cc'
«derivation /nix/store/3zr6clbyvsyi649073qlnxnjaa881xgw-aarch64-unknown-linux-gnu-gcc-wrapper-13.3.0.drv»
```

Looking at https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/cross/default.nix#L83 my guess is that `nixpkgs` only uses `clang` when it targets `darwin`.
