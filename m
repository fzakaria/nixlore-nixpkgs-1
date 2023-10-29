From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3Packages.pyproj: refactor to pytestCheckXfailHook, increase test coverage
Date: Sun, 29 Oct 2023 14:21:58 +0000
Message-ID: <264175.patch.8362e8e9d388@nixpkgs.nixlore.dev>
In-Reply-To: <264175@nixpkgs.nixlore.dev>
References: <264175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264175/commits/8362e8e9d3885f2b068acc710182caf159e099f1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyproj/default.nix         | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pyproj/default.nix b/pkgs/development/python-modules/pyproj/default.nix
index 0d77ed937cf1..359f58a9bd4a 100644
--- a/pkgs/development/python-modules/pyproj/default.nix
+++ b/pkgs/development/python-modules/pyproj/default.nix
@@ -6,7 +6,7 @@
 , pythonOlder
 , substituteAll
 , cython
-, pytestCheckHook
+, pytestCheckXfailHook
 , mock
 , certifi
 , numpy
@@ -44,7 +44,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
+    pytestCheckXfailHook
     mock
     numpy
     shapely
@@ -63,25 +63,12 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # The following tests try to access network and end up with a URLError
-    "test__load_grid_geojson_old_file"
-    "test_get_transform_grid_list"
-    "test_get_transform_grid_list__area_of_use"
-    "test_get_transform_grid_list__bbox__antimeridian"
-    "test_get_transform_grid_list__bbox__out_of_bounds"
-    "test_get_transform_grid_list__contains"
-    "test_get_transform_grid_list__file"
-    "test_get_transform_grid_list__source_id"
+    # Runs shell command 'sync' which requires network
     "test_sync__area_of_use__list"
     "test_sync__bbox__list"
     "test_sync__bbox__list__exclude_world_coverage"
-    "test_sync__download_grids"
     "test_sync__file__list"
     "test_sync__source_id__list"
-    "test_sync_download"
-    "test_sync_download__directory"
-    "test_sync_download__system_directory"
-    "test_transformer_group__download_grids"
   ];
 
   pythonImportsCheck = [
