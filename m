From: "dragospe" <dragospe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.accelerate: overrideCabal from GH
Date: Fri, 25 Apr 2025 06:35:18 +0000
Message-ID: <401552.c2829499246@nixpkgs.nixlore.dev>
In-Reply-To: <401552@nixpkgs.nixlore.dev>
References: <401552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401552#issuecomment-2829499246
X-GitHub-Login: dragospe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done, thanks @maralorn!

For context on the bug when building `haskellPackage.accelerate` from the `haskell-updates` branch, I've attached the logs below. As you'll see, there's quite a few errors and deprecations -- I think I'd (personally) want the unstable version available in nixpkgs, even if its not the default. What do you think?

 Unfold for logs
```
Running phase: setupCompilerEnvironmentPhase
@nix { "action": "setPhase", "phase": "setupCompilerEnvironmentPhase" }
Build with /nix/store/8a6405kw4psc8jrlwizzvhz0f0jd20n1-ghc-9.8.4.
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/4axxv7kn3gfx8c5sicpvn1wdvshdf7ml-accelerate-1.3.0.0.tar.gz
source root is accelerate-1.3.0.0
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file "accelerate-1.3.0.0/test/nofib/Main.hs"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Run jailbreak-cabal to lift version restrictions on build inputs.
Running phase: compileBuildDriverPhase
@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
setupCompileFlags: -package-db=/build/tmp.FD6M53t1Cl/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.FD6M53t1Cl/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configureFlags: --verbose --prefix=/nix/store/ww8kalsw4m4v1101lbbafa0v0s8kr4fq-accelerate-1.3.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/pzg9l8d552a338lwfw1zin8dlal4v7wk-accelerate-1.3.0.0-doc/share/doc/accelerate-1.3.0.0 --with-gcc=gcc --package-db=/build/tmp.FD6M53t1Cl/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/mpm9k64xr5vyc2kq3jyrinjwxsgq9g6z-ncurses-6.5/lib --extra-lib-dirs=/nix/store/09b5m303v4d52wjry30xsabj65vnhkni-libffi-3.4.7/lib --extra-lib-dirs=/nix/store/2l9nghmsp3g96il7042d57wiinv0wyp4-elfutils-0.192/lib --extra-lib-dirs=/nix/store/c0q4z4lnfdb5adqcm7xdivsrbmvw065h-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/8a6405kw4psc8jrlwizzvhz0f0jd20n1-ghc-9.8.4/lib
Using Parsec parser
Configuring accelerate-1.3.0.0...
Flags chosen: bounds-checks=True, debug=False, ekg=False,
internal-checks=False, nofib=False, unsafe-checks=False
Dependency ansi-terminal: using ansi-terminal-1.1.2
Dependency base: using base-4.19.2.0
Dependency base-orphans: using base-orphans-0.9.3
Dependency bytestring: using bytestring-0.12.1.0
Dependency containers: using containers-0.6.8
Dependency cryptonite: using cryptonite-0.30
Dependency deepseq: using deepseq-1.5.1.0
Dependency directory: using directory-1.3.8.5
Dependency exceptions: using exceptions-0.10.7
Dependency filepath: using filepath-1.4.301.0
Dependency ghc-prim: using ghc-prim-0.11.0
Dependency half: using half-0.3.2
Dependency hashable: using hashable-1.4.7.0
Dependency hashtables: using hashtables-1.3.1
Dependency hedgehog: using hedgehog-1.5
Dependency lens: using lens-5.3.4
Dependency mtl: using mtl-2.3.1
Dependency prettyprinter: using prettyprinter-1.7.1
Dependency prettyprinter-ansi-terminal: using
prettyprinter-ansi-terminal-1.1.3
Dependency primitive: using primitive-0.9.1.0
Dependency tasty: using tasty-1.5.3
Dependency template-haskell: using template-haskell-2.21.0.0
Dependency terminal-size: using terminal-size-0.3.4
Dependency text: using text-2.1.1
Dependency transformers: using transformers-0.6.1.0
Dependency unique: using unique-0.0.1
Dependency unix: using unix-2.8.6.0
Dependency unordered-containers: using unordered-containers-0.2.20
Dependency vector: using vector-0.13.2.0
Dependency accelerate: using accelerate-1.3.0.0
Dependency base: using base-4.19.2.0
Dependency doctest: using doctest-0.22.6
Source component graph:
    component lib
    component test:doctest dependency lib
Configured component graph:
    component accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux
        include ansi-terminal-1.1.2-6hixZ17mRQ4jyZ0uJCDpq
        include base-4.19.2.0-inplace
        include base-orphans-0.9.3-HWdDyQJN738DD8pG05t1bW
        include bytestring-0.12.1.0-inplace
        include containers-0.6.8-inplace
        include cryptonite-0.30-3S8o1tgMM1FsRmFH6sIyh
        include deepseq-1.5.1.0-inplace
        include directory-1.3.8.5-inplace
        include exceptions-0.10.7-inplace
        include filepath-1.4.301.0-inplace
        include ghc-prim-0.11.0-inplace
        include half-0.3.2-L45KqVKDC7V85JvUPIQg6i
        include hashable-1.4.7.0-6DaeJ2mPpxbFoLu7hcS2LL
        include hashtables-1.3.1-1b3Lvk9j5OoLAsGTmWt5is
        include hedgehog-1.5-4TzWllMHFaJAJFK2hCKKSE
        include lens-5.3.4-CID1bRRZSB8CItHZ5qqmXA
        include mtl-2.3.1-inplace
        include prettyprinter-1.7.1-I94MfXjumGf17UEmgFob8y
        include prettyprinter-ansi-terminal-1.1.3-5TNBH7bJK0e68707nKG57S
        include primitive-0.9.1.0-FI4ablStFrKABDqEidp4iv
        include tasty-1.5.3-BHeXsl3AhLJFZnmAinIEHz
        include template-haskell-2.21.0.0-inplace
        include terminal-size-0.3.4-GW9QFNgubNOFxz7i3gsXEd
        include text-2.1.1-inplace
        include transformers-0.6.1.0-inplace
        include unique-0.0.1-1NernUGxEBmJVPMPML52WC
        include unix-2.8.6.0-inplace
        include unordered-containers-0.2.20-Az8fRGqzcjo6XsGc3nrOIh
        include vector-0.13.2.0-5lbOQiGGefPGeSwZm0Dy0P
    component accelerate-1.3.0.0-GtAzgkwBb4P71KR7NgrSIK-doctest
        include accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux
        include base-4.19.2.0-inplace
        include doctest-0.22.6-CYog0Llxbnc6AHMoDPR8GL
Linked component graph:
    unit accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux
        include ansi-terminal-1.1.2-6hixZ17mRQ4jyZ0uJCDpq
        include base-4.19.2.0-inplace
        include base-orphans-0.9.3-HWdDyQJN738DD8pG05t1bW
        include bytestring-0.12.1.0-inplace
        include containers-0.6.8-inplace
        include cryptonite-0.30-3S8o1tgMM1FsRmFH6sIyh
        include deepseq-1.5.1.0-inplace
        include directory-1.3.8.5-inplace
        include exceptions-0.10.7-inplace
        include filepath-1.4.301.0-inplace
        include ghc-prim-0.11.0-inplace
        include half-0.3.2-L45KqVKDC7V85JvUPIQg6i
        include hashable-1.4.7.0-6DaeJ2mPpxbFoLu7hcS2LL
        include hashtables-1.3.1-1b3Lvk9j5OoLAsGTmWt5is
        include hedgehog-1.5-4TzWllMHFaJAJFK2hCKKSE
        include lens-5.3.4-CID1bRRZSB8CItHZ5qqmXA
        include mtl-2.3.1-inplace
        include prettyprinter-1.7.1-I94MfXjumGf17UEmgFob8y
        include prettyprinter-ansi-terminal-1.1.3-5TNBH7bJK0e68707nKG57S
        include primitive-0.9.1.0-FI4ablStFrKABDqEidp4iv
        include tasty-1.5.3-BHeXsl3AhLJFZnmAinIEHz
        include template-haskell-2.21.0.0-inplace
        include terminal-size-0.3.4-GW9QFNgubNOFxz7i3gsXEd
        include text-2.1.1-inplace
        include transformers-0.6.1.0-inplace
        include unique-0.0.1-1NernUGxEBmJVPMPML52WC
        include unix-2.8.6.0-inplace
        include unordered-containers-0.2.20-Az8fRGqzcjo6XsGc3nrOIh
        include vector-0.13.2.0-5lbOQiGGefPGeSwZm0Dy0P
        Data.Array.Accelerate=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate,Data.Array.Accelerate.AST=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.AST,Data.Array.Accelerate.AST.Environment=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.AST.Environment,Data.Array.Accelerate.AST.Idx=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.AST.Idx,Data.Array.Accelerate.AST.LeftHandSide=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.AST.LeftHandSide,Data.Array.Accelerate.AST.Var=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.AST.Var,Data.Array.Accelerate.Analysis.Hash=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Analysis.Hash,Data.Array.Accelerate.Analysis.Match=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Analysis.Match,Data.Array.Accelerate.Array.Data=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Array.Data,Data.Array.Accelerate.Array.Remote=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Array.Remote,Data.Array.Accelerate.Array.Remote.Class=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Array.Remote.Class,Data.Array.Accelerate.Array.Remote.LRU=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Array.Remote.LRU,Data.Array.Accelerate.Array.Remote.Table=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Array.Remote.Table,Data.Array.Accelerate.Array.Unique=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Array.Unique,Data.Array.Accelerate.Async=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Async,Data.Array.Accelerate.Data.Bits=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Data.Bits,Data.Array.Accelerate.Data.Complex=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Data.Complex,Data.Array.Accelerate.Data.Either=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Data.Either,Data.Array.Accelerate.Data.Fold=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Data.Fold,Data.Array.Accelerate.Data.Functor=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Data.Functor,Data.Array.Accelerate.Data.Maybe=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Data.Maybe,Data.Array.Accelerate.Data.Monoid=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Data.Monoid,Data.Array.Accelerate.Data.Ratio=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Data.Ratio,Data.Array.Accelerate.Data.Semigroup=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Data.Semigroup,Data.Array.Accelerate.Debug=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Debug,Data.Array.Accelerate.Error=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Error,Data.Array.Accelerate.Interpreter=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Interpreter,Data.Array.Accelerate.Lifetime=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Lifetime,Data.Array.Accelerate.Pretty=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Pretty,Data.Array.Accelerate.Representation.Array=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Representation.Array,Data.Array.Accelerate.Representation.Elt=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Representation.Elt,Data.Array.Accelerate.Representation.Shape=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Representation.Shape,Data.Array.Accelerate.Representation.Slice=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Representation.Slice,Data.Array.Accelerate.Representation.Stencil=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Representation.Stencil,Data.Array.Accelerate.Representation.Tag=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Representation.Tag,Data.Array.Accelerate.Representation.Type=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Representation.Type,Data.Array.Accelerate.Representation.Vec=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Representation.Vec,Data.Array.Accelerate.Smart=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Smart,Data.Array.Accelerate.Sugar.Array=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Sugar.Array,Data.Array.Accelerate.Sugar.Elt=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Sugar.Elt,Data.Array.Accelerate.Sugar.Foreign=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Sugar.Foreign,Data.Array.Accelerate.Sugar.Shape=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Sugar.Shape,Data.Array.Accelerate.Sugar.Vec=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Sugar.Vec,Data.Array.Accelerate.Test.NoFib=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Test.NoFib,Data.Array.Accelerate.Test.Similar=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Test.Similar,Data.Array.Accelerate.Trafo=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Trafo,Data.Array.Accelerate.Trafo.Config=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Trafo.Config,Data.Array.Accelerate.Trafo.Delayed=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Trafo.Delayed,Data.Array.Accelerate.Trafo.Fusion=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Trafo.Fusion,Data.Array.Accelerate.Trafo.Sharing=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Trafo.Sharing,Data.Array.Accelerate.Trafo.Substitution=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Trafo.Substitution,Data.Array.Accelerate.Type=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Type,Data.Array.Accelerate.Unsafe=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Array.Accelerate.Unsafe,Data.BitSet=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.BitSet,Data.Primitive.Vec=accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux:Data.Primitive.Vec
    unit accelerate-1.3.0.0-GtAzgkwBb4P71KR7NgrSIK-doctest
        include accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux
        include base-4.19.2.0-inplace
        include doctest-0.22.6-CYog0Llxbnc6AHMoDPR8GL
Ready component graph:
    definite accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux
        depends ansi-terminal-1.1.2-6hixZ17mRQ4jyZ0uJCDpq
        depends base-4.19.2.0-inplace
        depends base-orphans-0.9.3-HWdDyQJN738DD8pG05t1bW
        depends bytestring-0.12.1.0-inplace
        depends containers-0.6.8-inplace
        depends cryptonite-0.30-3S8o1tgMM1FsRmFH6sIyh
        depends deepseq-1.5.1.0-inplace
        depends directory-1.3.8.5-inplace
        depends exceptions-0.10.7-inplace
        depends filepath-1.4.301.0-inplace
        depends ghc-prim-0.11.0-inplace
        depends half-0.3.2-L45KqVKDC7V85JvUPIQg6i
        depends hashable-1.4.7.0-6DaeJ2mPpxbFoLu7hcS2LL
        depends hashtables-1.3.1-1b3Lvk9j5OoLAsGTmWt5is
        depends hedgehog-1.5-4TzWllMHFaJAJFK2hCKKSE
        depends lens-5.3.4-CID1bRRZSB8CItHZ5qqmXA
        depends mtl-2.3.1-inplace
        depends prettyprinter-1.7.1-I94MfXjumGf17UEmgFob8y
        depends prettyprinter-ansi-terminal-1.1.3-5TNBH7bJK0e68707nKG57S
        depends primitive-0.9.1.0-FI4ablStFrKABDqEidp4iv
        depends tasty-1.5.3-BHeXsl3AhLJFZnmAinIEHz
        depends template-haskell-2.21.0.0-inplace
        depends terminal-size-0.3.4-GW9QFNgubNOFxz7i3gsXEd
        depends text-2.1.1-inplace
        depends transformers-0.6.1.0-inplace
        depends unique-0.0.1-1NernUGxEBmJVPMPML52WC
        depends unix-2.8.6.0-inplace
        depends unordered-containers-0.2.20-Az8fRGqzcjo6XsGc3nrOIh
        depends vector-0.13.2.0-5lbOQiGGefPGeSwZm0Dy0P
    definite accelerate-1.3.0.0-GtAzgkwBb4P71KR7NgrSIK-doctest
        depends accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux
        depends base-4.19.2.0-inplace
        depends doctest-0.22.6-CYog0Llxbnc6AHMoDPR8GL
Using Cabal-3.10.3.0 compiled by ghc-9.8
Using compiler: ghc-9.8.4
Using install prefix:
/nix/store/ww8kalsw4m4v1101lbbafa0v0s8kr4fq-accelerate-1.3.0.0
Executables installed in:
/nix/store/ww8kalsw4m4v1101lbbafa0v0s8kr4fq-accelerate-1.3.0.0/bin
Libraries installed in:
/nix/store/ww8kalsw4m4v1101lbbafa0v0s8kr4fq-accelerate-1.3.0.0/lib/ghc-9.8.4/lib/x86_64-linux-ghc-9.8.4/accelerate-1.3.0.0-G1dx3DyujdM4ezMXBj7hux
Dynamic Libraries installed in:
/nix/store/ww8kalsw4m4v1101lbbafa0v0s8kr4fq-accelerate-1.3.0.0/lib/ghc-9.8.4/lib/x86_64-linux-ghc-9.8.4
Private executables installed in:
/nix/store/ww8kalsw4m4v1101lbbafa0v0s8kr4fq-accelerate-1.3.0.0/libexec/x86_64-linux-ghc-9.8.4/accelerate-1.3.0.0
Data files installed in:
/nix/store/ww8kalsw4m4v1101lbbafa0v0s8kr4fq-accelerate-1.3.0.0/share/x86_64-linux-ghc-9.8.4/accelerate-1.3.0.0
Documentation installed in:
/nix/store/pzg9l8d552a338lwfw1zin8dlal4v7wk-accelerate-1.3.0.0-doc/share/doc/accelerate-1.3.0.0
Configuration files installed in:
/nix/store/ww8kalsw4m4v1101lbbafa0v0s8kr4fq-accelerate-1.3.0.0/etc
No alex found
Using ar found on system at:
/nix/store/i74bzbaq6i1bgy9frznv9n21b2z77nyd-binutils-wrapper-2.44/bin/ar
No c2hs found
No cpphs found
Using doctest version 0.22.6 found on system at:
/nix/store/8slwy76hm3w9gc5459fbmmi7dq2mz1vz-doctest-0.22.6/bin/doctest
Using gcc version 14.2.1 given by user at:
/nix/store/f0m6caffiykyvsjim9376a3hx2yj2ghj-gcc-wrapper-14.2.1.20250322/bin/gcc
Using ghc version 9.8.4 found on system at:
/nix/store/8a6405kw4psc8jrlwizzvhz0f0jd20n1-ghc-9.8.4/bin/ghc
Using ghc-pkg version 9.8.4 found on system at:
/nix/store/8a6405kw4psc8jrlwizzvhz0f0jd20n1-ghc-9.8.4/bin/ghc-pkg-9.8.4
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.30.0 found on system at:
/nix/store/8a6405kw4psc8jrlwizzvhz0f0jd20n1-ghc-9.8.4/bin/haddock-ghc-9.8.4
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.69 found on system at:
/nix/store/8a6405kw4psc8jrlwizzvhz0f0jd20n1-ghc-9.8.4/bin/hpc-ghc-9.8.4
Using hsc2hs version 0.68.10 found on system at:
/nix/store/8a6405kw4psc8jrlwizzvhz0f0jd20n1-ghc-9.8.4/bin/hsc2hs-ghc-9.8.4
Using hscolour version 1.25 found on system at:
/nix/store/0ivdihypvxs8mg2n88mds5hsl2i9w71h-hscolour-1.25/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/i74bzbaq6i1bgy9frznv9n21b2z77nyd-binutils-wrapper-2.44/bin/ld.gold
No pkg-config found
Using runghc version 9.8.4 found on system at:
/nix/store/8a6405kw4psc8jrlwizzvhz0f0jd20n1-ghc-9.8.4/bin/runghc-9.8.4
Using strip version 2.44 found on system at:
/nix/store/f0m6caffiykyvsjim9376a3hx2yj2ghj-gcc-wrapper-14.2.1.20250322/bin/strip
Using tar found on system at:
/nix/store/x0yrczlkrid080mrgw4xrcq5r903djnf-gnutar-1.35/bin/tar
No uhc found
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Preprocessing library for accelerate-1.3.0.0..
Building library for accelerate-1.3.0.0..

src/Data/Array/Accelerate/Orphans.hs:4:14: warning: [GHC-53692] [-Wdeprecated-flags]
    -XTypeInType is deprecated: use -XDataKinds and -XPolyKinds instead
  |
4 | {-# LANGUAGE TypeInType                 #-}
  |              ^^^^^^^^^^
[  1 of 104] Compiling Data.Array.Accelerate.AST.Idx ( src/Data/Array/Accelerate/AST/Idx.hs, dist/build/Data/Array/Accelerate/AST/Idx.o, dist/build/Data/Array/Accelerate/AST/Idx.dyn_o )

src/Data/Array/Accelerate/AST/Idx.hs:42:24: error: [GHC-83865]
    • Couldn't match type: Code m0 (Idx (env0, t0) t0)
                     with: Q (TExp (Idx (env2, t) t))
      Expected: Q (TExp (Idx env t))
        Actual: Code m0 (Idx (env0, t0) t0)
    • In the Template Haskell quotation [|| ZeroIdx ||]
      In the expression: [|| ZeroIdx ||]
      In an equation for ‘liftIdx’: liftIdx ZeroIdx = [|| ZeroIdx ||]
    • Relevant bindings include
        liftIdx :: Idx env t -> Q (TExp (Idx env t))
          (bound at src/Data/Array/Accelerate/AST/Idx.hs:42:1)
   |
42 | liftIdx ZeroIdx      = [|| ZeroIdx ||]
   |                        ^^^^^^^^^^^^^^^

src/Data/Array/Accelerate/AST/Idx.hs:43:24: error: [GHC-83865]
    • Couldn't match type: Code m1 (Idx (env1, s0) t1)
                     with: Q (TExp (Idx (env2, s) t))
      Expected: Q (TExp (Idx env t))
        Actual: Code m1 (Idx (env1, s0) t1)
    • In the Template Haskell quotation [|| SuccIdx $$(liftIdx ix) ||]
      In the expression: [|| SuccIdx $$(liftIdx ix) ||]
      In an equation for ‘liftIdx’:
          liftIdx (SuccIdx ix) = [|| SuccIdx $$(liftIdx ix) ||]
    • Relevant bindings include
        ix :: Idx env2 t
          (bound at src/Data/Array/Accelerate/AST/Idx.hs:43:18)
        liftIdx :: Idx env t -> Q (TExp (Idx env t))
          (bound at src/Data/Array/Accelerate/AST/Idx.hs:42:1)
   |
43 | liftIdx (SuccIdx ix) = [|| SuccIdx $$(liftIdx ix) ||]
   |                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

src/Data/Array/Accelerate/AST/Idx.hs:43:39: error: [GHC-83865]
    • Couldn't match expected type: Code m1 (Idx env1 t1)
                  with actual type: Q (TExp (Idx env2 t))
    • In the expression: liftIdx ix
      In the Template Haskell splice $$(liftIdx ix)
      In the first argument of ‘SuccIdx’, namely ‘$$(liftIdx ix)’
    • Relevant bindings include
        ix :: Idx env2 t
          (bound at src/Data/Array/Accelerate/AST/Idx.hs:43:18)
        liftIdx :: Idx env t -> Q (TExp (Idx env t))
          (bound at src/Data/Array/Accelerate/AST/Idx.hs:42:1)
   |
43 | liftIdx (SuccIdx ix) = [|| SuccIdx $$(liftIdx ix) ||]
   |                                       ^^^^^^^^^^
[  2 of 104] Compiling Data.Array.Accelerate.Analysis.Hash.TH ( src/Data/Array/Accelerate/Analysis/Hash/TH.hs, dist/build/Data/Array/Accelerate/Analysis/Hash/TH.o, dist/build/Data/Array/Accelerate/Analysis/Hash/TH.dyn_o )
[  3 of 104] Compiling Data.Array.Accelerate.Async ( src/Data/Array/Accelerate/Async.hs, dist/build/Data/Array/Accelerate/Async.o, dist/build/Data/Array/Accelerate/Async.dyn_o )

src/Data/Array/Accelerate/Async.hs:95:14: error: [GHC-83865]
    • Couldn't match expected type: State# RealWorld
                                    -> (# State# RealWorld, a1 #)
                  with actual type: IO ()
    • In the first argument of ‘fork#’, namely ‘action’
      In the expression: fork# action s
      In the expression:
        case fork# action s of (# s', tid #) -> (# s', ThreadId tid #)
   |
95 |   case fork# action s of
   |              ^^^^^^

src/Data/Array/Accelerate/Async.hs:101:20: error: [GHC-83865]
    • Couldn't match expected type: State# RealWorld
                                    -> (# State# RealWorld, a0 #)
                  with actual type: IO ()
    • In the second argument of ‘forkOn#’, namely ‘action’
      In the expression: forkOn# cpu action s
      In the expression:
        case forkOn# cpu action s of
          (# s', tid #) -> (# s', ThreadId tid #)
    |
101 |   case forkOn# cpu action s of
    |                    ^^^^^^
[  4 of 104] Compiling Data.Array.Accelerate.Debug.Clock ( src/Data/Array/Accelerate/Debug/Clock.hs, dist/build/Data/Array/Accelerate/Debug/Clock.o, dist/build/Data/Array/Accelerate/Debug/Clock.dyn_o )
[  5 of 104] Compiling Data.Array.Accelerate.Debug.Flags ( src/Data/Array/Accelerate/Debug/Flags.hs, dist/build/Data/Array/Accelerate/Debug/Flags.o, dist/build/Data/Array/Accelerate/Debug/Flags.dyn_o )
[  6 of 104] Compiling Data.Array.Accelerate.Debug.Trace ( src/Data/Array/Accelerate/Debug/Trace.hs, dist/build/Data/Array/Accelerate/Debug/Trace.o, dist/build/Data/Array/Accelerate/Debug/Trace.dyn_o )
[  7 of 104] Compiling Data.Array.Accelerate.Debug.Timed ( src/Data/Array/Accelerate/Debug/Timed.hs, dist/build/Data/Array/Accelerate/Debug/Timed.o, dist/build/Data/Array/Accelerate/Debug/Timed.dyn_o )
[  8 of 104] Compiling Data.Array.Accelerate.Debug.Stats ( src/Data/Array/Accelerate/Debug/Stats.hs, dist/build/Data/Array/Accelerate/Debug/Stats.o, dist/build/Data/Array/Accelerate/Debug/Stats.dyn_o )

src/Data/Array/Accelerate/Debug/Stats.hs:34:1: warning: [GHC-15328] [-Wdeprecations]
    Module ‘Data.Text.Prettyprint.Doc’ is deprecated:
      "Use \"Prettyprinter\" instead."
   |
34 | import Data.Text.Prettyprint.Doc                          hiding ( annotate, Doc )
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

src/Data/Array/Accelerate/Debug/Stats.hs:36:1: warning: [GHC-15328] [-Wdeprecations]
    Module ‘Data.Text.Prettyprint.Doc.Render.String’ is deprecated:
      "Use \"Prettyprinter.Render.String\" instead."
   |
36 | import Data.Text.Prettyprint.Doc.Render.String
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

src/Data/Array/Accelerate/Debug/Stats.hs:39:1: warning: [GHC-15328] [-Wdeprecations]
    Module ‘Data.Text.Prettyprint.Doc’ is deprecated:
      "Use \"Prettyprinter\" instead."
   |
39 | import qualified Data.Text.Prettyprint.Doc                as Pretty
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

src/Data/Array/Accelerate/Debug/Stats.hs:202:34: warning: [GHC-63394] [-Wx-partial]
    In the use of ‘head’
    (imported from Prelude, but defined in GHC.List):
    "This is a partial function, it throws an error on empty lists. Use pattern matching or Data.List.uncons instead. Consider refactoring to use Data.List.NonEmpty."
    |
202 |     groupName  = tickToStr (fst (head grp))
    |                                  ^^^^
[  9 of 104] Compiling Data.Array.Accelerate.Error ( src/Data/Array/Accelerate/Error.hs, dist/build/Data/Array/Accelerate/Error.o, dist/build/Data/Array/Accelerate/Error.dyn_o )
[ 10 of 104] Compiling Data.Array.Accelerate.Lifetime ( src/Data/Array/Accelerate/Lifetime.hs, dist/build/Data/Array/Accelerate/Lifetime.o, dist/build/Data/Array/Accelerate/Lifetime.dyn_o )
[ 11 of 104] Compiling Data.Array.Accelerate.Array.Unique ( src/Data/Array/Accelerate/Array/Unique.hs, dist/build/Data/Array/Accelerate/Array/Unique.o, dist/build/Data/Array/Accelerate/Array/Unique.dyn_o )

src/Data/Array/Accelerate/Array/Unique.hs:133:3: error: [GHC-83865]
    • Couldn't match type: UniqueArray e0
                     with: TExp (UniqueArray a)
      Expected: Q (TExp (UniqueArray a))
        Actual: Code m0 (UniqueArray e0)
    • In the Template Haskell quotation
        [|| unsafePerformIO
              $ do fp <- newForeignPtr_
                           $$(unsafeTExpCoerce
                                [| Ptr $(litE (StringPrimL bytes)) |]
                                pending(rn) [<spn, litE (StringPrimL bytes)>])
                   ua' <- newUniqueArray (castForeignPtr fp)
                   return ua' ||]
      In a stmt of a 'do' block:
        [|| unsafePerformIO
              $ do fp <- newForeignPtr_
                           $$(unsafeTExpCoerce
                                [| Ptr ... |]
                                pending(rn) [<spn, litE (StringPrimL bytes)>])
                   ua' <- newUniqueArray (castForeignPtr fp)
                   return ua' ||]
      In the expression:
        do bytes <- runIO
                      $ peekArray
                          (sizeOf (undefined :: a) * sz)
                          (castPtr (unsafeUniqueArrayPtr ua) :: Ptr Word8)
           [|| unsafePerformIO
                 $ do fp <- newForeignPtr_ ...
                      .... ||]
    • Relevant bindings include
        ua :: UniqueArray a
          (bound at src/Data/Array/Accelerate/Array/Unique.hs:131:20)
        liftUniqueArray :: Int -> UniqueArray a -> Q (TExp (UniqueArray a))
          (bound at src/Data/Array/Accelerate/Array/Unique.hs:131:1)
    |
133 |   [|| unsafePerformIO $ do
    |   ^^^^^^^^^^^^^^^^^^^^^^^^...

src/Data/Array/Accelerate/Array/Unique.hs:134:34: error: [GHC-83865]
    • Couldn't match type: TExp a0
                     with: Ptr a1
      Expected: Code m0 (Ptr a1)
        Actual: Code m0 (TExp a0)
    • In the expression:
        unsafeTExpCoerce
          [| Ptr $(litE (StringPrimL bytes)) |]
          pending(rn) [<spn, litE (StringPrimL bytes)>]
      In the Template Haskell splice
        $$(unsafeTExpCoerce
             [| Ptr $(litE (StringPrimL bytes)) |]
             pending(rn) [<spn, litE (StringPrimL bytes)>])
      In the first argument of ‘newForeignPtr_’, namely
        ‘$$(unsafeTExpCoerce
              [| Ptr $(litE (StringPrimL bytes)) |]
              pending(rn) [<spn, litE (StringPrimL bytes)>])’
    |
134 |        fp  <- newForeignPtr_ $$( unsafeTExpCoerce [| Ptr $(litE (StringPrimL bytes)) |] )
    |                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[ 12 of 104] Compiling Data.Array.Accelerate.Orphans ( src/Data/Array/Accelerate/Orphans.hs, dist/build/Data/Array/Accelerate/Orphans.o, dist/build/Data/Array/Accelerate/Orphans.dyn_o )

src/Data/Array/Accelerate/Orphans.hs:34:1: error: [GHC-59692]
    Duplicate instance declarations:
      instance Generic (a, b, c, d, e, f, g, h)
        -- Defined at src/Data/Array/Accelerate/Orphans.hs:34:1
      instance Generic (a, b, c, d, e, f, g, h)
        -- Defined in ‘GHC.Generics’
   |
34 | deriving instance Generic (a, b, c, d, e, f, g, h)
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

src/Data/Array/Accelerate/Orphans.hs:35:1: error: [GHC-59692]
    Duplicate instance declarations:
      instance Generic (a, b, c, d, e, f, g, h, i)
        -- Defined at src/Data/Array/Accelerate/Orphans.hs:35:1
      instance Generic (a, b, c, d, e, f, g, h, i)
        -- Defined in ‘GHC.Generics’
   |
35 | deriving instance Generic (a, b, c, d, e, f, g, h, i)
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

src/Data/Array/Accelerate/Orphans.hs:36:1: error: [GHC-59692]
    Duplicate instance declarations:
      instance Generic (a, b, c, d, e, f, g, h, i, j)
        -- Defined at src/Data/Array/Accelerate/Orphans.hs:36:1
      instance Generic (a, b, c, d, e, f, g, h, i, j)
        -- Defined in ‘GHC.Generics’
   |
36 | deriving instance Generic (a, b, c, d, e, f, g, h, i, j)
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

src/Data/Array/Accelerate/Orphans.hs:37:1: error: [GHC-59692]
    Duplicate instance declarations:
      instance Generic (a, b, c, d, e, f, g, h, i, j, k)
        -- Defined at src/Data/Array/Accelerate/Orphans.hs:37:1
      instance Generic (a, b, c, d, e, f, g, h, i, j, k)
        -- Defined in ‘GHC.Generics’
   |
37 | deriving instance Generic (a, b, c, d, e, f, g, h, i, j, k)
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

src/Data/Array/Accelerate/Orphans.hs:38:1: error: [GHC-59692]
    Duplicate instance declarations:
      instance Generic (a, b, c, d, e, f, g, h, i, j, k, l)
        -- Defined at src/Data/Array/Accelerate/Orphans.hs:38:1
      instance Generic (a, b, c, d, e, f, g, h, i, j, k, l)
        -- Defined in ‘GHC.Generics’
   |
38 | deriving instance Generic (a, b, c, d, e, f, g, h, i, j, k, l)
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

src/Data/Array/Accelerate/Orphans.hs:39:1: error: [GHC-59692]
    Duplicate instance declarations:
      instance Generic (a, b, c, d, e, f, g, h, i, j, k, l, m)
        -- Defined at src/Data/Array/Accelerate/Orphans.hs:39:1
      instance Generic (a, b, c, d, e, f, g, h, i, j, k, l, m)
        -- Defined in ‘GHC.Generics’
   |
39 | deriving instance Generic (a, b, c, d, e, f, g, h, i, j, k, l, m)
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

src/Data/Array/Accelerate/Orphans.hs:40:1: error: [GHC-59692]
    Duplicate instance declarations:
      instance Generic (a, b, c, d, e, f, g, h, i, j, k, l, m, n)
        -- Defined at src/Data/Array/Accelerate/Orphans.hs:40:1
      instance Generic (a, b, c, d, e, f, g, h, i, j, k, l, m, n)
        -- Defined in ‘GHC.Generics’
   |
40 | deriving instance Generic (a, b, c, d, e, f, g, h, i, j, k, l, m, n)
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

src/Data/Array/Accelerate/Orphans.hs:41:1: error: [GHC-59692]
    Duplicate instance declarations:
      instance Generic (a, b, c, d, e, f, g, h, i, j, k, l, m, n, o)
        -- Defined at src/Data/Array/Accelerate/Orphans.hs:41:1
      instance Generic (a, b, c, d, e, f, g, h, i, j, k, l, m, n, o)
        -- Defined in ‘GHC.Generics’
   |
41 | deriving instance Generic (a, b, c, d, e, f, g, h, i, j, k, l, m, n, o)
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[ 13 of 104] Compiling Data.Array.Accelerate.Sugar.Foreign ( src/Data/Array/Accelerate/Sugar/Foreign.hs, dist/build/Data/Array/Accelerate/Sugar/Foreign.o, dist/build/Data/Array/Accelerate/Sugar/Foreign.dyn_o )
[ 14 of 104] Compiling Data.Array.Accelerate.Test.NoFib.Config ( src/Data/Array/Accelerate/Test/NoFib/Config.hs, dist/build/Data/Array/Accelerate/Test/NoFib/Config.o, dist/build/Data/Array/Accelerate/Test/NoFib/Config.dyn_o )
[ 15 of 104] Compiling Data.Atomic      ( src/Data/Atomic.hs, dist/build/Data/Atomic.o, dist/build/Data/Atomic.dyn_o )
[ 16 of 104] Compiling Data.Array.Accelerate.Debug.Monitoring ( src/Data/Array/Accelerate/Debug/Monitoring.hs, dist/build/Data/Array/Accelerate/Debug/Monitoring.o, dist/build/Data/Array/Accelerate/Debug/Monitoring.dyn_o )
[ 17 of 104] Compiling Data.BitSet      ( src/Data/BitSet.hs, dist/build/Data/BitSet.o, dist/build/Data/BitSet.dyn_o )
[ 18 of 104] Compiling Data.Array.Accelerate.Trafo.Config ( src/Data/Array/Accelerate/Trafo/Config.hs, dist/build/Data/Array/Accelerate/Trafo/Config.o, dist/build/Data/Array/Accelerate/Trafo/Config.dyn_o )
[ 19 of 104] Compiling Data.Primitive.Vec ( src/Data/Primitive/Vec.hs, dist/build/Data/Primitive/Vec.o, dist/build/Data/Primitive/Vec.dyn_o )

src/Data/Primitive/Vec.hs:42:1: warning: [GHC-15328] [-Wdeprecations]
    Module ‘Data.Text.Prettyprint.Doc’ is deprecated:
      "Use \"Prettyprinter\" instead."
   |
42 | import Data.Text.Prettyprint.Doc
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[ 40 of 104] Compiling Language.Haskell.TH.Extra ( src/Language/Haskell/TH/Extra.hs, dist/build/Language/Haskell/TH/Extra.o, dist/build/Language/Haskell/TH/Extra.dyn_o )

src/Language/Haskell/TH/Extra.hs:33:18: error: [GHC-83865]
    • Expecting one more argument to ‘TyVarBndr’
      Expected a type, but ‘TyVarBndr’ has kind ‘* -> *’
    • In the type signature: tyVarBndrName :: TyVarBndr -> Name
   |
33 | tyVarBndrName :: TyVarBndr -> Name
   |                  ^^^^^^^^^
```
