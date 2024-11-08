From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pandera: init at 0.20.4
Date: Fri, 08 Nov 2024 04:14:59 +0000
Message-ID: <354391.patch.093faf756d38@nixpkgs.nixlore.dev>
In-Reply-To: <354391@nixpkgs.nixlore.dev>
References: <354391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354391/commits/093faf756d382827f9f8688e8be189a73eb168da
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pandera/default.nix        | 132 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 134 insertions(+)
 create mode 100644 pkgs/development/python-modules/pandera/default.nix

diff --git a/pkgs/development/python-modules/pandera/default.nix b/pkgs/development/python-modules/pandera/default.nix
new file mode 100644
index 000000000000..31e05dfc9e0f
--- /dev/null
+++ b/pkgs/development/python-modules/pandera/default.nix
@@ -0,0 +1,132 @@
+{
+  stdenv,
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  multimethod,
+  numpy,
+  packaging,
+  pandas,
+  pydantic,
+  typeguard,
+  typing-inspect,
+  wrapt,
+  # test
+  joblib,
+  pyarrow,
+  pytestCheckHook,
+  pytest-asyncio,
+  # optional dependencies
+  black,
+  dask,
+  fastapi,
+  geopandas,
+  hypothesis,
+  pandas-stubs,
+  polars,
+  pyyaml,
+  scipy,
+  shapely,
+}:
+
+buildPythonPackage rec {
+  pname = "pandera";
+  version = "0.20.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "unionai-oss";
+    repo = "pandera";
+    tag = "v${version}";
+    hash = "sha256-VetLfZlBWok7Mr1jxlHHjDH/D5xEsPFWQtX/hrvobgQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    multimethod
+    numpy
+    packaging
+    pandas
+    pydantic
+    typeguard
+    typing-inspect
+    wrapt
+  ];
+
+  optional-dependencies =
+    let
+      dask-dataframe = [ dask ] ++ dask.optional-dependencies.dataframe;
+      extras = {
+        strategies = [ hypothesis ];
+        hypotheses = [ scipy ];
+        io = [
+          pyyaml
+          black
+          #frictionless # not in nixpkgs
+        ];
+        # pyspark expression does not define optional-dependencies.connect:
+        #pyspark = [ pyspark ] ++ pyspark.optional-dependencies.connect;
+        # modin not in nixpkgs:
+        #modin = [
+        #  modin
+        #  ray
+        #] ++ dask-dataframe;
+        #modin-ray = [
+        #  modin
+        #  ray
+        #];
+        #modin-dask = [
+        #  modin
+        #] ++ dask-dataframe;
+        dask = dask-dataframe;
+        mypy = [ pandas-stubs ];
+        fastapi = [ fastapi ];
+        geopandas = [
+          geopandas
+          shapely
+        ];
+        polars = [ polars ];
+      };
+    in
+    extras // { all = lib.concatLists (lib.attrValues extras); };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    joblib
+    pyarrow
+  ] ++ optional-dependencies.all;
+
+  disabledTestPaths = [
+    "tests/fastapi/test_app.py" # tries to access network
+    "tests/core/test_docs_setting_column_widths.py" # tests doc generation, requires sphinx
+    "tests/modin" # requires modin, not in nixpkgs
+    "tests/mypy/test_static_type_checking.py" # some typing failures
+    "tests/pyspark" # requires spark
+  ];
+
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # OOM error on ofborg:
+    "test_engine_geometry_coerce_crs"
+    # pandera.errors.SchemaError: Error while coercing 'geometry' to type geometry
+    "test_schema_dtype_crs_with_coerce"
+  ];
+
+  pythonImportsCheck = [
+    "pandera"
+    "pandera.api"
+    "pandera.config"
+    "pandera.dtypes"
+    "pandera.engines"
+  ];
+
+  meta = {
+    description = "Light-weight, flexible, and expressive statistical data testing library";
+    homepage = "https://pandera.readthedocs.io";
+    changelog = "https://github.com/unionai-oss/pandera/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a1594fc20648..70bb98835871 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9949,6 +9949,8 @@ self: super: with self; {
 
   pandas-datareader = callPackage ../development/python-modules/pandas-datareader { };
 
+  pandera = callPackage ../development/python-modules/pandera { };
+
   pandoc-attributes = callPackage ../development/python-modules/pandoc-attributes { };
 
   pandoc-latex-environment = callPackage ../development/python-modules/pandoc-latex-environment { };
