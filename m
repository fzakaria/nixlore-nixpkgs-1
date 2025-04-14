From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] haskell.packages.ghc9{2,4}.ghc-lib*: pin to 9.6.*
Date: Mon, 14 Apr 2025 20:45:54 +0000
Message-ID: <398668.patch.5db1bdde2d4a@nixpkgs.nixlore.dev>
In-Reply-To: <398668@nixpkgs.nixlore.dev>
References: <398668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398668/commits/5db1bdde2d4a0aa5b27cd0c56b78fbd3b8be48d1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrading ghc-lib to 9.8 for those versions is unfortunately not
possible since it requires semaphore-compat. semaphore-compat can't be
built for GHC < 9.6 (or at least not easily) due to missing semaphore
support in the unix core packages.

9.6.* are the versions that were used prior to the bump to LTS 23, so
no unnecessary friction should be caused by this change.
---
 .../configuration-ghc-9.2.x.nix               |  13 ++
 .../configuration-ghc-9.4.x.nix               |  13 ++
 .../configuration-hackage2nix/main.yaml       |   7 +-
 .../haskell-modules/hackage-packages.nix      | 192 ++++++++++++++++++
 4 files changed, 222 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
index 81aed8c2920b..7c632465ae70 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
@@ -113,6 +113,19 @@ self: super: {
   # For "ghc-lib" flag see https://github.com/haskell/haskell-language-server/issues/3185#issuecomment-1250264515
   hlint = enableCabalFlag "ghc-lib" super.hlint;
 
+  # ghc-lib >= 9.8 and friends no longer build with GHC 9.2 since they require semaphore-compat
+  ghc-lib-parser = doDistribute (
+    self.ghc-lib-parser_9_6_7_20250325.override {
+      happy = self.happy_1_20_1_1; # wants happy < 1.21
+    }
+  );
+  ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_6_0_2;
+  ghc-lib = doDistribute (
+    self.ghc-lib_9_6_7_20250325.override {
+      happy = self.happy_1_20_1_1; # wants happy < 1.21
+    }
+  );
+
   # 0.2.2.3 requires Cabal >= 3.8
   shake-cabal = doDistribute self.shake-cabal_0_2_2_2;
 
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 2b11eed698b6..bded21c8d18a 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -100,6 +100,19 @@ in
 
   ghc-tags = self.ghc-tags_1_6;
 
+  # ghc-lib >= 9.8 and friends no longer build with GHC 9.4 since they require semaphore-compat
+  ghc-lib-parser = doDistribute (
+    self.ghc-lib-parser_9_6_7_20250325.override {
+      happy = self.happy_1_20_1_1; # wants happy < 1.21
+    }
+  );
+  ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_6_0_2;
+  ghc-lib = doDistribute (
+    self.ghc-lib_9_6_7_20250325.override {
+      happy = self.happy_1_20_1_1; # wants happy < 1.21
+    }
+  );
+
   # A given major version of ghc-exactprint only supports one version of GHC.
   ghc-exactprint = super.ghc-exactprint_1_6_1_3;
 
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index b738fb374ace..46e48086ef4c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -68,13 +68,13 @@ extra-packages:
   - ghc-exactprint == 1.8.*             # 2024-05-20: needed for GHC == 9.8
   - ghc-exactprint == 1.9.*             # 2024-08-27: needed for GHC == 9.10
   - ghc-lib == 9.2.*                    # 2022-02-17: preserve for GHC 8.10, 9.0
-  - ghc-lib == 9.8.*                    # 2024-05-19: preserve for GHC 9.8
+  - ghc-lib == 9.6.*                    # 2022-02-17: preserve for GHC 9.2, 9.4
   - ghc-lib == 9.10.*                   # 2024-12-30: preserve for GHC 9.10/ghc-tags 1.9
   - ghc-lib-parser == 9.2.*             # 2022-02-17: preserve for GHC 8.10, 9.0
-  - ghc-lib-parser == 9.8.*             # 2024-05-19: preserve for GHC 9.8
+  - ghc-lib-parser == 9.6.*             # 2024-05-19: preserve for GHC 9.2, 9.4
   - ghc-lib-parser == 9.10.*            # 2024-12-26: preserve for GHC 9.10
   - ghc-lib-parser-ex == 9.2.*          # 2022-07-13: preserve for GHC 8.10, 9.0
-  - ghc-lib-parser-ex == 9.8.*          # 2024-05-19: preserve for GHC 9.8
+  - ghc-lib-parser-ex == 9.6.*          # 2024-05-19: preserve for GHC 9.2, 9.4
   - ghc-lib-parser-ex == 9.10.*         # 2024-12-26: preserve for 9.10 HLS
   - ghc-source-gen < 0.4.6.0            # 2024-12-31: support GHC < 9.0
   - ghc-tags == 1.5.*                   # 2023-02-18: preserve for ghc-lib == 9.2.*
@@ -82,6 +82,7 @@ extra-packages:
   - ghc-tags == 1.7.*                   # 2023-02-18: preserve for ghc-lib == 9.6.*
   - ghc-tags == 1.8.*                   # 2023-02-18: preserve for ghc-lib == 9.8.*
   - happy == 1.19.12                    # for ghcjs
+  - happy == 1.20.*                     # for ghc-lib-parser == 9.6.*
   - hasql < 1.7                         # 2025-01-19: Needed for building postgrest
   - hasql-dynamic-statements < 0.3.1.6  # 2025-01-19: Needed for building postgrest
   - hasql-implicits < 0.2               # 2025-01-19: Needed for building postgrest
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 3d3fac1f7ab7..39911128526e 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -256639,6 +256639,69 @@ self: {
     }
   ) { };
 
