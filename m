From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: shellcheck when cross-compiling x86_64 -> aarch64
Date: Thu, 02 Jan 2025 00:39:31 +0000
Message-ID: <370078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370078
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix build github:NixOS/nixpkgs/e4f449ab51a283676d3b520c3dbaa3eafa5025b4#pkgsCross.aarch64-mul
tiplatform.shellcheck`

## Build log

Build Log
```
Running phase: setupCompilerEnvironmentPhase
@nix { "action": "setPhase", "phase": "setupCompilerEnvironmentPhase" }
Build with /nix/store/7zgfk41dmj3a1v927pn65rm6nmc831bx-aarch64-unknown-linux-gnu-ghc-9.6.6.
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/pvnb4wd2ib6di794f7j8r7515n1gbbb2-ShellCheck-0.10.0.tar.gz
source root is ShellCheck-0.10.0
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file ShellCheck-0.10.0/test/shellcheck.hs
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: compileBuildDriverPhase
@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
setupCompileFlags: -package-db=/build/tmp.O7nXIWM641/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.O7nXIWM641/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configureFlags: --verbose --prefix=/nix/store/2kzi4w68y5sfx83ivdav4cyccg234ahx-ShellCheck-aarch64-unknown-linux-gnu-0.10.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --with-gcc=aarch64-unknown-linux-gnu-gcc --package-db=/build/tmp.O7nXIWM641/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --disable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --configure-option=--host=aarch64-unknown-linux-gnu --with-ghc=aarch64-unknown-linux-gnu-ghc --with-ghc-pkg=aarch64-unknown-linux-gnu-ghc-pkg --with-gcc=aarch64-unknown-linux-gnu-gcc --with-ld=aarch64-unknown-linux-gnu-ld --with-ar=aarch64-unknown-linux-gnu-ar --with-hsc2hs=aarch64-unknown-linux-gnu-hsc2hs --with-strip=aarch64-unknown-linux-gnu-strip --hsc2hs-option=--cross-compile --extra-lib-dirs=/nix/store/k8m0d4j7fdpnr68npaimf6bzm6wf6587-libffi-aarch64-unknown-linux-gnu-3.4.6/lib --extra-lib-dirs=/nix/store/72gxxk846j2svc39569f54s0kyksjs97-gmp-with-cxx-aarch64-unknown-linux-gnu-6.3.0/lib
Using Parsec parser
Configuring ShellCheck-0.10.0...
Dependency Diff >=0.4.0 && <0.6: using Diff-0.4.1
Dependency QuickCheck >=2.14.2 && <2.15: using QuickCheck-2.14.3
Dependency aeson >=1.4.0 && <2.3: using aeson-2.1.2.1
Dependency array >=0.5.1 && <0.6: using array-0.5.6.0
Dependency base >=4.8.0.0 && <5: using base-4.18.2.1
Dependency bytestring >=0.10.6 && <0.13: using bytestring-0.11.5.3
Dependency containers >=0.5.6 && <0.8: using containers-0.6.7
Dependency deepseq >=1.4.1 && <1.6: using deepseq-1.4.8.1
Dependency directory >=1.2.3 && <1.4: using directory-1.3.8.5
Dependency fgl >=5.7.0 && <5.8.1.0 || >=5.8.1.1 && <5.9: using fgl-5.8.3.0
Dependency filepath >=1.4.0 && <1.5: using filepath-1.4.300.1
Dependency mtl >=2.2.2 && <2.4: using mtl-2.3.1
Dependency parsec >=3.1.14 && <3.2: using parsec-3.1.16.1
Dependency process: using process-1.6.19.0
Dependency regex-tdfa >=1.2.0 && <1.4: using regex-tdfa-1.3.2.2
Dependency transformers >=0.4.2 && <0.7: using transformers-0.6.1.0
Dependency Diff: using Diff-0.4.1
Dependency QuickCheck: using QuickCheck-2.14.3
Dependency ShellCheck: using ShellCheck-0.10.0
Dependency aeson: using aeson-2.1.2.1
Dependency array: using array-0.5.6.0
Dependency base: using base-4.18.2.1
Dependency bytestring: using bytestring-0.11.5.3
Dependency containers: using containers-0.6.7
Dependency deepseq: using deepseq-1.4.8.1
Dependency directory: using directory-1.3.8.5
Dependency fgl: using fgl-5.8.3.0
Dependency filepath: using filepath-1.4.300.1
Dependency mtl: using mtl-2.3.1
Dependency parsec: using parsec-3.1.16.1
Dependency regex-tdfa: using regex-tdfa-1.3.2.2
Dependency transformers: using transformers-0.6.1.0
Source component graph:
    component lib
    component exe:shellcheck dependency lib
