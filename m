From: "williamvds" <william@williamvds.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sphinx: 7.2.6 -> 7.3.7
Date: Fri, 19 Apr 2024 15:35:13 +0000
Message-ID: <305335.patch.c7c015b4d1cb@nixpkgs.nixlore.dev>
In-Reply-To: <305335@nixpkgs.nixlore.dev>
References: <305335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305335/commits/c7c015b4d1cb3cfb7c4e28f9c55be53526a530a5
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sphinx-doc/sphinx/releases/tag/v7.3.7

This release includes a valuable patch which improves reproducibility:
https://github.com/sphinx-doc/sphinx/commit/8e768e6c231c67caadecd5b43c20eb1f3a594079
---
 pkgs/development/python-modules/sphinx/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index 43b7ebcd99ee..6daa78909ee2 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -9,8 +9,9 @@
 , flit-core
 
 # propagatedBuildInputs
-, babel
 , alabaster
+, babel
+, defusedxml
 , docutils
 , imagesize
 , importlib-metadata
@@ -36,7 +37,7 @@
 
 buildPythonPackage rec {
   pname = "sphinx";
-  version = "7.2.6";
+  version = "7.3.7";
   format = "pyproject";
   disabled = pythonOlder "3.9";
 
@@ -49,9 +50,9 @@ buildPythonPackage rec {
       # filesystems, leading to different hashes on different platforms.
       cd "$out";
       mv tests/roots/test-images/{testimäge,testimæge}.png
-      sed -i 's/testimäge/testimæge/g' tests/{test_build*.py,roots/test-images/index.rst}
+      sed -i 's/testimäge/testimæge/g' tests/{test_builders/test_build_*.py,roots/test-images/index.rst}
     '';
-    hash = "sha256-IjpRGeGpGfzrEvwIKtuu2l1S74w8W+AbqDOGnWwtRck=";
+    hash = "sha256-4NqY1OvJuS4XfVOe3fKcu4bQ0Ch+Htk+lwXK2KpuZ1Y=";
   };
 
   nativeBuildInputs = [
@@ -60,6 +61,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     alabaster
+    defusedxml
     babel
     docutils
     imagesize
@@ -85,8 +87,8 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     filelock
     html5lib
-    pytestCheckHook
     pytest-xdist
+    pytestCheckHook
   ];
 
   preCheck = ''
