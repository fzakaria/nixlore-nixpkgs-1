From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] haskellPackages: remove all references to removed versioned attrs
Date: Sun, 05 Jan 2025 17:20:19 +0000
Message-ID: <371195.patch.168b24307d40@nixpkgs.nixlore.dev>
In-Reply-To: <371195@nixpkgs.nixlore.dev>
References: <371195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371195/commits/168b24307d403833360e6d43db109cd2bc704167
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bump to Stackage LTS 23 has removed these attributes because they
are the default version now (I've verified this manually). With this,
haskellPackages (haskell.packages.ghc98 only) evaluates successfully to
the satisfaction of nix-env(1).

WARNING: Builds where not tested, some of the removals may have broken
something. Also new eval failures of previously working attributes due
to (new) dependencies that are marked as broken were note addressed.
---
 .../haskell-modules/configuration-common.nix  | 58 +------------------
 .../configuration-ghc-9.8.x.nix               | 27 ---------
 .../haskell-modules/configuration-nix.nix     |  3 +-
 3 files changed, 4 insertions(+), 84 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5b28b2ab0d6a..52470023c308 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -33,22 +33,13 @@ self: super: {
     Cabal-syntax = self.Cabal-syntax_3_14_1_0;
   });
 
-  # hackage-security == 0.6.2.6 has a wider support range in theory, but it only
-  # makes sense to use the non Stackage version if we want to use Cabal* >= 3.14
-  hackage-security_0_6_2_6 = super.hackage-security_0_6_2_6.override {
-    Cabal = self.Cabal_3_14_1_1;
-    Cabal-syntax = self.Cabal-syntax_3_14_1_0;
-  };
-
   # cabal-install needs most recent versions of Cabal and Cabal-syntax,
   # so we need to put some extra work for non-latest GHCs
   inherit (
     let
       # !!! Use cself/csuper inside for the actual overrides
       cabalInstallOverlay = cself: csuper:
-        {
-          hackage-security = self.hackage-security_0_6_2_6;
-        } // lib.optionalAttrs (lib.versionOlder self.ghc.version "9.12") {
+        lib.optionalAttrs (lib.versionOlder self.ghc.version "9.12") {
           Cabal = cself.Cabal_3_14_1_1;
           Cabal-syntax = cself.Cabal-syntax_3_14_1_0;
         };
@@ -168,7 +159,6 @@ self: super: {
 
   # jacinda needs latest version of alex and happy
   jacinda = super.jacinda.override {
-    alex = self.alex_3_5_1_0;
     happy = self.happy_2_1_3;
   };
 
@@ -524,7 +514,6 @@ self: super: {
   }) (lib.pipe
         (super.cachix.override {
           nix = self.hercules-ci-cnix-store.nixPackage;
-          hnix-store-core = self.hnix-store-core_0_8_0_0;
         })
         [
          (addBuildTool self.hercules-ci-cnix-store.nixPackage)
@@ -645,9 +634,6 @@ self: super: {
   # https://github.com/haskell-nix/hnix-store/issues/180
   hnix-store-core_0_6_1_0 = doJailbreak super.hnix-store-core_0_6_1_0;
 
-  # 2024-09-27: dependent-sum-template pinned to 0.1.1.1, however 0.2.0.1+ required
-  hnix-store-core_0_8_0_0 = super.hnix-store-core_0_8_0_0.override { dependent-sum-template = self.dependent-sum-template_0_2_0_1; };
-
   # 2023-12-11: Needs older core
   hnix-store-remote = super.hnix-store-remote.override { hnix-store-core = self.hnix-store-core_0_6_1_0; };
 
@@ -1300,18 +1286,6 @@ self: super: {
     '';
   }) super.hpack;
 
-  stack = super.stack.overrideScope (lself: lsuper: {
-    # stack-3.1.1 requires the latest versions of these libraries
-    tar = lself.tar_0_6_3_0;
-
-    # Upstream stack-3.1.1 is compiled with hpack-0.37.0, and we make sure to
-    # keep the same hpack version in Nixpkgs.
-    hpack = lself.hpack_0_37_0;
-
-    # stack-3.1.1 requires >= 0.10
-    pantry = lself.pantry_0_10_0;
-  });
-
   # hslua has tests that break when using musl.
   # https://github.com/hslua/hslua/issues/106
   hslua-core = if pkgs.stdenv.hostPlatform.isMusl then dontCheck super.hslua-core else super.hslua-core;
@@ -1496,11 +1470,6 @@ self: super: {
     '';
   }) super.hledger-flow;
 
-  # xmonad-contrib >= 0.18.1 for latest XMonad
-  xmonad-contrib_0_18_1 = super.xmonad-contrib_0_18_1.override {
-    xmonad = self.xmonad_0_18_0;
-  };
-
   # Chart-tests needs and compiles some modules from Chart itself
   Chart-tests = overrideCabal (old: {
     # https://github.com/timbod7/haskell-chart/issues/233
@@ -2451,13 +2420,6 @@ self: super: {
   # 2023-07-18: https://github.com/srid/ema/issues/156
   ema = doJailbreak super.ema;
 
-  glirc = super.glirc.override {
-    vty = self.vty_6_2;
-    vty-unix = super.vty-unix.override {
-      vty = self.vty_6_2;
-    };
-  };
-
   # Too strict bounds on text and tls
   # https://github.com/barrucadu/irc-conduit/issues/54
   # Use crypton-connection instead of connection
@@ -2847,11 +2809,6 @@ self: super: {
   # Too strict bounds on mtl, servant and servant-client
   unleash-client-haskell = doJailbreak super.unleash-client-haskell;
 
-  # Requires a newer zlib version than stackage provides
-  futhark = super.futhark.override {
-    zlib = self.zlib_0_7_1_0;
-  };
-
   # Tests rely on (missing) submodule
   unleash-client-haskell-core = dontCheck super.unleash-client-haskell-core;
 
@@ -2922,9 +2879,7 @@ self: super: {
   # https://github.com/isovector/type-errors/issues/9
   type-errors = dontCheck super.type-errors;
 
-  lzma = doJailbreak (super.lzma.overrideScope (self: super: {
-    tasty = super.tasty_1_5_2;
-  }));
+  lzma = doJailbreak super.lzma;
 
   # Fixes build on some platforms: https://github.com/obsidiansystems/commutative-semigroups/pull/18
   commutative-semigroups = appendPatch (fetchpatch {
@@ -2972,14 +2927,7 @@ self: super: {
       substituteInPlace src/Feedback/Loop/OptParse.hs \
         --replace-fail '(uncurry loopConfigLine)' '(pure . uncurry loopConfigLine)'
     '';
-  }) (doDistribute (super.feedback.overrideScope (self: super: {
-    # 2024-08-09: The stackage versions of safe-coloured-text* are old and broken
-    safe-coloured-text = unmarkBroken self.safe-coloured-text_0_3_0_2;
-    safe-coloured-text-gen = unmarkBroken self.safe-coloured-text-gen_0_0_0_3;
-    safe-coloured-text-layout = unmarkBroken self.safe-coloured-text-layout_0_2_0_1;
-    safe-coloured-text-layout-gen = unmarkBroken self.safe-coloured-text-layout-gen_0_0_0_1;
-    safe-coloured-text-terminfo = unmarkBroken self.safe-coloured-text-terminfo_0_3_0_0;
-  })));
+  }) super.feedback;
 
   quickcheck-state-machine = overrideCabal (drv: {
     # 2024-08-18: Remove a test which fails to build due to API changes.
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 74b728323426..3f42b90dac20 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -54,36 +54,10 @@ self: super: {
   #
   # Version upgrades
   #
-  ghc-lib-parser = doDistribute self.ghc-lib-parser_9_8_4_20241130;
-  ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_8_0_2;
-  ghc-lib = doDistribute self.ghc-lib_9_8_4_20241130;
   megaparsec = doDistribute self.megaparsec_9_7_0;
-  attoparsec-aeson = doDistribute self.attoparsec-aeson_2_2_2_0;
-  dependent-sum-template = self.dependent-sum-template_0_2_0_1; # template-haskell < 2.22
-  xmonad = doDistribute self.xmonad_0_18_0;
-  apply-refact = self.apply-refact_0_14_0_0;
-  fourmolu = self.fourmolu_0_15_0_0;
   ghc-syntax-highlighter = self.ghc-syntax-highlighter_0_0_12_0;
-  websockets = self.websockets_0_13_0_0;
-  th-desugar = doJailbreak self.th-desugar_1_16; # th-abstraction >=0.6 && <0.7
-  singletons-th = self.singletons-th_3_3;
-  singletons-base = self.singletons-base_3_3;
   ghc-tags = self.ghc-tags_1_8;
 
-  # A given major version of ghc-exactprint only supports one version of GHC.
-  ghc-exactprint = self.ghc-exactprint_1_8_0_0;
-  ghc-exactprint_1_8_0_0 = addBuildDepends [
-    self.Diff
-    self.HUnit
-    self.data-default
-    self.extra
-    self.free
-    self.ghc-paths
-    self.ordered-containers
-    self.silently
-    self.syb
-  ] super.ghc-exactprint_1_8_0_0;
-
   #
   # Jailbreaks
   #
@@ -92,7 +66,6 @@ self: super: {
   diagrams-lib = doJailbreak super.diagrams-lib; # base <4.19, text <2.1
   diagrams-postscript = doJailbreak super.diagrams-postscript;  # base <4.19, bytestring <0.12
   diagrams-svg = doJailbreak super.diagrams-svg;  # base <4.19, text <2.1
-  generics-sop = doJailbreak super.generics-sop_0_5_1_4; # th-abstraction >=0.6 && <0.7
   ghc-trace-events = doJailbreak super.ghc-trace-events; # text < 2.1, bytestring < 0.12, base < 4.19
   hashing = doJailbreak super.hashing; # bytestring <0.12
   json-sop = doJailbreak super.json-sop; # aeson <2.2, base <4.19, text <2.1
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index c2b0360d83dc..cc42955f4b92 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -956,7 +956,6 @@ self: super: builtins.intersectAttrs super {
   # break infinite recursion with base-orphans
   primitive = dontCheck super.primitive;
   primitive_0_7_1_0 = dontCheck super.primitive_0_7_1_0;
-  primitive_0_9_0_0 = dontCheck super.primitive_0_9_0_0;
 
   cut-the-crap =
     let path = pkgs.lib.makeBinPath [ pkgs.ffmpeg pkgs.youtube-dl ];
@@ -1457,7 +1456,7 @@ self: super: builtins.intersectAttrs super {
         mpiImpl = pkgs.mpi.pname;
         disableUnused = with builtins; map disableCabalFlag (filter (n: n != mpiImpl) validMpi);
      in lib.pipe
-          (super.mpi-hs_0_7_3_1.override { ompi = pkgs.mpi; })
+          (super.mpi-hs.override { ompi = pkgs.mpi; })
           ( [ (addTestToolDepends [ pkgs.openssh pkgs.mpiCheckPhaseHook ]) ]
             ++ disableUnused
             ++ lib.optional (builtins.elem mpiImpl validMpi) (enableCabalFlag mpiImpl)