Configured component graph:
    component ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk
        include Diff-0.4.1-GmBXIjPwlb78QhajoeC3Fr
        include QuickCheck-2.14.3-E9VttT8lnId93rGQPNsiU9
        include aeson-2.1.2.1-P0mhg5rqdn1xUrXbKR2am
        include array-0.5.6.0
        include base-4.18.2.1
        include bytestring-0.11.5.3
        include containers-0.6.7
        include deepseq-1.4.8.1
        include directory-1.3.8.5
        include fgl-5.8.3.0-G8NgQSROVVTG4Fa1lZwVPA
        include filepath-1.4.300.1
        include mtl-2.3.1
        include parsec-3.1.16.1
        include process-1.6.19.0
        include regex-tdfa-1.3.2.2-5RMyPk43J4gDSWcjYl0OpF
        include transformers-0.6.1.0
    component ShellCheck-0.10.0-IK0cFrEuLJFAw1n2r7lacv-shellcheck
        include Diff-0.4.1-GmBXIjPwlb78QhajoeC3Fr
        include QuickCheck-2.14.3-E9VttT8lnId93rGQPNsiU9
        include ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk
        include aeson-2.1.2.1-P0mhg5rqdn1xUrXbKR2am
        include array-0.5.6.0
        include base-4.18.2.1
        include bytestring-0.11.5.3
        include containers-0.6.7
        include deepseq-1.4.8.1
        include directory-1.3.8.5
        include fgl-5.8.3.0-G8NgQSROVVTG4Fa1lZwVPA
        include filepath-1.4.300.1
        include mtl-2.3.1
        include parsec-3.1.16.1
        include regex-tdfa-1.3.2.2-5RMyPk43J4gDSWcjYl0OpF
        include transformers-0.6.1.0
Linked component graph:
    unit ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk
        include Diff-0.4.1-GmBXIjPwlb78QhajoeC3Fr
        include QuickCheck-2.14.3-E9VttT8lnId93rGQPNsiU9
        include aeson-2.1.2.1-P0mhg5rqdn1xUrXbKR2am
        include array-0.5.6.0
        include base-4.18.2.1
        include bytestring-0.11.5.3
        include containers-0.6.7
        include deepseq-1.4.8.1
        include directory-1.3.8.5
        include fgl-5.8.3.0-G8NgQSROVVTG4Fa1lZwVPA
        include filepath-1.4.300.1
        include mtl-2.3.1
        include parsec-3.1.16.1
        include process-1.6.19.0
        include regex-tdfa-1.3.2.2-5RMyPk43J4gDSWcjYl0OpF
        include transformers-0.6.1.0
        ShellCheck.AST=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.AST,ShellCheck.ASTLib=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.ASTLib,ShellCheck.Analytics=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Analytics,ShellCheck.Analyzer=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Analyzer,ShellCheck.AnalyzerLib=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.AnalyzerLib,ShellCheck.CFG=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.CFG,ShellCheck.CFGAnalysis=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.CFGAnalysis,ShellCheck.Checker=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Checker,ShellCheck.Checks.Commands=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Checks.Commands,ShellCheck.Checks.ControlFlow=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Checks.ControlFlow,ShellCheck.Checks.Custom=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Checks.Custom,ShellCheck.Checks.ShellSupport=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Checks.ShellSupport,ShellCheck.Data=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Data,ShellCheck.Debug=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Debug,ShellCheck.Fixer=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Fixer,ShellCheck.Formatter.CheckStyle=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Formatter.CheckStyle,ShellCheck.Formatter.Diff=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Formatter.Diff,ShellCheck.Formatter.Format=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Formatter.Format,ShellCheck.Formatter.GCC=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Formatter.GCC,ShellCheck.Formatter.JSON=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Formatter.JSON,ShellCheck.Formatter.JSON1=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Formatter.JSON1,ShellCheck.Formatter.Quiet=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Formatter.Quiet,ShellCheck.Formatter.TTY=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Formatter.TTY,ShellCheck.Interface=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Interface,ShellCheck.Parser=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Parser,ShellCheck.Prelude=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Prelude,ShellCheck.Regex=ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk:ShellCheck.Regex
    unit ShellCheck-0.10.0-IK0cFrEuLJFAw1n2r7lacv-shellcheck
        include Diff-0.4.1-GmBXIjPwlb78QhajoeC3Fr
        include QuickCheck-2.14.3-E9VttT8lnId93rGQPNsiU9
        include ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk
        include aeson-2.1.2.1-P0mhg5rqdn1xUrXbKR2am
        include array-0.5.6.0
        include base-4.18.2.1
        include bytestring-0.11.5.3
        include containers-0.6.7
        include deepseq-1.4.8.1
        include directory-1.3.8.5
        include fgl-5.8.3.0-G8NgQSROVVTG4Fa1lZwVPA
        include filepath-1.4.300.1
        include mtl-2.3.1
        include parsec-3.1.16.1
        include regex-tdfa-1.3.2.2-5RMyPk43J4gDSWcjYl0OpF
        include transformers-0.6.1.0
