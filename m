From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.svg2tikz: 3.3.0 -> 3.3.1
Date: Mon, 26 May 2025 01:56:17 +0000
Message-ID: <410972.patch.2bfd312d36e7@nixpkgs.nixlore.dev>
In-Reply-To: <410972@nixpkgs.nixlore.dev>
References: <410972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410972/commits/2bfd312d36e7f17df817aeef7e73d289230d9fc9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xyz2tex/svg2tikz/compare/refs/tags/v3.3.0...refs/tags/v3.3.1

Changelog: https://github.com/xyz2tex/svg2tikz/blob/v3.3.1/CHANGELOG.md
---
 .../python-modules/svg2tikz/default.nix          | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/svg2tikz/default.nix b/pkgs/development/python-modules/svg2tikz/default.nix
index 730100827611..baeb6b6ccda1 100644
--- a/pkgs/development/python-modules/svg2tikz/default.nix
+++ b/pkgs/development/python-modules/svg2tikz/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   poetry-core,
   inkex,
@@ -11,9 +10,7 @@
 
 buildPythonPackage rec {
   pname = "svg2tikz";
-  version = "3.3.0";
-
-  disabled = pythonOlder "3.7";
+  version = "3.3.1";
 
   pyproject = true;
 
@@ -21,7 +18,7 @@ buildPythonPackage rec {
     owner = "xyz2tex";
     repo = "svg2tikz";
     tag = "v${version}";
-    hash = "sha256-IIsgyDZkNoKjXt1jyCdBkaT5EWTdS6AmJ4evwbw0fdg=";
+    hash = "sha256-LG8u23pEovF05ApjyxA6AebEjmVtxPxpTp9f2DwkwpM=";
   };
 
   build-system = [
@@ -34,6 +31,7 @@ buildPythonPackage rec {
   ];
 
   pythonRelaxDeps = [
+    "inkex"
     "lxml"
   ];
 
@@ -41,12 +39,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "svg2tikz" ];
 
-  meta = with lib; {
-    changelog = "https://github.com/xyz2tex/svg2tikz/blob/${src.rev}/CHANGELOG.md";
+  meta = {
+    changelog = "https://github.com/xyz2tex/svg2tikz/blob/${src.tag}/CHANGELOG.md";
     homepage = "https://github.com/xyz2tex/svg2tikz";
     description = "Set of tools for converting SVG graphics to TikZ/PGF code";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
       dotlambda
       gal_bolle
     ];
