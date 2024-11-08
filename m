From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.stumpy: fix build
Date: Fri, 08 Nov 2024 16:58:00 +0000
Message-ID: <354540.patch.9479182a74ac@nixpkgs.nixlore.dev>
In-Reply-To: <354540@nixpkgs.nixlore.dev>
References: <354540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354540/commits/9479182a74ac9ad1b0fc494e44aa035016b10fd0
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stumpy/default.nix            | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/stumpy/default.nix b/pkgs/development/python-modules/stumpy/default.nix
index 5b6b4c31c913..03d5e87e8e4c 100644
--- a/pkgs/development/python-modules/stumpy/default.nix
+++ b/pkgs/development/python-modules/stumpy/default.nix
@@ -2,6 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
   numpy,
   scipy,
   numba,
@@ -15,7 +17,7 @@
 buildPythonPackage rec {
   pname = "stumpy";
   version = "1.13.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -26,7 +28,12 @@ buildPythonPackage rec {
     hash = "sha256-S+Rb6pHphXfbqz4VMnN1p7ZrlWB/g7XCdy/T5/Q8VD8=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
     numpy
     scipy
     numba
@@ -47,10 +54,11 @@ buildPythonPackage rec {
     "tests/test_core.py"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Library that can be used for a variety of time series data mining tasks";
+    changelog = "https://github.com/TDAmeritrade/stumpy/blob/${src.rev}/CHANGELOG.md";
     homepage = "https://github.com/TDAmeritrade/stumpy";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     maintainers = [ ];
   };
 }
