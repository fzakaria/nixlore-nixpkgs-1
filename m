From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.doctest*: unify doctest overrides
Date: Thu, 30 Jan 2025 17:51:08 +0000
Message-ID: <378071.patch.07f03e9a936d@nixpkgs.nixlore.dev>
In-Reply-To: <378071@nixpkgs.nixlore.dev>
References: <378071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378071/commits/07f03e9a936d3385c4cfe0ebd5de3f94a8b7d5ed
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Causes a set rebuild for GHCs that aren't binary-bootstrapped.
---
 .../configuration-ghc-9.12.x.nix              | 21 +-----------
 .../haskell-modules/configuration-nix.nix     | 32 +++++++++++++++----
 2 files changed, 26 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 99c692d3d697..d27e2e9aa8fa 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -57,26 +57,7 @@ self: super: {
   unix = null;
   xhtml = null;
 
-  doctest = lib.pipe self.doctest_0_23_0 [
-    (appendPatches [
-      (pkgs.fetchpatch {
-        name = "doctest-0.23.0-ghc-9.12.patch";
-        url = "https://github.com/sol/doctest/commit/77373c5d84cd5e59ea86ec30b9ada874f50fad9e.patch";
-        sha256 = "07dx99lna17fni1ccbklijx1ckkf2p4kk9wvkwib0ihmra70zpn2";
-        includes = [ "test/**" ];
-      })
-    ])
-    (overrideCabal (drv: {
-      testFlags = drv.testFlags or [ ] ++ [
-        # These tests require cabal-install
-        "--skip=/Cabal.Options"
-        "--skip=/Cabal.Paths/paths"
-        "--skip=/Cabal.ReplOptions"
-      ];
-    }))
-    doDistribute
-  ];
-
+  doctest = self.doctest_0_23_0;
   htree = doDistribute self.htree_0_2_0_0;
   tagged = doDistribute self.tagged_0_8_9;
   time-compat = doDistribute (doJailbreak self.time-compat_1_9_8); # too strict lower bound on QuickCheck
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 6e8f670fec20..922618b37d84 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1501,13 +1501,31 @@ self: super: builtins.intersectAttrs super {
   xmobar = enableSeparateBinOutput super.xmobar;
 
   # 2024-08-09: Disable some cabal-doctest tests pending further investigation.
-  doctest = overrideCabal (drv: {
-    testFlags = drv.testFlags or [] ++ [
-      # These tests require cabal-install
-      "--skip=/Cabal.Options"
-      "--skip=/Cabal.Paths/paths"
-    ];
-  }) super.doctest;
+  inherit (
+    lib.mapAttrs
+      (_: doctest: lib.pipe doctest [
+        (overrideCabal (drv: {
+          patches = drv.patches or [ ] ++ [
+            (pkgs.fetchpatch {
+              name = "doctest-0.23.0-ghc-9.12.patch";
+              url = "https://github.com/sol/doctest/commit/77373c5d84cd5e59ea86ec30b9ada874f50fad9e.patch";
+              sha256 = "07dx99lna17fni1ccbklijx1ckkf2p4kk9wvkwib0ihmra70zpn2";
+              includes = [ "test/**" ];
+            })
+          ];
+          testFlags = drv.testFlags or [] ++ [
+            # These tests require cabal-install (would cause infinite recursion)
+            "--skip=/Cabal.Options"
+            "--skip=/Cabal.Paths/paths"
+            "--skip=/Cabal.ReplOptions" # >= 0.23
+          ];
+        }))
+        doDistribute
+      ])
+      { inherit (super) doctest doctest_0_23_0; }
+  )
+    doctest
+    doctest_0_23_0;
 
   # tracked upstream: https://github.com/snapframework/openssl-streams/pull/11
   # certificate used only 1024 Bit RSA key and SHA-1, which is not allowed in OpenSSL 3.1+
