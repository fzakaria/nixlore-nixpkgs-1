From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python312Packages.python-multipart: 0.0.12 -> 0.0.17
Date: Fri, 08 Nov 2024 22:48:52 +0000
Message-ID: <354627.patch.8722d610babc@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/8722d610babccd9c2335e4c2eb1f0908e07cd40e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Kludex/python-multipart/releases/tag/0.0.13
https://github.com/Kludex/python-multipart/releases/tag/0.0.14
https://github.com/Kludex/python-multipart/releases/tag/0.0.15
https://github.com/Kludex/python-multipart/releases/tag/0.0.16
https://github.com/Kludex/python-multipart/releases/tag/0.0.17
---
 .../python-multipart/default.nix              | 23 +++++++++----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/python-multipart/default.nix b/pkgs/development/python-modules/python-multipart/default.nix
index 12b1e19f2c5b..2fef7a320657 100644
--- a/pkgs/development/python-modules/python-multipart/default.nix
+++ b/pkgs/development/python-modules/python-multipart/default.nix
@@ -1,12 +1,11 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   hatchling,
   pytestCheckHook,
   mock,
   pyyaml,
-  six,
 
   # for passthru.tests
   asgi-csrf,
@@ -18,20 +17,19 @@
 
 buildPythonPackage rec {
   pname = "python-multipart";
-  version = "0.0.12";
+  version = "0.0.17";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "python_multipart";
-    inherit version;
-    hash = "sha256-BF4fmNcZwc4IXtf34e+djMyMAroCtVZtX3UhQQztWMs=";
+  src = fetchFromGitHub {
+    owner = "Kludex";
+    repo = "python-multipart";
+    rev = "refs/tags/${version}";
+    hash = "sha256-WtP2lPrBMRYjkae+/cMz+lN0Yf0uk2LL7RYjdOwQcXU=";
   };
 
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [ six ];
-
-  pythonImportsCheck = [ "multipart" ];
+  pythonImportsCheck = [ "python_multipart" ];
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -50,8 +48,9 @@ buildPythonPackage rec {
   };
 
   meta = with lib; {
+    changelog = "https://github.com/Kludex/python-multipart/blob/${src.rev}/CHANGELOG.md";
     description = "Streaming multipart parser for Python";
-    homepage = "https://github.com/andrew-d/python-multipart";
+    homepage = "https://github.com/Kludex/python-multipart";
     license = licenses.asl20;
     maintainers = with maintainers; [ ris ];
   };
