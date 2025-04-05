From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.odc-stac: 0.3.11 -> 0.4.0rc2
Date: Sat, 05 Apr 2025 12:47:30 +0000
Message-ID: <396325.patch.d4be6588672f@nixpkgs.nixlore.dev>
In-Reply-To: <396325@nixpkgs.nixlore.dev>
References: <396325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396325/commits/d4be6588672fc8e0a5636658f1662b5947dc0490
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/odc-stac/default.nix       | 22 +++++--------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/odc-stac/default.nix b/pkgs/development/python-modules/odc-stac/default.nix
index 5a55132db317..f4b3fa4a1214 100644
--- a/pkgs/development/python-modules/odc-stac/default.nix
+++ b/pkgs/development/python-modules/odc-stac/default.nix
@@ -4,13 +4,14 @@
   fetchFromGitHub,
 
   # build-system
-  setuptools,
+  hatchling,
 
   # dependencies
   affine,
   dask,
   numpy,
   odc-geo,
+  odc-loader,
   pandas,
   pystac,
   rasterio,
@@ -29,27 +30,18 @@
 
 buildPythonPackage rec {
   pname = "odc-stac";
-  version = "0.3.11";
+  version = "0.4.0rc2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "opendatacube";
     repo = "odc-stac";
     tag = "v${version}";
-    hash = "sha256-uudBzxVGt3RW4ppDrFYfA9LMa2xPfs3FTBzVS19FjB4=";
+    hash = "sha256-I25qAJEryYaYO7KIVIoTlgzLS6PWkNG6b4NFyhghyKQ=";
   };
 
-  # ImportError: cannot import name 'quote' from 'dask.base'
-  # https://github.com/dask/dask/issues/11843
-  postPatch = ''
-    substituteInPlace odc/loader/_builder.py \
-      --replace-fail \
-        "from dask.base import quote, tokenize" \
-        "from dask.base import tokenize; from dask.core import quote"
-  '';
-
   build-system = [
-    setuptools
+    hatchling
   ];
 
   dependencies = [
@@ -57,6 +49,7 @@ buildPythonPackage rec {
     dask
     numpy
     odc-geo
+    odc-loader
     pandas
     pystac
     rasterio
@@ -85,9 +78,6 @@ buildPythonPackage rec {
     # urllib url open error
     "test_norm_geom"
     "test_output_geobox"
-    "test_mem_reader"
-    "test_memreader_zarr"
-
   ];
 
   pythonImportsCheck = [
