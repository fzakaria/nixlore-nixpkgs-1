From: "ovitus" <ovitus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot build cabal-install
Date: Tue, 13 Aug 2024 22:59:06 +0000
Message-ID: <333921.c2287347456@nixpkgs.nixlore.dev>
In-Reply-To: <333921@nixpkgs.nixlore.dev>
References: <333921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333921#issuecomment-2287347456
X-GitHub-Login: ovitus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using https://github.com/NixOS/nixpkgs/commit/a58bc8ad779655e790115244571758e8de055e3d which is the latest commit for the nixos-unstable branch.
```
Inputs:
├───cdp8: github:ovitus/CDP8.nix/9d16f6961d7ec35c0ed1b76f397d82c7be332fd6
│   └───nixpkgs: github:nixos/nixpkgs/b73c2221a46c13557b1b3be9c2070cc42cf01eb3
├───implicitpipe: path:/nix/store/lzc8mffsh5ibq6c3h1b4wn8njjrn1d02-source/implicitpipe?lastModified=1&narHash=sha256-iQr/ryqJ3kAKJn2ZZrtcuhwlz7McWzNOSMzX1oZebIY%3D
│   └───nixpkgs-7c69856: github:NixOS/nixpkgs/7c6985653708c5fade76d2014824ff333b0a07b2
├───musnix: github:musnix/musnix/c7081b3f0b7104969dd6f532e29d4b54641f8ca0
│   └───nixpkgs: github:NixOS/nixpkgs/5e0ca22929f3342b19569b21b2f3462f053e497b
├───nixpkgs: github:NixOS/nixpkgs/a58bc8ad779655e790115244571758e8de055e3d
├───nixpkgs-0830e66: github:NixOS/nixpkgs/0830e6694d94fb421e7ca8c575e7a62675de3ee5

```
The weird thing is that it works when I overlay the exact same nixpgs commit for cabal-install:
```
              ( self: super:
                { inherit
                  ( import nixpkgs
                    { system = "x86_64-linux";
                    }
                  ) cabal-install;
                }
              )
```
Otherwise I get the same error as before:
```
error: builder for '/nix/store/jw974sp9r7shbmfbl2l9ry6lpgd21d67-semaphore-compat-1.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: configurePhase
       > calling 'preConfigure' function hook '_multioutConfig'
       > configureFlags: --verbose --prefix=/nix/store/j2q8h8idshjj7xzdk9k4f2r4hc5m8zjg-semaphore-compat-1.0.0 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/pabbis3vq2w8bmmkcspdygas0gg2qlw5-semaphore-compat-1.0.0-doc/share/doc/semaphore-compat-1.0.0 --with-gcc=gcc --package-db=/build/tmp.rGzfV0HvLj/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/2miqwqdkz7x8klqqyd49ld7ci6ymgmbx-ncurses-6.4.20221231/lib --extra-lib-dirs=/nix/store/nrr9qkx1pg9d3bypardwmz4q4n7cz2h4-libffi-3.4.6/lib --extra-lib-dirs=/nix/store/sk61fzp268wmi1f21viahz0kv1siydp9-gmp-with-cxx-6.3.0/lib
       > Using Parsec parser
       > Configuring semaphore-compat-1.0.0...
       > CallStack (from HasCallStack):
       >   withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:370:14 in Cabal-3.8.1.0:Distribution.Simple.Utils
       > Error: Setup: Encountered missing or private dependencies:
       > unix >=2.8.1.0 && <2.9
       >
       For full logs, run 'nix log /nix/store/jw974sp9r7shbmfbl2l9ry6lpgd21d67-semaphore-compat-1.0.0.drv'.
error: 1 dependencies of derivation '/nix/store/9fbq6c69prc0ilvkn5naawxh2s4wf2i7-cabal-install-3.12.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/swj1vgp5r7yvqc1azw5m71z3v1wymbvh-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y1hh9ywhx7iwvqhg010a252vsf5p63zb-nixos-system-nixos-24.11.20240811.a58bc8a.drv' failed to build
```
