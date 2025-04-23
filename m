From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rioxarray: 0.18.2 -> 0.19.0
Date: Wed, 23 Apr 2025 09:26:57 +0000
Message-ID: <401079.patch.904bb6711c33@nixpkgs.nixlore.dev>
In-Reply-To: <401079@nixpkgs.nixlore.dev>
References: <401079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401079/commits/904bb6711c331350ac6fbf252475856cef471adb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/corteva/rioxarray/compare/refs/tags/0.18.2...refs/tags/0.19.0

Changelog: https://github.com/corteva/rioxarray/releases/tag/0.19.0
---
 .../python-modules/rioxarray/default.nix      | 29 ++++++++++---------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/rioxarray/default.nix b/pkgs/development/python-modules/rioxarray/default.nix
index 483598a8d7f6..834f206d002e 100644
--- a/pkgs/development/python-modules/rioxarray/default.nix
+++ b/pkgs/development/python-modules/rioxarray/default.nix
@@ -1,17 +1,18 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
 
   # build-system
   setuptools,
+
   # dependencies
   numpy,
   packaging,
   pyproj,
   rasterio,
   xarray,
+
   # tests
   dask,
   netcdf4,
@@ -21,15 +22,14 @@
 
 buildPythonPackage rec {
   pname = "rioxarray";
-  version = "0.18.2";
+  version = "0.19.0";
   pyproject = true;
-  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "corteva";
     repo = "rioxarray";
     tag = version;
-    hash = "sha256-HNtMLY83e6MQakIlmsJohmhjDWiM5/hqq25qSY1dPBw=";
+    hash = "sha256-tNcBuMyBVDVPbmujfn4WauquutOEn727lxcR19hfyuE=";
   };
 
   build-system = [ setuptools ];
@@ -49,21 +49,22 @@ buildPythonPackage rec {
   ];
 
   disabledTests =
-    [ "test_clip_geojson__no_drop" ]
-    ++ lib.optionals
-      (stdenv.hostPlatform.system == "aarch64-linux" || stdenv.hostPlatform.system == "aarch64-darwin")
-      [
-        # numerical errors
-        "test_clip_geojson"
-        "test_open_rasterio_mask_chunk_clip"
-      ];
+    [
+      # AssertionError: assert 535727386 == 535691205
+      "test_clip_geojson__no_drop"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+      # numerical errors
+      "test_clip_geojson"
+      "test_open_rasterio_mask_chunk_clip"
+    ];
 
   pythonImportsCheck = [ "rioxarray" ];
 
   meta = {
-    description = "geospatial xarray extension powered by rasterio";
+    description = "Geospatial xarray extension powered by rasterio";
     homepage = "https://corteva.github.io/rioxarray/";
-    changelog = "https://github.com/corteva/rioxarray/releases/tag/${src.tag}";
+    changelog = "https://github.com/corteva/rioxarray/releases/tag/${version}";
     license = lib.licenses.asl20;
     maintainers = lib.teams.geospatial.members;
   };
