From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.biopandas: format with nixfmt
Date: Tue, 21 May 2024 00:31:00 +0000
Message-ID: <313266.patch.6c8bca0541dc@nixpkgs.nixlore.dev>
In-Reply-To: <313266@nixpkgs.nixlore.dev>
References: <313266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313266/commits/6c8bca0541dc4f1c6201d62bf4d75cb4592ad409
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/biopandas/default.nix      | 35 ++++++++-----------
 1 file changed, 14 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/biopandas/default.nix b/pkgs/development/python-modules/biopandas/default.nix
index d33a9faf4403..a828d92c19c3 100644
--- a/pkgs/development/python-modules/biopandas/default.nix
+++ b/pkgs/development/python-modules/biopandas/default.nix
@@ -1,12 +1,13 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, looseversion
-, mmtf-python
-, nose
-, numpy
-, pandas
-, pythonRelaxDepsHook
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  looseversion,
+  mmtf-python,
+  nose,
+  numpy,
+  pandas,
+  pythonRelaxDepsHook,
 }:
 
 buildPythonPackage rec {
@@ -21,13 +22,9 @@ buildPythonPackage rec {
     hash = "sha256-PRdemBo+bB2xJWmF2NylFTfNwEEo67i6XSaeDAFmQ/c=";
   };
 
-  nativeBuildInputs = [
-    pythonRelaxDepsHook
-  ];
+  nativeBuildInputs = [ pythonRelaxDepsHook ];
 
-  pythonRelaxDeps = [
-    "looseversion"
-  ];
+  pythonRelaxDeps = [ "looseversion" ];
 
   propagatedBuildInputs = [
     numpy
@@ -36,9 +33,7 @@ buildPythonPackage rec {
     looseversion
   ];
 
-  nativeCheckInputs = [
-    nose
-  ];
+  nativeCheckInputs = [ nose ];
 
   checkPhase = ''
     runHook preCheck
@@ -48,9 +43,7 @@ buildPythonPackage rec {
     runHook postCheck
   '';
 
-  pythonImportsCheck = [
-    "biopandas"
-  ];
+  pythonImportsCheck = [ "biopandas" ];
 
   meta = {
     description = "Working with molecular structures in pandas DataFrames";
