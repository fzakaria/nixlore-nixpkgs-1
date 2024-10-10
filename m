From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.plotly: 5.24.0 -> 5.24.1
Date: Thu, 10 Oct 2024 13:01:17 +0000
Message-ID: <347732.patch.a93e868b79d0@nixpkgs.nixlore.dev>
In-Reply-To: <347732@nixpkgs.nixlore.dev>
References: <347732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347732/commits/a93e868b79d01c210a6295a486a84150bfb0c6f6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/plotly/plotly.py/compare/refs/tags/v5.24.0...v5.24.1

Changelog: https://github.com/plotly/plotly.py/blob/master/CHANGELOG.md
---
 .../python-modules/plotly/default.nix         | 58 +++++++++++--------
 1 file changed, 34 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
index 8bd265181aa1..f10932b8760f 100644
--- a/pkgs/development/python-modules/plotly/default.nix
+++ b/pkgs/development/python-modules/plotly/default.nix
@@ -2,37 +2,43 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
+
+  # dependencies
+  kaleido,
   packaging,
   tenacity,
-  kaleido,
-  pytestCheckHook,
-  pandas,
-  requests,
+
+  # tests
+  ipython,
+  ipywidgets,
   matplotlib,
-  xarray,
+  nbformat,
+  orca,
+  pandas,
   pillow,
-  scipy,
   psutil,
+  pytestCheckHook,
+  requests,
+  scikit-image,
+  scipy,
   statsmodels,
-  ipython,
-  ipywidgets,
   which,
-  orca,
-  nbformat,
-  scikit-image,
+  xarray,
 }:
 
 buildPythonPackage rec {
   pname = "plotly";
-  version = "5.24.0";
+  version = "5.24.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "plotly";
     repo = "plotly.py";
     rev = "refs/tags/v${version}";
-    hash = "sha256-frSUybQxst4wG8g8U43Nay9dYCUXuR3dBealwPVyFdI=";
+    hash = "sha256-ONuX5/GlirPF8+7bZtib1Xsv5llcXcSelFfGyeTc5L8=";
   };
 
   sourceRoot = "${src.name}/packages/python/plotly";
@@ -47,30 +53,34 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
+    kaleido
     packaging
     tenacity
-    kaleido
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
-    pandas
-    requests
+    ipython
+    ipywidgets
     matplotlib
-    xarray
+    nbformat
+    orca
+    pandas
     pillow
-    scipy
     psutil
+    pytestCheckHook
+    requests
+    scikit-image
+    scipy
     statsmodels
-    ipython
-    ipywidgets
     which
-    orca
-    nbformat
-    scikit-image
+    xarray
   ];
 
   disabledTests = [
+    # Require unpackaged `vaex`
+    "test_build_df_with_hover_data_from_vaex_and_polars"
+    "test_build_df_from_vaex_and_polars"
+
     # FAILED plotly/matplotlylib/mplexporter/tests/test_basic.py::test_legend_dots - AssertionError: assert '3' == '2'
     "test_legend_dots"
     # FAILED plotly/matplotlylib/mplexporter/tests/test_utils.py::test_linestyle - AssertionError:
