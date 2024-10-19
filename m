From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.rdkit: 2024.03.6 -> 2024.09.1
Date: Sat, 19 Oct 2024 05:07:47 +0000
Message-ID: <349694.patch.47104b5212a5@nixpkgs.nixlore.dev>
In-Reply-To: <349694@nixpkgs.nixlore.dev>
References: <349694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349694/commits/47104b5212a50d73f91a7c7908530f25cdd228bb
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/rdkit/rdkit/compare/Release_2024_03_6...Release_2024_09_1

Changelog: https://github.com/rdkit/rdkit/releases/tag/Release_2024_09_1
---
 pkgs/development/python-modules/rdkit/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
index 9306085adc51..ec98f19c271f 100644
--- a/pkgs/development/python-modules/rdkit/default.nix
+++ b/pkgs/development/python-modules/rdkit/default.nix
@@ -39,12 +39,18 @@ let
       rev = "2.0.3";
       hash = "sha256-7E+imvfDAJFnXQRWb5hNaSu+Xrf9NXeIKc9fl+o3yHQ=";
     };
+    pubchem-align3d = fetchFromGitHub {
+      owner = "ncbi";
+      repo = "pubchem-align3d";
+      rev = "daefab3dd0c90ca56da9d3d5e375fe4d651e6be3";
+      hash = "sha256-tQB4wqza9rlSoy4Uj9bA99ddawjxGyN9G7DYbcv/Qdo=";
+    };
   };
   boost' = boost.override { enableNumpy = true; };
 in
 buildPythonPackage rec {
   pname = "rdkit";
-  version = "2024.03.6";
+  version = "2024.09.1";
   pyproject = false;
 
   src =
@@ -55,7 +61,7 @@ buildPythonPackage rec {
       owner = "rdkit";
       repo = "rdkit";
       rev = "Release_${versionTag}";
-      hash = "sha256-C9W4hYRO0CRqp3g1sDbVvBWef0ZFxNg5Y9abHI+ixn0=";
+      hash = "sha256-UsyPlAJ8FISblF8szEmRqWansunIhW/gbEBZx13YM+A=";
     };
 
   unpackPhase = ''
@@ -75,6 +81,7 @@ buildPythonPackage rec {
     chmod +w External/FreeSASA/freesasa/src
     cp External/FreeSASA/freesasa2.c External/FreeSASA/freesasa/src
 
+    ln -s ${external.pubchem-align3d} External/pubchem_shape/pubchem-align3d
     ln -s ${rapidjson} External/rapidjson-1.1.0
     ln -s ${comic-neue}/share/fonts/truetype/ComicNeue-Regular.ttf Data/Fonts/
   '';
@@ -121,6 +128,7 @@ buildPythonPackage rec {
     (lib.cmakeFeature "AVALONTOOLS_DIR" "avalon")
     (lib.cmakeFeature "FREESASA_SRC_DIR" "freesasa")
     (lib.cmakeFeature "INCHI_INCLUDE_DIR" "${inchi}/include/inchi")
+    (lib.cmakeFeature "PUBCHEMSHAPE_DIR" "External/pubchem_shape/pubchem-align3d")
   ];
 
   checkPhase = ''
