From: "ShrykeWindgrace" <ShrykeWindgrace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: haskellPackages.hledger-lib_1_41
Date: Tue, 28 Jan 2025 14:03:01 +0000
Message-ID: <377564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377564
X-GitHub-Login: ShrykeWindgrace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

```
$ nix-shell -p haskellPackages.hledger-lib_1_41
```
fails with
```
Error: Setup: Encountered missing or private dependencies:
base-compat >=0.14.0
```

I guess the recipe for this package should somehow include `haskellPackages.base-compat_0_14_1`.


### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
building '/nix/store/d05qicrgg24rmcannifzq43p1pdl1aa9-hledger-lib-1.41.drv'...
Running phase: setupCompilerEnvironmentPhase
Build with /nix/store/cx1pk3j091vfwkn36y8wbwdvizvma6ms-ghc-9.6.6.
Running phase: unpackPhase
unpacking source archive /nix/store/wmiylpmgyj8ksi04n1rl1vk9d9ylgsbq-hledger-lib-1.41.tar.gz
source root is hledger-lib-1.41
setting SOURCE_DATE_EPOCH to timestamp 1733790347 of file "hledger-lib-1.41/Hledger/Reports/EntriesReport.hs"
Running phase: patchPhase
Running phase: compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-hledger-lib-1.41.drv-3/tmp.jpdLaqPad7/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /tmp/nix-build-hledger-lib-1.41.drv-3/tmp.jpdLaqPad7/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
configureFlags: --verbose --prefix=/nix/store/kvgfwmxvd3ylw26a8nhmklw7irlnliqf-hledger-lib-1.41 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/81i5m0v5krz2c2cba7xaw9x6d4yaqx88-hledger-lib-1.41-doc/share/doc/hledger-lib-1.41 --with-gcc=gcc --package-db=/tmp/nix-build-hledger-lib-1.41.drv-3/tmp.jpdLaqPad7/package.conf.d --ghc-option=-j12 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/zk8k3jn46g6zxysccq3pbj8n9mr1ggi8-ncurses-6.4.20221231/lib --extra-lib-dirs=/nix/store/af26rdavng72z6qi08p52jhg5qynlg7n-libffi-3.4.6/lib --extra-lib-dirs=/nix/store/anj79qqjcz0g69qp032jkmq2ka30x88b-elfutils-0.192/lib --extra-lib-dirs=/nix/store/4yv04mylgabfi1vdnl0cr83q5qax4ch7-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/cx1pk3j091vfwkn36y8wbwdvizvma6ms-ghc-9.6.6/lib
Using Parsec parser
Configuring hledger-lib-1.41...
CallStack (from HasCallStack):
  withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.3.0:Distribution.Simple.Utils
Error: Setup: Encountered missing or private dependencies:
base-compat >=0.14.0

note: keeping build directory '/tmp/nix-build-hledger-lib-1.41.drv-3'
error: builder for '/nix/store/d05qicrgg24rmcannifzq43p1pdl1aa9-hledger-lib-1.41.drv' failed with exit code 1
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2, Ubuntu, 22.04.4 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels($USER): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/$USER/.nix-defexpr/channels/nixpkgs`
```

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377564
