From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python313Packages.pyside6-qtads: 4.3.1.1 -> 4.3.1.4
Date: Thu, 02 Jan 2025 02:30:34 +0000
Message-ID: <370105.patch.32160302b972@nixpkgs.nixlore.dev>
In-Reply-To: <370105@nixpkgs.nixlore.dev>
References: <370105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370105/commits/32160302b97247a568e5f3cb61bd9f44483d021f
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mborgerson/pyside6_qtads/compare/refs/tags/v4.3.1.1...v4.3.1.4

Changelog: https://github.com/mborgerson/pyside6_qtads/releases/tag/
---
 .../python-modules/pyside6-qtads/default.nix     | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pyside6-qtads/default.nix b/pkgs/development/python-modules/pyside6-qtads/default.nix
index 58fb70638033..b9476e6dd10b 100644
--- a/pkgs/development/python-modules/pyside6-qtads/default.nix
+++ b/pkgs/development/python-modules/pyside6-qtads/default.nix
@@ -1,8 +1,8 @@
 {
+  lib,
   buildPythonPackage,
   cmake-build-extension,
   fetchFromGitHub,
-  lib,
   pythonRelaxDepsHook,
   pyside6,
   qt6,
@@ -13,19 +13,20 @@
 
 buildPythonPackage rec {
   pname = "pyside6-qtads";
-  version = "4.3.1.1";
+  version = "4.3.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mborgerson";
     repo = "pyside6_qtads";
-    rev = "v${version}";
-    hash = "sha256-WSthRtK9IaRDDFEtGMUsQwylD+iGdsZM2vkXBjt8+mI=";
+    tag = "v${version}";
+    hash = "sha256-02YUeD9PfcaYkvz9JX5FucsbG9Idk7OH24U+RXXEmvo=";
     fetchSubmodules = true;
   };
 
   # bypass the broken parts of their bespoke python script cmake plugin
   patches = [ ./find-nix-deps.patch ];
+
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail @shiboken6@ ${shiboken6} \
@@ -47,10 +48,6 @@ buildPythonPackage rec {
     qt6.qtquick3d
   ];
 
-  nativeBuildInputs = [
-    pythonRelaxDepsHook
-  ];
-
   build-system = [
     cmake-build-extension
     setuptools
@@ -62,6 +59,8 @@ buildPythonPackage rec {
     shiboken6
   ];
 
+  nativeBuildInputs = [ pythonRelaxDepsHook ];
+
   # cmake-build-extension will configure
   dontUseCmakeConfigure = true;
 
@@ -74,6 +73,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python bindings to Qt Advanced Docking System for PySide6";
     homepage = "https://github.com/mborgerson/pyside6_qtads";
+    changelog = "https://github.com/mborgerson/pyside6_qtads/releases/tag/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ scoder12 ];
   };
