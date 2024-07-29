From: "Thymelizabeth" <Thymelizabeth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: haskell.packages.ghc98.stack
Date: Mon, 29 Jul 2024 09:23:42 +0000
Message-ID: <330831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330831
X-GitHub-Login: Thymelizabeth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Run `nix-shell -p haskell.packages.ghc98.stack`

### Build log
From `nix-store -l /nix/store/4195r7xid7zw8vf8gmyn4diqi6wp6vab-stack-2.15.7.drv`
```
@nix { "action": "setPhase", "phase": "setupCompilerEnvironmentPhase" }
Running phase: setupCompilerEnvironmentPhase
Build with /nix/store/z5n7qz1h8czmlfqjj5n24hhc0p9mn2xj-ghc-9.8.2.
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/4ljx7xnllxj09ym4285mwhx0jqww00sw-stack-2.15.7.tar.gz
source root is stack-2.15.7
setting SOURCE_DATE_EPOCH to timestamp 1715538854 of file stack-2.15.7/stack.cabal
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
Running phase: compileBuildDriverPhase
setupCompileFlags: -package-db=/build/tmp.QeOLT04WBj/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.QeOLT04WBj/Main.o )
[2 of 2] Linking Setup
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
configureFlags: --verbose --prefix=/nix/store/3z26zsss32qpjlihwiw3ayjbdx0kfrc1-stack-2.15.7 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/c3b8d1qhqgh80nmqs2dnf6d2i31z2j6b-stack-2.15.7-doc/share/doc/stack-2.15.7 --with-gcc=gcc --package-db=/build/tmp.QeOLT04WBj/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --disable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock -fdisable-git-info -fhide-dependency-versions -fsupported-build --extra-lib-dirs=/nix/store/7ka1d6qli0bci8d1k9b7zw0jrd2s2q1k-ncurses-6.4/lib --extra-lib-dirs=/nix/store/4g5w7fpyn7f1iw1n6l9lcvciz21icmb5-libffi-3.4.6/lib --extra-lib-dirs=/nix/store/abb6jy0qrfrmppb669yswaixs1bi3qm2-elfutils-0.191/lib --extra-lib-dirs=/nix/store/idz4bvv01z76llr3cn711l0lv5i6h0j5-gmp-with-cxx-6.3.0/lib
Using Parsec parser
Configuring stack-2.15.7...
CallStack (from HasCallStack):
  withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.2.0-inplace:Distribution.Simple.Utils
Error: Setup: Encountered missing or private dependencies:
directory >=1.3.8.4, filepath >=1.4.300.1
```

### Notify maintainers

@cdepillabout 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.05 (Uakari), 24.05.3346.8c5066250910`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330831
