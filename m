From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: update stackage and hackage
Date: Mon, 18 Mar 2024 22:32:47 +0000
Message-ID: <296524.c2005162727@nixpkgs.nixlore.dev>
In-Reply-To: <296524@nixpkgs.nixlore.dev>
References: <296524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296524#issuecomment-2005162727
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mailctl` appears to be broken because of a broken dependency: `warp`.

warp build log
```console
❯ nix-build -A mailctl
these 5 derivations will be built:
  /nix/store/rvvarkdyvsbasvgvh0vn4xg4kqxradn8-warp-3.3.31.drv
  /nix/store/kjajyrx5nmf45j157cg1n4vls4g98jz9-wai-extra-3.1.14.drv
  /nix/store/hz53acqcvqnkm9wjyz6vqf1c5x178nsq-hspec-wai-0.11.1.drv
  /nix/store/4qcljmaahcln4gm5idpvf2cm41pm8vwk-twain-2.1.2.0.drv
  /nix/store/vb1326aybqdgc3psmwh3yj5m296hxn2r-mailctl-0.9.2.drv
these 2 paths will be fetched (0.59 MiB download, 6.38 MiB unpacked):
  /nix/store/4hjhm67kjpc52ybgxz54p4kfc9mfyqlx-http-conduit-2.3.8.3
  /nix/store/9qapm2pn51y638ccmga074x0vvjs1gyg-yaml-0.11.11.2
copying path '/nix/store/4hjhm67kjpc52ybgxz54p4kfc9mfyqlx-http-conduit-2.3.8.3' from 'https://cache.nixos.org'...
copying path '/nix/store/9qapm2pn51y638ccmga074x0vvjs1gyg-yaml-0.11.11.2' from 'https://cache.nixos.org'...
building '/nix/store/rvvarkdyvsbasvgvh0vn4xg4kqxradn8-warp-3.3.31.drv'...
Running phase: setupCompilerEnvironmentPhase
Build with /nix/store/gjng6wrl7dsk8d98yjfiz9qb3g64h9f2-ghc-9.6.4.
Running phase: unpackPhase
unpacking source archive /nix/store/8s788l9lqd66hsaqqk6f4ps4jk0wcgg6-warp-3.3.31.tar.gz
source root is warp-3.3.31
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file warp-3.3.31/warp.cabal
Running phase: patchPhase
Running phase: compileBuildDriverPhase
setupCompileFlags: -package-db=/build/tmp.V3Bd4HR10E/setup-package.conf.d -j16 +RTS -A64M -RTS -threaded -rtsopts
[1 of 2] Compiling Main             ( Setup.lhs, /build/tmp.V3Bd4HR10E/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
configureFlags: --verbose --prefix=/nix/store/4mg6py434j968v3xjgqrc8b8lbw3rg8q-warp-3.3.31 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/58wxkb9yd7741y0g51kjq1w3hvyvahiq-warp-3.3.31-doc/share/doc/warp-3.3.31 --with-gcc=gcc --package-db=/build/tmp.V3Bd4HR10E/package.conf.d --ghc-options=-j16 +RTS -A64M -RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-options=-haddock --extra-lib-dirs=/nix/store/w6aci43k9bdvrkz9nwfx2dqw67h0llmq-ncurses-6.4/lib --extra-lib-dirs=/nix/store/jx5kkzn0dhxa5y5k1fs9ymbvha15r911-libffi-3.4.6/lib --extra-lib-dirs=/nix/store/3frbd0spychry5hg7jfajaiga271nwk1-elfutils-0.190/lib --extra-lib-dirs=/nix/store/wx2ngazi4zyx1gi55kz3p9q8y6497fsk-gmp-with-cxx-6.3.0/lib
Using Parsec parser
Configuring warp-3.3.31...
CallStack (from HasCallStack):
  withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.1.0:Distribution.Simple.Utils
Error: Setup: Encountered missing or private dependencies:
http2 >=5.0 && <5.1

error: builder for '/nix/store/rvvarkdyvsbasvgvh0vn4xg4kqxradn8-warp-3.3.31.drv' failed with exit code 1;
```