Ready component graph:
    definite ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk
        depends Diff-0.4.1-GmBXIjPwlb78QhajoeC3Fr
        depends QuickCheck-2.14.3-E9VttT8lnId93rGQPNsiU9
        depends aeson-2.1.2.1-P0mhg5rqdn1xUrXbKR2am
        depends array-0.5.6.0
        depends base-4.18.2.1
        depends bytestring-0.11.5.3
        depends containers-0.6.7
        depends deepseq-1.4.8.1
        depends directory-1.3.8.5
        depends fgl-5.8.3.0-G8NgQSROVVTG4Fa1lZwVPA
        depends filepath-1.4.300.1
        depends mtl-2.3.1
        depends parsec-3.1.16.1
        depends process-1.6.19.0
        depends regex-tdfa-1.3.2.2-5RMyPk43J4gDSWcjYl0OpF
        depends transformers-0.6.1.0
    definite ShellCheck-0.10.0-IK0cFrEuLJFAw1n2r7lacv-shellcheck
        depends Diff-0.4.1-GmBXIjPwlb78QhajoeC3Fr
        depends QuickCheck-2.14.3-E9VttT8lnId93rGQPNsiU9
        depends ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk
        depends aeson-2.1.2.1-P0mhg5rqdn1xUrXbKR2am
        depends array-0.5.6.0
        depends base-4.18.2.1
        depends bytestring-0.11.5.3
        depends containers-0.6.7
        depends deepseq-1.4.8.1
        depends directory-1.3.8.5
        depends fgl-5.8.3.0-G8NgQSROVVTG4Fa1lZwVPA
        depends filepath-1.4.300.1
        depends mtl-2.3.1
        depends parsec-3.1.16.1
        depends regex-tdfa-1.3.2.2-5RMyPk43J4gDSWcjYl0OpF
        depends transformers-0.6.1.0
