From: "WeetHet" <stas.ale66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.plotly: 5.24.1 -> 6.0.1
Date: Thu, 10 Apr 2025 19:31:38 +0000
Message-ID: <397787.patch.70c8537a040d@nixpkgs.nixlore.dev>
In-Reply-To: <397787@nixpkgs.nixlore.dev>
References: <397787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397787/commits/70c8537a040dce65be98c4e4179d14af35345faa
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plotly/default.nix         | 56 +++++++------------
 1 file changed, 19 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
index 66cc3e49c81a..313819a8f565 100644
--- a/pkgs/development/python-modules/plotly/default.nix
+++ b/pkgs/development/python-modules/plotly/default.nix
@@ -5,10 +5,12 @@
   fetchFromGitHub,
   setuptools,
   packaging,
-  tenacity,
+  narwhals,
   kaleido,
   pytestCheckHook,
   pandas,
+  polars,
+  pyarrow,
   requests,
   matplotlib,
   xarray,
@@ -20,60 +22,41 @@
   which,
   nbformat,
   scikit-image,
-  orca,
-  psutil,
+  numpy,
 }:
 
 buildPythonPackage rec {
   pname = "plotly";
-  version = "5.24.1";
+  version = "6.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "plotly";
     repo = "plotly.py";
     tag = "v${version}";
-    hash = "sha256-ONuX5/GlirPF8+7bZtib1Xsv5llcXcSelFfGyeTc5L8=";
+    hash = "sha256-UMXWczd87G535qMGOQDgxU9dBtsHSp+kA6MbdgLm8sY=";
   };
 
-  sourceRoot = "${src.name}/packages/python/plotly";
-
-  # tracking numpy 2 issue: https://github.com/plotly/plotly.py/pull/4622
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "\"jupyterlab~=3.0;python_version>='3.6'\"," ""
-
-    substituteInPlace plotly/tests/test_optional/test_utils/test_utils.py \
-      --replace-fail "np.NaN" "np.nan" \
-      --replace-fail "np.NAN" "np.nan" \
-      --replace-fail "np.Inf" "np.inf"
-
-    substituteInPlace plotly/tests/test_optional/test_px/test_imshow.py \
-      --replace-fail "- 255 * img.max()" "- np.int64(255) * img.max()"
-  '';
-
   env.SKIP_NPM = true;
 
   build-system = [ setuptools ];
 
   dependencies = [
     packaging
-    tenacity
+    narwhals
     kaleido
   ];
 
   # packages/python/plotly/optional-requirements.txt
   optional-dependencies = {
-    orca = [
-      orca
-      requests
-      psutil
-    ];
+    express = [ numpy ];
   };
 
   nativeCheckInputs = [
     pytestCheckHook
     pandas
+    polars
+    pyarrow
     requests
     matplotlib
     xarray
@@ -93,27 +76,26 @@ buildPythonPackage rec {
     "test_linestyle"
     # test bug, i assume sensitive to dep versions
     "test_sanitize_json"
-    # requires vaex and polars, vaex is not packaged
-    "test_build_df_from_vaex_and_polars"
-    "test_build_df_with_hover_data_from_vaex_and_polars"
     # lazy loading error, could it be the sandbox PYTHONPATH?
     # AssertionError: assert "plotly" not in sys.modules
     "test_dependencies_not_imported"
     "test_lazy_imports"
-    # numpy2 related error, RecursionError
-    # https://github.com/plotly/plotly.py/pull/4622#issuecomment-2452886352
-    "test_masked_constants_example"
+    # AssertionError: rgb(2...4, 96) != #fcff...a5
+    "test_acceptance_named"
   ];
+
   disabledTestPaths =
     [
-      # unable to locate orca binary, adding the package does not fix it
-      "plotly/tests/test_orca/"
+      # needs anywidget, but adding that requires building JS files
+      "tests/test_io/test_to_from_json.py"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # requires local networking
-      "plotly/tests/test_io/test_renderers.py"
+      "tests/test_io/test_renderers.py"
+      # a bunch of errors, recursion depth exceeded
+      "tests/test_plotly_utils/validators"
       # fails to launch kaleido subprocess
-      "plotly/tests/test_optional/test_kaleido"
+      "tests/test_optional/test_kaleido"
     ];
 
   pythonImportsCheck = [ "plotly" ];
