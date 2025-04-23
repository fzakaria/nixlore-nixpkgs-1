From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/53] haskellPackages.cabal2nix-unstable: 2025-04-23 -> 2025-04-30
Date: Wed, 23 Apr 2025 11:36:01 +0000
Message-ID: <401105.patch.3d9dba7860eb@nixpkgs.nixlore.dev>
In-Reply-To: <401105@nixpkgs.nixlore.dev>
References: <401105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401105/commits/3d9dba7860ebad0c0ed06f3aa70ac9e7aa6ac771
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds support for the pkg-config python3-embed library name.
---
 pkgs/development/haskell-modules/cabal2nix-unstable.nix | 6 +++---
 pkgs/development/haskell-modules/hackage-packages.nix   | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/cabal2nix-unstable.nix b/pkgs/development/haskell-modules/cabal2nix-unstable.nix
index e9bd6d1518d0..8a0cda37add8 100644
--- a/pkgs/development/haskell-modules/cabal2nix-unstable.nix
+++ b/pkgs/development/haskell-modules/cabal2nix-unstable.nix
@@ -35,10 +35,10 @@
 }:
 mkDerivation {
   pname = "cabal2nix";
-  version = "unstable-2025-04-23";
+  version = "unstable-2025-04-30";
   src = fetchzip {
-    url = "https://github.com/NixOS/cabal2nix/archive/43fbd58ec8ef82c4fa627c89218d215442bcc3ac.tar.gz";
-    sha256 = "1620iaxs99rjq15v01xhqjzalvdbk7d69w7bz1ih782g7jqhkqsq";
+    url = "https://github.com/NixOS/cabal2nix/archive/fbe593fe71b916861b97117dfb91f7aae9c4fcce.tar.gz";
+    sha256 = "0sdyyawsz5zl2ffg4h4r3xcf73gfz9v0vgahccbp01if3m2g7p0y";
   };
   postUnpack = "sourceRoot+=/cabal2nix; echo source root reset to $sourceRoot";
   isLibrary = true;
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index ca46775e5e79..7ef9ef329d90 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -377817,7 +377817,7 @@ self: {
       inline-c,
       primitive,
       process,
-      python3-embed,
+      python3,
       quickcheck-instances,
       stm,
       tasty,
@@ -377851,7 +377851,7 @@ self: {
         transformers
         vector
       ];
-      libraryPkgconfigDepends = [ python3-embed ];
+      libraryPkgconfigDepends = [ python3 ];
       testHaskellDepends = [
         base
         tasty
@@ -377867,7 +377867,7 @@ self: {
       hydraPlatforms = lib.platforms.none;
       broken = true;
     }
-  ) { python3-embed = null; };
+  ) { inherit (pkgs) python3; };
 
   "inline-r" = callPackage (
     {
