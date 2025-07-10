From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/87] haskellPackages.hpack_0_38_1: disable tests accessing network
Date: Thu, 10 Jul 2025 21:34:14 +0000
Message-ID: <424162.patch.dca180b57264@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162/commits/dca180b572642b650fb0fe9c84f7017d0f4f9235
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

haskell.packages.ghc912.hpack: 0.38.0 -> 0.38.1
---
 .../haskell-modules/configuration-ghc-9.12.x.nix   |  2 +-
 .../haskell-modules/configuration-nix.nix          | 14 ++++++++++++++
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 705b4261058f..440fdacb8082 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -175,5 +175,5 @@ with haskellLib;
   };
 
   # Allow Cabal 3.14
-  hpack = doDistribute self.hpack_0_38_0;
+  hpack = doDistribute self.hpack_0_38_1;
 }
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 7c4886c96ce4..c92690a1504c 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1779,6 +1779,20 @@ builtins.intersectAttrs super {
 
   xmobar = enableSeparateBinOutput super.xmobar;
 
+  # These test cases access the network
+  hpack_0_38_1 = doDistribute (
+    overrideCabal (drv: {
+      testFlags = drv.testFlags or [ ] ++ [
+        "--skip"
+        "/Hpack.Defaults/ensureFile/with 404/does not create any files/"
+        "--skip"
+        "/Hpack.Defaults/ensureFile/downloads file if missing/"
+        "--skip"
+        "/EndToEnd/hpack/defaults/fails if defaults don't exist/"
+      ];
+    }) super.hpack_0_38_1
+  );
+
   # 2024-08-09: Disable some cabal-doctest tests pending further investigation.
   inherit
     (lib.mapAttrs (
