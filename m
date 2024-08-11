From: "ovitus" <ovitus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot build cabal-install
Date: Sun, 11 Aug 2024 15:01:33 +0000
Message-ID: <333921.c2282789280@nixpkgs.nixlore.dev>
In-Reply-To: <333921@nixpkgs.nixlore.dev>
References: <333921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333921#issuecomment-2282789280
X-GitHub-Login: ovitus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that to build cabal-install, it's trying to source the "unix" Haskell module from nixpkgs, but it doesn't exist because it's named "unix_2_8_5_1". This module can't build for a similar reason:

```
error: builder for '/nix/store/b80gb8n7plnj854yxz8bm8yvxjwjb5ir-unix-2.8.5.1.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: configurePhase
       > calling 'preConfigure' function hook '_multioutConfig'
       > configureFlags: --verbose --prefix=/nix/store/rwxvna719xkg46ic87s6crjn94imrhpz-unix-2.8.5.1 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/1naaqd7k3nyn51xsc41yizl1j1gvj9wq-unix-2.8.5.1-doc/share/doc/unix-2.8.5.1 --with-gcc=gcc --package-db=/build/tmp.l9ienzxpPo/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/2miqwqdkz7x8klqqyd49ld7ci6ymgmbx-ncurses-6.4.20221231/lib --extra-lib-dirs=/nix/store/nrr9qkx1pg9d3bypardwmz4q4n7cz2h4-libffi-3.4.6/lib --extra-lib-dirs=/nix/store/sk61fzp268wmi1f21viahz0kv1siydp9-gmp-with-cxx-6.3.0/lib
       > Using Parsec parser
       > Configuring unix-2.8.5.1...
       > CallStack (from HasCallStack):
       >   withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:370:14 in Cabal-3.8.1.0:Distribution.Simple.Utils
       > Error: Setup: Encountered missing or private dependencies:
       > filepath >=1.4.100.0, os-string >=2.0.0
       >
       For full logs, run 'nix log /nix/store/b80gb8n7plnj854yxz8bm8yvxjwjb5ir-unix-2.8.5.1.drv'.
error: 1 dependencies of derivation '/nix/store/q8jyy8j49n9pprj1vfxc5zn7aazrg3xs-ghc-9.4.8-with-packages.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4yyyf58alcr2zfnbrp4hpxqhqgw4bc5c-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/khqscgqv9gscw35q8m6n2nsipfqa5sxz-nixos-system-nixos-24.11.20240809.5e0ca22.drv' failed to build
```

It's depends on the "filepath" module but nixpkgs has it as "filepath_1_5_3_0".

This naming scheme with the version appended appears to be breaking a few of the Haskell packages. How can I resolve it?
