From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.bsb-http-chunked: fix test suite
Date: Fri, 31 Jan 2025 06:52:03 +0000
Message-ID: <378211.patch.10d907111d5d@nixpkgs.nixlore.dev>
In-Reply-To: <378211@nixpkgs.nixlore.dev>
References: <378211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378211/commits/10d907111d5d3f6d885efaa22ca82d4d0b06385e
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 23 +++++++++++++++++++
 .../configuration-ghc-9.10.x.nix              |  1 -
 .../configuration-ghc-9.2.x.nix               |  3 ---
 .../configuration-ghc-9.4.x.nix               |  3 ---
 .../configuration-ghc-9.6.x.nix               |  3 ---
 .../configuration-ghc-9.8.x.nix               |  1 -
 6 files changed, 23 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1dffadb7b769..f6a867e85d0a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3024,6 +3024,29 @@ self: super: {
       sha256 = "sha256-IxtyHFKygbrUK7JTAytWBZVHh+M1xQTv2IPCG3mjTGE=";
       stripLen = 1;
     }) super.yesod-core;
+
+  bsb-http-chunked = lib.pipe super.bsb-http-chunked [
+    (lib.warnIf
+      (lib.versionOlder "0.0.0.4" super.bsb-http-chunked.version)
+      "override for haskellPackages.bsb-http-chunked may no longer be needed"
+    )
+    # Last released in 2018
+    # https://github.com/sjakobi/bsb-http-chunked/issues/38
+    # https://github.com/sjakobi/bsb-http-chunked/issues/45
+    (overrideSrc {
+      src = pkgs.fetchFromGitHub {
+        owner = "sjakobi";
+        repo = "bsb-http-chunked";
+        rev = "c0ecd72fe2beb1cf7de9340cc8b4a31045460532";
+        hash = "sha256-+UDxfywXPjxPuFupcB8veyMYWVQCKha64me9HADtFGg=";
+      };
+    })
+    # https://github.com/sjakobi/bsb-http-chunked/pull/49
+    (appendPatch (fetchpatch {
+      url = "https://github.com/sjakobi/bsb-http-chunked/commit/689bf9ce12b8301d0e13a68e4a515c2779b62947.patch";
+      sha256 = "sha256-ZdCXMhni+RGisRODiElObW5c4hKy2giWQmWnatqeRJo=";
+    }))
+  ];
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
 
 # Gogol Packages
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index 2cc608da2433..0fa2484f54f5 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -100,7 +100,6 @@ self: super: {
   #
   call-stack = dontCheck super.call-stack; # https://github.com/sol/call-stack/issues/19
   primitive-unlifted = dontCheck super.primitive-unlifted; # doesn't compile with primitive ==0.9.*
-  bsb-http-chunked = pkgs.haskell.lib.dontCheck super.bsb-http-chunked; # https://github.com/sjakobi/bsb-http-chunked/issues/45
   hinotify = pkgs.haskell.lib.dontCheck super.hinotify; # https://github.com/kolmodin/hinotify/issues/38
 
   haskell-language-server = disableCabalFlag "retrie" (disableCabalFlag "hlint" (disableCabalFlag "stylishhaskel" (super.haskell-language-server.override {stylish-haskell = null;retrie = null;apply-refact=null;hlint = null;})));
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
index beac507bf42f..16589106ddd1 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
@@ -113,9 +113,6 @@ self: super: {
   # 0.2.2.3 requires Cabal >= 3.8
   shake-cabal = doDistribute self.shake-cabal_0_2_2_2;
 
-  # https://github.com/sjakobi/bsb-http-chunked/issues/38
-  bsb-http-chunked = dontCheck super.bsb-http-chunked;
-
   # https://github.com/NixOS/cabal2nix/issues/554
   # https://github.com/clash-lang/clash-compiler/blob/f0f6275e19b8c672f042026c478484c5fd45191d/README.md#ghc-compatibility
   clash-prelude = dontDistribute (markBroken super.clash-prelude);
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 94e3485fd8ea..a5292954ac2e 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -89,9 +89,6 @@ in
     ] ++ drv.testFlags or [ ];
   }) (doJailbreak super.hpack);
 
-  # https://github.com/sjakobi/bsb-http-chunked/issues/38
-  bsb-http-chunked = dontCheck super.bsb-http-chunked;
-
   # 2022-08-01: Tests are broken on ghc 9.2.4: https://github.com/wz1000/HieDb/issues/46
   hiedb = dontCheck super.hiedb;
 
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index 2831b540cd6a..c812ee5cd363 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -126,9 +126,6 @@ self: super:
   #   A factor of 100 is insufficent, 200 seems seems to work.
   hip = appendConfigureFlag "--ghc-options=-fsimpl-tick-factor=200" super.hip;
 
-  # Doctest comments have bogus imports.
-  bsb-http-chunked = dontCheck super.bsb-http-chunked;
-
   # This can be removed once https://github.com/typeclasses/ascii-predicates/pull/1
   # is merged and in a release that's being tracked.
   ascii-predicates = appendPatch (pkgs.fetchpatch {
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 33b436ab7f97..5472ea55f551 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -95,7 +95,6 @@ self: super: {
   # Test suite issues
   #
   unordered-containers = dontCheck super.unordered-containers; # ChasingBottoms doesn't support base 4.20
-  bsb-http-chunked = dontCheck super.bsb-http-chunked; # umaintained, test suite doesn't compile anymore
   pcre-heavy = dontCheck super.pcre-heavy; # GHC warnings cause the tests to fail
 
   #
