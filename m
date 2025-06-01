From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] haskellPackages.persistent-test: pin to < 2.13.1.4, match persistent
Date: Sun, 01 Jun 2025 21:38:29 +0000
Message-ID: <413046.patch.c327ff43ba49@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046/commits/c327ff43ba4971f9bb980ad0d548c11ca7d37b4f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Stackage LTS doesn't run test suites, PVP legal updates can
sometimes break test suites. This happened here. See the comment for
details.

Presumably because of configuration ordering, there's no elegant way to
override a constraint from stackage.yaml at the moment.
---
 .../haskell-modules/configuration-common.nix  | 10 +++
 .../configuration-hackage2nix/main.yaml       |  1 +
 .../haskell-modules/hackage-packages.nix      | 70 +++++++++++++++++++
 3 files changed, 81 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 49ceb97a6089..25224612555a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1581,6 +1581,16 @@ with haskellLib;
       # https://github.com/NixOS/nixpkgs/issues/198495
       (dontCheckIf (pkgs.postgresqlTestHook.meta.broken) super.persistent-postgresql);
 
+  # Downgrade persistent-test to a version that's compatible with
+  # persistent < 2.16 (which Stackage prescribed).  Unfortunately, the
+  # bad version of persistent-test slipped into Stackage LTS because
+  # PVP allows it and LTS doesn't continuously run test suites (contrary
+  # to nightly).
+  # See also https://github.com/yesodweb/persistent/pull/1584#issuecomment-2939756529
+  #          https://github.com/commercialhaskell/stackage/issues/7768
+  persistent-test_2_13_1_4 = dontDistribute super.persistent-test;
+  persistent-test = doDistribute self.persistent-test_2_13_1_3;
+
   # Needs matching lsp-types
   # Allow lens >= 5.3
   lsp_2_4_0_0 = doDistribute (
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index beeb87c5306f..11c84166d813 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -107,6 +107,7 @@ extra-packages:
   - ormolu == 0.5.2.0                   # 2023-08-08: preserve for ghc 9.0
   - ormolu == 0.7.2.0                   # 2023-11-13: for ghc-lib-parser 9.6 compat
   - ormolu == 0.7.7.0                   # 2025-01-27: for ghc 9.10 compat
+  - persistent-test < 2.13.1.4          # 2025-06-04: incompatible with persistent < 2.16, see conf*-common.nix
   - postgresql-binary < 0.14            # 2025-01-19: Needed for building postgrest
   - primitive-unlifted == 0.1.3.1       # 2024-03-16: preserve for ghc 9.2
   - retrie < 1.2.0.0                    # 2022-12-30: preserve for ghc < 9.2
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 817205013460..3cbccd7b215a 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -512280,6 +512280,76 @@ self: {
     }
   ) { };
 
+  "persistent-test_2_13_1_3" = callPackage (
+    {
+      mkDerivation,
+      aeson,
+      base,
+      blaze-html,
+      bytestring,
+      conduit,
+      containers,
+      exceptions,
+      hspec,
+      hspec-expectations,
+      http-api-data,
+      HUnit,
+      monad-control,
+      monad-logger,
+      mtl,
+      path-pieces,
+      persistent,
+      QuickCheck,
+      quickcheck-instances,
+      random,
+      resourcet,
+      text,
+      time,
+      transformers,
+      transformers-base,
+      unliftio,
+      unliftio-core,
+      unordered-containers,
+    }:
+    mkDerivation {
+      pname = "persistent-test";
+      version = "2.13.1.3";
+      sha256 = "0qqv00nlqpnfx4h3kkd8k0y41a8dfmgj0rc0smdf6p4kl2g1hrdl";
+      libraryHaskellDepends = [
+        aeson
+        base
+        blaze-html
+        bytestring
+        conduit
+        containers
+        exceptions
+        hspec
+        hspec-expectations
+        http-api-data
+        HUnit
+        monad-control
+        monad-logger
+        mtl
+        path-pieces
+        persistent
+        QuickCheck
+        quickcheck-instances
+        random
+        resourcet
+        text
+        time
+        transformers
+        transformers-base
+        unliftio
+        unliftio-core
+        unordered-containers
+      ];
+      description = "Tests for Persistent";
+      license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+    }
+  ) { };
+
   "persistent-test" = callPackage (
     {
       mkDerivation,