Using Cabal-3.10.3.0 compiled by ghc-9.6
Using compiler: ghc-9.6.6
Using install prefix:
/nix/store/2kzi4w68y5sfx83ivdav4cyccg234ahx-ShellCheck-aarch64-unknown-linux-gnu-0.10.0
Executables installed in:
/nix/store/2kzi4w68y5sfx83ivdav4cyccg234ahx-ShellCheck-aarch64-unknown-linux-gnu-0.10.0/bin
Libraries installed in:
/nix/store/2kzi4w68y5sfx83ivdav4cyccg234ahx-ShellCheck-aarch64-unknown-linux-gnu-0.10.0/lib/ghc-9.6.6/lib/aarch64-linux-ghc-9.6.6/ShellCheck-0.10.0-DCnGEDbfgnJhvIIP2Ouxk
Dynamic Libraries installed in:
/nix/store/2kzi4w68y5sfx83ivdav4cyccg234ahx-ShellCheck-aarch64-unknown-linux-gnu-0.10.0/lib/ghc-9.6.6/lib/aarch64-linux-ghc-9.6.6
Private executables installed in:
/nix/store/2kzi4w68y5sfx83ivdav4cyccg234ahx-ShellCheck-aarch64-unknown-linux-gnu-0.10.0/libexec/aarch64-linux-ghc-9.6.6/ShellCheck-0.10.0
Data files installed in:
/nix/store/2kzi4w68y5sfx83ivdav4cyccg234ahx-ShellCheck-aarch64-unknown-linux-gnu-0.10.0/share/aarch64-linux-ghc-9.6.6/ShellCheck-0.10.0
Documentation installed in:
/nix/store/2kzi4w68y5sfx83ivdav4cyccg234ahx-ShellCheck-aarch64-unknown-linux-gnu-0.10.0/share/doc/aarch64-linux-ghc-9.6.6/ShellCheck-0.10.0
Configuration files installed in:
/nix/store/2kzi4w68y5sfx83ivdav4cyccg234ahx-ShellCheck-aarch64-unknown-linux-gnu-0.10.0/etc
No alex found
Using ar given by user at:
/nix/store/97hiadr3dgv6kj4w9mfx20ax09s8cyn3-aarch64-unknown-linux-gnu-gcc-wrapper-14-20241116/bin/aarch64-unknown-linux-gnu-ar
No c2hs found
No cpphs found
No doctest found
Using gcc version 14.2.1 given by user at:
/nix/store/97hiadr3dgv6kj4w9mfx20ax09s8cyn3-aarch64-unknown-linux-gnu-gcc-wrapper-14-20241116/bin/aarch64-unknown-linux-gnu-gcc
Using ghc version 9.6.6 given by user at:
/nix/store/7zgfk41dmj3a1v927pn65rm6nmc831bx-aarch64-unknown-linux-gnu-ghc-9.6.6/bin/aarch64-unknown-linux-gnu-ghc
Using ghc-pkg version 9.6.6 given by user at:
/nix/store/7zgfk41dmj3a1v927pn65rm6nmc831bx-aarch64-unknown-linux-gnu-ghc-9.6.6/bin/aarch64-unknown-linux-gnu-ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.29.2 found on system at:
/nix/store/pb9lljj3m0i6m3x30759k80pq5cf4sqi-ghc-9.6.6/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.68 found on system at:
/nix/store/pb9lljj3m0i6m3x30759k80pq5cf4sqi-ghc-9.6.6/bin/hpc
Using hsc2hs version 0.68.9 given by user at:
/nix/store/7zgfk41dmj3a1v927pn65rm6nmc831bx-aarch64-unknown-linux-gnu-ghc-9.6.6/bin/aarch64-unknown-linux-gnu-hsc2hs
No hscolour found
No jhc found
Using ld given by user at:
/nix/store/97hiadr3dgv6kj4w9mfx20ax09s8cyn3-aarch64-unknown-linux-gnu-gcc-wrapper-14-20241116/bin/aarch64-unknown-linux-gnu-ld
No pkg-config found
Using runghc version 9.6.6 found on system at:
/nix/store/pb9lljj3m0i6m3x30759k80pq5cf4sqi-ghc-9.6.6/bin/runghc
Using strip version 2.43 given by user at:
/nix/store/97hiadr3dgv6kj4w9mfx20ax09s8cyn3-aarch64-unknown-linux-gnu-gcc-wrapper-14-20241116/bin/aarch64-unknown-linux-gnu-strip
Using tar found on system at:
/nix/store/9cwwj1c9csmc85l2cqzs3h9hbf1vwl6c-gnutar-1.35/bin/tar
No uhc found
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Preprocessing library for ShellCheck-0.10.0..
Building library for ShellCheck-0.10.0..
[ 1 of 28] Compiling Paths_ShellCheck ( dist/build/autogen/Paths_ShellCheck.hs, dist/build/Paths_ShellCheck.o, dist/build/Paths_ShellCheck.dyn_o )
[ 2 of 28] Compiling ShellCheck.Prelude ( src/ShellCheck/Prelude.hs, dist/build/ShellCheck/Prelude.o, dist/build/ShellCheck/Prelude.dyn_o )
[ 3 of 28] Compiling ShellCheck.Regex ( src/ShellCheck/Regex.hs, dist/build/ShellCheck/Regex.o, dist/build/ShellCheck/Regex.dyn_o )
[ 4 of 28] Compiling ShellCheck.AST   ( src/ShellCheck/AST.hs, dist/build/ShellCheck/AST.o, dist/build/ShellCheck/AST.dyn_o )
[ 5 of 28] Compiling ShellCheck.Interface ( src/ShellCheck/Interface.hs, dist/build/ShellCheck/Interface.o, dist/build/ShellCheck/Interface.dyn_o )
[ 6 of 28] Compiling ShellCheck.Fixer ( src/ShellCheck/Fixer.hs, dist/build/ShellCheck/Fixer.o, dist/build/ShellCheck/Fixer.dyn_o )

<no location info>: error:
    Couldn't find a target code interpreter. Try with -fexternal-interpreter
[ 7 of 28] Compiling ShellCheck.Data  ( src/ShellCheck/Data.hs, dist/build/ShellCheck/Data.o, dist/build/ShellCheck/Data.dyn_o )
[16 of 28] Compiling ShellCheck.ASTLib ( src/ShellCheck/ASTLib.hs, dist/build/ShellCheck/ASTLib.o, dist/build/ShellCheck/ASTLib.dyn_o )

<no location info>: error:
    Couldn't find a target code interpreter. Try with -fexternal-interpreter
```
## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241217.4989a24`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/9bdl6wa2qck3q0f7l892plk5lwy3pvx1-source`

## Notify maintainers

@zowoq

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370078
