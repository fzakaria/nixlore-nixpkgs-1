From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.ome-zarr: fix
Date: Fri, 14 Feb 2025 14:06:23 +0000
Message-ID: <382057.patch.3b988f718d39@nixpkgs.nixlore.dev>
In-Reply-To: <382057@nixpkgs.nixlore.dev>
References: <382057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382057/commits/3b988f718d397360bb3b4e8089bd533824f096ad
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ome-zarr/default.nix       | 27 ++++++++++++-------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/ome-zarr/default.nix b/pkgs/development/python-modules/ome-zarr/default.nix
index 7da0d0cad4e8..08d7a6857d4a 100644
--- a/pkgs/development/python-modules/ome-zarr/default.nix
+++ b/pkgs/development/python-modules/ome-zarr/default.nix
@@ -1,9 +1,13 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
-  pytestCheckHook,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
   aiohttp,
   dask,
   distributed,
@@ -11,9 +15,11 @@
   numpy,
   requests,
   scikit-image,
-  setuptools,
   toolz,
   zarr,
+
+  # tests
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -21,8 +27,6 @@ buildPythonPackage rec {
   version = "0.10.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "ome";
     repo = "ome-zarr-py";
@@ -32,21 +36,24 @@ buildPythonPackage rec {
 
   build-system = [
     setuptools
+    setuptools-scm
   ];
 
   dependencies = [
-    numpy
+    aiohttp
     dask
     distributed
-    zarr
     fsspec
-    aiohttp
+    numpy
     requests
     scikit-image
     toolz
+    zarr
   ] ++ fsspec.optional-dependencies.s3;
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   disabledTests = [
     # attempts to access network
@@ -90,7 +97,7 @@ buildPythonPackage rec {
   meta = {
     description = "Implementation of next-generation file format (NGFF) specifications for storing bioimaging data in the cloud";
     homepage = "https://pypi.org/project/ome-zarr";
-    changelog = "https://github.com/ome/ome-zarr-py/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/ome/ome-zarr-py/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.bsd2;
     maintainers = [ lib.maintainers.bcdarwin ];
     mainProgram = "ome_zarr";
