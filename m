From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] haskellPackages.cabal2nix-unstable: 2025-04-01 -> 2025-04-22
Date: Thu, 24 Apr 2025 19:01:00 +0000
Message-ID: <401526.patch.8be10d8041af@nixpkgs.nixlore.dev>
In-Reply-To: <401526@nixpkgs.nixlore.dev>
References: <401526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401526/commits/8be10d8041af3735c039e74b8fd51dc59f78a8da
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/cabal2nix-unstable.nix    |  6 +-
 .../haskell-modules/hackage-packages.nix      | 60 ++++++++-----------
 2 files changed, 28 insertions(+), 38 deletions(-)

diff --git a/pkgs/development/haskell-modules/cabal2nix-unstable.nix b/pkgs/development/haskell-modules/cabal2nix-unstable.nix
index 3c8c37039743..4a212e7f76d9 100644
--- a/pkgs/development/haskell-modules/cabal2nix-unstable.nix
+++ b/pkgs/development/haskell-modules/cabal2nix-unstable.nix
@@ -35,10 +35,10 @@
 }:
 mkDerivation {
   pname = "cabal2nix";
-  version = "unstable-2025-04-01";
+  version = "unstable-2025-04-22";
   src = fetchzip {
-    url = "https://github.com/NixOS/cabal2nix/archive/9dacfdb1ddb22f8e24c984541724784016d5231b.tar.gz";
-    sha256 = "1hyfmkhicy2ha9ax0vb4ml11f6z7k9mqydm5s1g06b1z64jf4y7r";
+    url = "https://github.com/NixOS/cabal2nix/archive/e6ed81965def7775aabdda7456d0c13f626295ee.tar.gz";
+    sha256 = "1fh428r4wfrqjj77dxy1l3d9scm4ywz89rp7dhp07y3bq5yr7hs4";
   };
   postUnpack = "sourceRoot+=/cabal2nix; echo source root reset to $sourceRoot";
   isLibrary = true;
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index be88b17a0e89..248dc0b94710 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -322095,41 +322095,31 @@ self: {
     }
   ) { };
 
-  "hfsevents" =
-    callPackage
-      (
-        {
-          mkDerivation,
-          base,
-          bytestring,
-          cereal,
-          Cocoa,
-          CoreServices,
-          mtl,
-          text,
-        }:
-        mkDerivation {
-          pname = "hfsevents";
-          version = "0.1.8";
-          sha256 = "0yvgdhq9258n84qiavqhb1prvb3bzq1zk5b5psgbnh5zd3p11r64";
-          libraryHaskellDepends = [
-            base
-            bytestring
-            cereal
-            mtl
-            text
-          ];
-          librarySystemDepends = [ Cocoa ];
-          libraryToolDepends = [ CoreServices ];
-          description = "File/folder watching for OS X";
-          license = lib.licenses.bsd3;
-          platforms = lib.platforms.darwin;
-        }
-      )
-      {
-        inherit (pkgs.darwin.apple_sdk.frameworks) Cocoa;
-        inherit (pkgs.darwin.apple_sdk.frameworks) CoreServices;
-      };
+  "hfsevents" = callPackage (
+    {
+      mkDerivation,
+      base,
+      bytestring,
+      cereal,
+      mtl,
+      text,
+    }:
+    mkDerivation {
+      pname = "hfsevents";
+      version = "0.1.8";
+      sha256 = "0yvgdhq9258n84qiavqhb1prvb3bzq1zk5b5psgbnh5zd3p11r64";
+      libraryHaskellDepends = [
+        base
+        bytestring
+        cereal
+        mtl
+        text
+      ];
+      description = "File/folder watching for OS X";
+      license = lib.licenses.bsd3;
+      platforms = lib.platforms.darwin;
+    }
+  ) { };
 
   "hfusion" = callPackage (
     {
