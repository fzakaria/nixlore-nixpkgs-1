From: "Peter Becich" <peterbecich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] `regenerate-hackage-packages` on `haskell-updates`
Date: Sat, 31 May 2025 19:11:46 +0000
Message-ID: <412740.patch.51adf1afbf43@nixpkgs.nixlore.dev>
In-Reply-To: <412740@nixpkgs.nixlore.dev>
References: <412740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412740/commits/51adf1afbf43f0196e354ba1fd5160ac25ea7f13
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The result of:
```
./maintainers/scripts/haskell/regenerate-hackage-packages.sh
```
---
 .../configuration-hackage2nix/transitive-broken.yaml        | 3 ---
 pkgs/development/haskell-modules/hackage-packages.nix       | 6 ++----
 2 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index e50a2361a3db..09c757cb5472 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -267,7 +267,6 @@ dont-distribute-packages:
  - birch-beer
  - bird
  - BirdPP
- - bisc
  - biscuit-servant
  - bishbosh
  - bit-array
@@ -339,9 +338,7 @@ dont-distribute-packages:
  - bytestring-read
  - bytetrie
  - ca
- - cabal-bounds
  - cabal-cache
- - cabal-cargs
  - cabal-query
  - cabal-test
  - cabal2arch
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index ca52685adb4b..a62bff294a63 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -106475,7 +106475,6 @@ self: {
       ];
       description = "A small tool that clears cookies (and more)";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "bisc";
     }
   ) { };
@@ -122426,7 +122425,6 @@ self: {
       ];
       description = "A command line program for managing the dependency versions in a cabal file";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "cabal-bounds";
     }
   ) { };
@@ -122686,7 +122684,6 @@ self: {
       ];
       description = "A command line program for extracting compiler arguments from a cabal file";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "cabal-cargs";
     }
   ) { };
@@ -124354,7 +124351,6 @@ self: {
       ];
       description = "Lenses and traversals for the Cabal library";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -643218,7 +643214,9 @@ self: {
       ];
       description = "SystemVerilog to Verilog conversion";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "sv2v";
+      broken = true;
     }
   ) { };
 
