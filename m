From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pypiserver: refactor
Date: Sun, 08 Sep 2024 12:14:40 +0000
Message-ID: <340506.patch.7f3ba3ba697a@nixpkgs.nixlore.dev>
In-Reply-To: <340506@nixpkgs.nixlore.dev>
References: <340506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340506/commits/7f3ba3ba697ad69b5e728ec563e1c979a63affc9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypiserver/default.nix     | 36 ++++++++++---------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pypiserver/default.nix b/pkgs/development/python-modules/pypiserver/default.nix
index e403e7394cbc..563f0311ee94 100644
--- a/pkgs/development/python-modules/pypiserver/default.nix
+++ b/pkgs/development/python-modules/pypiserver/default.nix
@@ -1,13 +1,14 @@
 {
   lib,
   buildPythonPackage,
+  distutils,
   fetchFromGitHub,
   passlib,
   pip,
   pytestCheckHook,
   pythonOlder,
-  setuptools,
   setuptools-git,
+  setuptools,
   twine,
   watchdog,
   webtest,
@@ -17,30 +18,41 @@
 buildPythonPackage rec {
   pname = "pypiserver";
   version = "2.0.1";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
+    owner = "pypiserver";
+    repo = "pypiserver";
     rev = "refs/tags/v${version}";
     hash = "sha256-Eh/3URt7pcJhoDDLRP8iHyjlPsE5E9M/0Hixqi5YNdg=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-git
     wheel
   ];
 
-  propagatedBuildInputs = [ pip ];
+  dependencies = [
+    distutils
+    pip
+  ];
 
-  passthru.optional-dependencies = {
+  optional-dependencies = {
     passlib = [ passlib ];
     cache = [ watchdog ];
   };
 
+  nativeCheckInputs = [
+    pip
+    pytestCheckHook
+    setuptools
+    twine
+    webtest
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
+
   __darwinAllowLocalNetworking = true;
 
   # Tests need these permissions in order to use the FSEvents API on macOS.
@@ -52,14 +64,6 @@ buildPythonPackage rec {
     export HOME=$TMPDIR
   '';
 
-  nativeCheckInputs = [
-    pip
-    pytestCheckHook
-    setuptools
-    twine
-    webtest
-  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
-
   disabledTests = [
     # Fails to install the package
     "test_hash_algos"
@@ -76,7 +80,6 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Minimal PyPI server for use with pip/easy_install";
-    mainProgram = "pypi-server";
     homepage = "https://github.com/pypiserver/pypiserver";
     changelog = "https://github.com/pypiserver/pypiserver/releases/tag/v${version}";
     license = with licenses; [
@@ -84,5 +87,6 @@ buildPythonPackage rec {
       zlib
     ];
     maintainers = with maintainers; [ austinbutler ];
+    mainProgram = "pypi-server";
   };
 }
