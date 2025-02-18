From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.stumpy: mark as broken on aarch64-linux
Date: Tue, 18 Feb 2025 23:40:01 +0000
Message-ID: <383200.patch.91d63d47b4f7@nixpkgs.nixlore.dev>
In-Reply-To: <383200@nixpkgs.nixlore.dev>
References: <383200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383200/commits/91d63d47b4f77d20de51dce780bb6a17962f50eb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stumpy/default.nix         | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/stumpy/default.nix b/pkgs/development/python-modules/stumpy/default.nix
index 9e6c11b17283..383325b15e0b 100644
--- a/pkgs/development/python-modules/stumpy/default.nix
+++ b/pkgs/development/python-modules/stumpy/default.nix
@@ -2,16 +2,21 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
   setuptools-scm,
+
+  # dependencies
+  numba,
   numpy,
   scipy,
-  numba,
-  pandas,
+
+  # tests
   dask,
   distributed,
+  pandas,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -19,8 +24,6 @@ buildPythonPackage rec {
   version = "1.13.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "TDAmeritrade";
     repo = "stumpy";
@@ -34,15 +37,15 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    numba
     numpy
     scipy
-    numba
   ];
 
   nativeCheckInputs = [
-    pandas
     dask
     distributed
+    pandas
     pytestCheckHook
   ];
 
@@ -56,9 +59,14 @@ buildPythonPackage rec {
 
   meta = {
     description = "Library that can be used for a variety of time series data mining tasks";
-    changelog = "https://github.com/TDAmeritrade/stumpy/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/TDAmeritrade/stumpy/blob/v${version}/CHANGELOG.md";
     homepage = "https://github.com/TDAmeritrade/stumpy";
     license = lib.licenses.bsd3;
     maintainers = [ ];
+    badPlatforms = [
+      # Multiple tests fail with:
+      # Segmentation fault (core dumped)
+      "aarch64-linux"
+    ];
   };
 }