+  "ghc-lib_9_6_7_20250325" = callPackage (
+    {
+      mkDerivation,
+      alex,
+      array,
+      base,
+      binary,
+      bytestring,
+      containers,
+      deepseq,
+      directory,
+      exceptions,
+      filepath,
+      ghc-lib-parser,
+      ghc-prim,
+      happy,
+      hpc,
+      parsec,
+      pretty,
+      process,
+      rts,
+      stm,
+      time,
+      transformers,
+      unix,
+    }:
+    mkDerivation {
+      pname = "ghc-lib";
+      version = "9.6.7.20250325";
+      sha256 = "077k6yy8xvj0p13xym8nf0bkb9aipwpa710115rx2mqhx84kxy2x";
+      enableSeparateDataOutput = true;
+      libraryHaskellDepends = [
+        array
+        base
+        binary
+        bytestring
+        containers
+        deepseq
+        directory
+        exceptions
+        filepath
+        ghc-lib-parser
+        ghc-prim
+        hpc
+        parsec
+        pretty
+        process
+        rts
+        stm
+        time
+        transformers
+        unix
+      ];
+      libraryToolDepends = [
+        alex
+        happy
+      ];
+      description = "The GHC API, decoupled from GHC versions";
+      license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+    }
+  ) { };
+
   "ghc-lib" = callPackage (
     {
       mkDerivation,
@@ -256892,6 +256955,61 @@ self: {
     }
   ) { };
 
+  "ghc-lib-parser_9_6_7_20250325" = callPackage (
+    {
+      mkDerivation,
+      alex,
+      array,
+      base,
+      binary,
+      bytestring,
+      containers,
+      deepseq,
+      directory,
+      exceptions,
+      filepath,
+      ghc-prim,
+      happy,
+      parsec,
+      pretty,
+      process,
+      time,
+      transformers,
+      unix,
+    }:
+    mkDerivation {
+      pname = "ghc-lib-parser";
+      version = "9.6.7.20250325";
+      sha256 = "1zfngikw6dv5zzr90cw0j3s3hflf5fs0nm1acwki6fd22qy1l0xc";
+      enableSeparateDataOutput = true;
+      libraryHaskellDepends = [
+        array
+        base
+        binary
+        bytestring
+        containers
+        deepseq
+        directory
+        exceptions
+        filepath
+        ghc-prim
+        parsec
+        pretty
+        process
+        time
+        transformers
+        unix
+      ];
+      libraryToolDepends = [
+        alex
+        happy
+      ];
+      description = "The GHC API, decoupled from GHC versions";
+      license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+    }
+  ) { };
+
   "ghc-lib-parser" = callPackage (
     {
       mkDerivation,
@@ -257101,6 +257219,47 @@ self: {
     }
   ) { };
 
+  "ghc-lib-parser-ex_9_6_0_2" = callPackage (
+    {
+      mkDerivation,
+      base,
+      bytestring,
+      containers,
+      directory,
+      extra,
+      filepath,
+      ghc-lib-parser,
+      tasty,
+      tasty-hunit,
+      uniplate,
+    }:
+    mkDerivation {
+      pname = "ghc-lib-parser-ex";
+      version = "9.6.0.2";
+      sha256 = "1fr653b4hgwxz12mvbf9wd93r83qk3qdajplrdmw85hk0f9qfq9a";
+      libraryHaskellDepends = [
+        base
+        bytestring
+        containers
+        ghc-lib-parser
+        uniplate
+      ];
+      testHaskellDepends = [
+        base
+        directory
+        extra
+        filepath
+        ghc-lib-parser
+        tasty
+        tasty-hunit
+        uniplate
+      ];
+      description = "Algorithms on GHC parse trees";
+      license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+    }
+  ) { };
+
   "ghc-lib-parser-ex" = callPackage (
     {
       mkDerivation,
@@ -295861,6 +296020,39 @@ self: {
     }
   ) { };
 
+  "happy_1_20_1_1" = callPackage (
+    {
+      mkDerivation,
+      array,
+      base,
+      containers,
+      mtl,
+      process,
+    }:
+    mkDerivation {
+      pname = "happy";
+      version = "1.20.1.1";
+      sha256 = "06w8g3lfk2ynrfhqznhp1mnp8a5b64lj6qviixpndzf5lv2psklb";
+      isLibrary = false;
+      isExecutable = true;
+      enableSeparateDataOutput = true;
+      executableHaskellDepends = [
+        array
+        base
+        containers
+        mtl
+      ];
+      testHaskellDepends = [
+        base
+        process
+      ];
+      description = "Happy is a parser generator for Haskell";
+      license = lib.licenses.bsd2;
+      hydraPlatforms = lib.platforms.none;
+      mainProgram = "happy";
+    }
+  ) { };
+
   "happy" = callPackage (
     {
       mkDerivation,
