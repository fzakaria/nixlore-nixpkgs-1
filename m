From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.odc-stac: init at 0.3.11
Date: Thu, 13 Feb 2025 05:38:07 +0000
Message-ID: <381654.patch.74e5990bc730@nixpkgs.nixlore.dev>
In-Reply-To: <381654@nixpkgs.nixlore.dev>
References: <381654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381654/commits/74e5990bc730783a9d38ee7b215a0fdcedd97c97
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/odc-stac/default.nix       | 95 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/development/python-modules/odc-stac/default.nix

diff --git a/pkgs/development/python-modules/odc-stac/default.nix b/pkgs/development/python-modules/odc-stac/default.nix
new file mode 100644
index 000000000000..a5d9f8f94b31
--- /dev/null
+++ b/pkgs/development/python-modules/odc-stac/default.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  affine,
+  dask,
+  numpy,
+  odc-geo,
+  pandas,
+  pystac,
+  rasterio,
+  toolz,
+  xarray,
+
+  # optional-dependencies
+  botocore,
+
+  # tests
+  geopandas,
+  distributed,
+  pystac-client,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "odc-stac";
+  version = "0.3.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "opendatacube";
+    repo = "odc-stac";
+    tag = "v${version}";
+    hash = "sha256-uudBzxVGt3RW4ppDrFYfA9LMa2xPfs3FTBzVS19FjB4=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    affine
+    dask
+    numpy
+    odc-geo
+    pandas
+    pystac
+    rasterio
+    toolz
+    xarray
+  ];
+
+  optional-dependencies = {
+    botocore = [ botocore ];
+  };
+
+  nativeCheckInputs = [
+    geopandas
+    distributed
+    pystac-client
+    pytestCheckHook
+  ] ++ optional-dependencies.botocore;
+
+  pytestFlagsArray = [ "-m 'not network'" ];
+
+  disabledTests = [
+    # pystac href error (possible related to network)
+    "test_extract_md"
+    "test_parse_item"
+    "test_parse_item_no_proj"
+    # urllib url open error
+    "test_norm_geom"
+    "test_output_geobox"
+    "test_mem_reader"
+    "test_memreader_zarr"
+
+  ];
+
+  pythonImportsCheck = [
+    "odc.stac"
+  ];
+
+  meta = {
+    description = "Load STAC items into xarray Datasets.";
+    homepage = "https://github.com/opendatacube/odc-stac/";
+    changelog = "https://github.com/opendatacube/odc-stac/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ daspk04 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b6c5cbe3a6b..407966a91eca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9650,6 +9650,8 @@ self: super: with self; {
 
   odc-geo = callPackage ../development/python-modules/odc-geo { };
 
+  odc-stac = callPackage ../development/python-modules/odc-stac { };
+
   oddsprout = callPackage ../development/python-modules/oddsprout { };
 
   odfpy = callPackage ../development/python-modules/odfpy { };
