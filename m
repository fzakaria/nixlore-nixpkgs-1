From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.odc-loader: init at 0.5.1
Date: Sat, 05 Apr 2025 09:38:57 +0000
Message-ID: <396276.patch.ef5b009e1850@nixpkgs.nixlore.dev>
In-Reply-To: <396276@nixpkgs.nixlore.dev>
References: <396276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396276/commits/ef5b009e185089b51f20f8f4b71f036b07ac5846
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/odc-loader/default.nix     | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/odc-loader/default.nix

diff --git a/pkgs/development/python-modules/odc-loader/default.nix b/pkgs/development/python-modules/odc-loader/default.nix
new file mode 100644
index 000000000000..a970591f199e
--- /dev/null
+++ b/pkgs/development/python-modules/odc-loader/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  flit,
+  setuptools,
+
+  # dependencies
+  dask,
+  numpy,
+  odc-geo,
+  rasterio,
+  xarray,
+
+  # optional-dependencies
+  botocore,
+  zarr,
+
+  # tests
+  geopandas,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "odc-loader";
+  version = "0.5.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "opendatacube";
+    repo = "odc-loader";
+    tag = "v${version}";
+    hash = "sha256-yBCityE9e29wUnPuD09MTeyyVY/o9X/1lUq3Su8sd6g=";
+  };
+
+  build-system = [
+    flit
+  ];
+
+  dependencies = [
+    dask
+    numpy
+    odc-geo
+    rasterio
+    xarray
+  ];
+
+  optional-dependencies = {
+    botocore = [ botocore ];
+    zarr = [ zarr ];
+    all = lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "all") optional-dependencies));
+  };
+
+  nativeCheckInputs = [
+    geopandas
+    pytestCheckHook
+  ] ++ optional-dependencies.all;
+
+  disabledTests = [
+    # Require internet access
+    "test_mem_reader"
+    "test_memreader_zarr"
+  ];
+
+  pythonImportsCheck = [
+    "odc.loader"
+  ];
+
+  meta = {
+    description = "Tools for constructing xarray objects from parsed metadata";
+    homepage = "https://github.com/opendatacube/odc-loader/";
+    changelog = "https://github.com/opendatacube/odc-loader/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ daspk04 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1e8eabcad039..0b82934d8f7d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10036,6 +10036,8 @@ self: super: with self; {
 
   odc-geo = callPackage ../development/python-modules/odc-geo { };
 
+  odc-loader = callPackage ../development/python-modules/odc-loader { };
+
   odc-stac = callPackage ../development/python-modules/odc-stac { };
 
   oddsprout = callPackage ../development/python-modules/oddsprout { };
