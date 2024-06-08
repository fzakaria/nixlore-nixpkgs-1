From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.repl-python-wakatime: refactor
Date: Sat, 08 Jun 2024 12:31:29 +0000
Message-ID: <318265.patch.990107a3d345@nixpkgs.nixlore.dev>
In-Reply-To: <318265@nixpkgs.nixlore.dev>
References: <318265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318265/commits/990107a3d345c6ff6db60d07ed82731e9a5ab658
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use pytestCheckHook
- add changelog to meta
---
 .../repl-python-wakatime/default.nix          | 42 ++++++++++---------
 1 file changed, 23 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/repl-python-wakatime/default.nix b/pkgs/development/python-modules/repl-python-wakatime/default.nix
index d8f3f2c2945b..72bdb809a8cb 100644
--- a/pkgs/development/python-modules/repl-python-wakatime/default.nix
+++ b/pkgs/development/python-modules/repl-python-wakatime/default.nix
@@ -1,47 +1,51 @@
-{ lib
-, buildPythonPackage
-, pythonOlder
-, fetchPypi
-, ptpython
-, ipython
-, setuptools
-, setuptools-scm
-, setuptools-generate
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  ipython,
+  keyring,
+  ptpython,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+  setuptools-generate,
+  setuptools-scm,
 }:
 
-let
+buildPythonPackage rec {
   pname = "repl-python-wakatime";
   version = "0.0.11";
-in
+  pyproject = true;
 
-buildPythonPackage {
-  inherit pname version;
-  format = "pyproject";
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-HoCdeo03Lf3g5Xg0GgAyWOu2PtGqy33vg5bQrfkEPkE=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
     setuptools-generate
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     ptpython
     ipython
   ];
 
-  pythonImportsCheck = [
-    "repl_python_wakatime"
+  nativeCheckInputs = [
+    keyring
+    pytestCheckHook
   ];
 
+  pythonImportsCheck = [ "repl_python_wakatime" ];
+
   meta = with lib; {
     description = "Python REPL plugin for automatic time tracking and metrics generated from your programming activity";
     homepage = "https://github.com/wakatime/repl-python-wakatime";
+    changelog = "https://github.com/wakatime/repl-python-wakatime/releases/tag/${version}";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ jfvillablanca ];
   };
