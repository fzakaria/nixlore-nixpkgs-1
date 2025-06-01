From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] haskellPackages: remove unneeded jailbreaks
Date: Sun, 01 Jun 2025 21:38:32 +0000
Message-ID: <413046.patch.bfd42933b2f3@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046/commits/bfd42933b2f38c35855c5ddb9df521510a3859be
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 30 ++-----------------
 .../configuration-ghc-9.10.x.nix              | 14 ++-------
 .../configuration-ghc-9.12.x.nix              | 13 +-------
 3 files changed, 6 insertions(+), 51 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e8f0c604ccb6..7c62c9880e52 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -237,14 +237,8 @@ with haskellLib;
     ];
   }) super.vector;
 
-  # Too strict bounds on base
-  # https://github.com/lspitzner/butcher/issues/7#issuecomment-1681394943
-  butcher = doJailbreak super.butcher;
   # https://github.com/lspitzner/data-tree-print/issues/4
   data-tree-print = doJailbreak super.data-tree-print;
-  # … and template-haskell.
-  # https://github.com/lspitzner/czipwith/issues/5
-  czipwith = doJailbreak super.czipwith;
 
   # jacinda needs latest version of alex and happy
   jacinda = super.jacinda.override {
@@ -1250,7 +1244,6 @@ with haskellLib;
 
   # 2025-02-10: Too strict bounds on text < 2.1
   digestive-functors-blaze = doJailbreak super.digestive-functors-blaze;
-  digestive-functors = doJailbreak super.digestive-functors;
 
   # Wrap the generated binaries to include their run-time dependencies in
   # $PATH. Also, cryptol needs a version of sbl that's newer than what we have
@@ -1732,9 +1725,6 @@ with haskellLib;
     })
   ] (doJailbreak super.Spock-core);
 
-  # https://github.com/strake/filtrable.hs/issues/6
-  filtrable = doJailbreak super.filtrable;
-
   hcoord = overrideCabal (drv: {
     # Remove when https://github.com/danfran/hcoord/pull/8 is merged.
     patches = [
@@ -2176,9 +2166,6 @@ with haskellLib;
     testFlags = [ "-j1" ];
   } super.libarchive;
 
-  # 2025-02-11: Too strict bounds on doclayout < 0.5
-  table-layout = doJailbreak super.table-layout;
-
   # https://github.com/plow-technologies/hspec-golden-aeson/issues/17
   hspec-golden-aeson = dontCheck super.hspec-golden-aeson;
 
@@ -2357,9 +2344,6 @@ with haskellLib;
   # 2025-02-11: Too strict bounds on hedgehog < 1.5, hspec-hedgehog < 0.2
   validation-selective = doJailbreak super.validation-selective;
 
-  # 2025-02-11: strict upper bounds on base < 4.18
-  shower = doJailbreak super.shower;
-
   # Test suite isn't supposed to succeed yet, apparently…
   # https://github.com/andrewufrank/uniform-error/blob/f40629ad119e90f8dae85e65e93d7eb149bddd53/test/Uniform/Error_test.hs#L124
   # https://github.com/andrewufrank/uniform-error/issues/2
@@ -2824,10 +2808,6 @@ with haskellLib;
   # Too strict bounds on base
   kewar = doJailbreak super.kewar;
 
-  # Too strict bounds on aeson and text
-  # https://github.com/finn-no/unleash-client-haskell/issues/14
-  unleash-client-haskell = doJailbreak super.unleash-client-haskell;
-
   # Tests rely on (missing) submodule
   unleash-client-haskell-core = dontCheck super.unleash-client-haskell-core;
 
@@ -2926,10 +2906,8 @@ with haskellLib;
     doJailbreak
   ];
 
-  testcontainers = lib.pipe super.testcontainers [
-    dontCheck # Tests require docker
-    doJailbreak # https://github.com/testcontainers/testcontainers-hs/pull/58
-  ];
+  # Tests require docker
+  testcontainers = dontCheck super.testcontainers;
 
   # https://bitbucket.org/echo_rm/hailgun/pull-requests/27
   hailgun = appendPatches [
@@ -3166,10 +3144,6 @@ with haskellLib;
   # 2025-04-13: jailbreak to allow bytestring >= 0.12, text >= 2.1
   ktx-codec = warnAfterVersion "0.0.2.1" (doJailbreak super.ktx-codec);
 
-  # 2025-04-23: jailbreak to allow text >= 2.1
-  # https://github.com/wereHamster/haskell-css-syntax/issues/8
-  css-syntax = doJailbreak super.css-syntax;
-
   # 2025-04-13: jailbreak to allow template-haskell >= 2.17
   sr-extra = warnAfterVersion "1.88" (
     overrideCabal (drv: {
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index 066f28e28126..851d164099eb 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -76,8 +76,8 @@ in
   extensions = doJailbreak (doDistribute self.extensions_0_1_0_2);
   fourmolu = doDistribute self.fourmolu_0_16_0_0;
   # https://github.com/digital-asset/ghc-lib/issues/600
-  ghc-lib = doDistribute (doJailbreak self.ghc-lib_9_10_2_20250515);
-  ghc-lib-parser = doDistribute (doJailbreak self.ghc-lib-parser_9_10_2_20250515);
+  ghc-lib = doDistribute self.ghc-lib_9_10_2_20250515;
+  ghc-lib-parser = doDistribute self.ghc-lib-parser_9_10_2_20250515;
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_10_0_0;
   htree = doDistribute self.htree_0_2_0_0;
   ormolu = doDistribute self.ormolu_0_7_7_0;
@@ -96,7 +96,6 @@ in
   #
   # Jailbreaks
   #
-  base64 = doJailbreak super.base64; # base <4.20
   # 2025-04-09: base <4.20, containers <0.7, filepath <1.5, Cabal-syntax <3.11
   cabal-install-parsers =
     assert super.cabal-install-parsers.version == "0.6.1.1";
@@ -106,15 +105,8 @@ in
   haddock-library =
     assert super.haddock-library.version == "1.11.0";
     doJailbreak super.haddock-library;
-  spdx = doJailbreak super.spdx; # Cabal-syntax < 3.13
-  tasty-coverage = doJailbreak super.tasty-coverage; # base <4.20, filepath <1.5
-  tree-diff = doJailbreak super.tree-diff; # base <4.20
+  large-generics = doJailbreak super.large-generics; # base <4.20
   tree-sitter = doJailbreak super.tree-sitter; # containers <0.7, filepath <1.5
-  time-compat = doJailbreak super.time-compat; # base <4.20
-  # https://github.com/haskell-party/feed/issues/73
-  feed = doJailbreak super.feed; # base
-
-  bitvec = doJailbreak super.bitvec; # primitive <0.9
 
   hashable_1_5_0_0 = doJailbreak super.hashable_1_5_0_0; # relax bounds for QuickCheck, tasty, and tasty-quickcheck
 
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 1e4211495c1b..705b4261058f 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -95,14 +95,7 @@ with haskellLib;
   # Jailbreaks
   #
 
-  lucid = doJailbreak super.lucid; # base <4.21
-  extensions_0_1_0_3 = doJailbreak super.extensions_0_1_0_3; # hedgehog >=1.0 && <1.5, hspec-hedgehog >=0.0.1 && <0.2
-  # https://github.com/haskell-party/feed/issues/73
-  feed = doJailbreak super.feed; # base, time
-  hie-compat = doJailbreak super.hie-compat; # base <4.21
-  hiedb = doJailbreak super.hiedb; # base >=4.12 && <4.21, ghc >=8.6 && <9.11
-  ed25519 = doJailbreak super.ed25519; # https://github.com/thoughtpolice/hs-ed25519/issues/39
-  ghc-trace-events = doJailbreak super.ghc-trace-events; # base <4.21
+  large-generics = doJailbreak super.large-generics; # base <4.20
   time-compat_1_9_8 = doJailbreak super.time-compat_1_9_8; # too strict lower bound on QuickCheck
   cpphs = overrideCabal (drv: {
     # jail break manually the conditional dependencies
@@ -111,10 +104,7 @@ with haskellLib;
     '';
   }) super.cpphs;
   vector = doJailbreak super.vector; # doctest >=0.15 && <0.24
-  binary-instances = doJailbreak super.binary-instances; # base >=4.6.0.1 && <4.21, tagged >=0.8.8 && <0.8.9
   cabal-install-parsers = doJailbreak super.cabal-install-parsers; # base, Cabal-syntax, etc.
-  http-api-data = doJailbreak super.http-api-data; # base < 4.21
-  servant = doJailbreak super.servant; # base < 4.21
   ghc-exactprint_1_12_0_0 = addBuildDepends [
     # somehow buildDepends was missing
     self.Diff
@@ -124,7 +114,6 @@ with haskellLib;
     self.syb
     self.HUnit
   ] super.ghc-exactprint_1_12_0_0;
-  co-log-core = doJailbreak super.co-log-core; # doctest >=0.16.0 && <0.24
 
   #
   # Test suite issues
