From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pymatgen: 2025.1.9 -> 2025.1.24
Date: Sun, 16 Feb 2025 21:17:35 +0000
Message-ID: <382662.patch.da7acd9e7890@nixpkgs.nixlore.dev>
In-Reply-To: <382662@nixpkgs.nixlore.dev>
References: <382662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382662/commits/da7acd9e78909f5fabf1edebcee61580735b8712
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/materialsproject/pymatgen/compare/refs/tags/v2025.1.9...v2025.1.24

Changelog: https://github.com/materialsproject/pymatgen/releases/tag/v2025.1.24
---
 .../python-modules/pymatgen/default.nix       | 129 ++++++++++++++----
 1 file changed, 103 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/pymatgen/default.nix b/pkgs/development/python-modules/pymatgen/default.nix
index 4b7e3850ad73..2ddaebe899d3 100644
--- a/pkgs/development/python-modules/pymatgen/default.nix
+++ b/pkgs/development/python-modules/pymatgen/default.nix
@@ -1,46 +1,65 @@
 {
   lib,
-  ase,
+  stdenv,
   buildPythonPackage,
-  cython,
+  pythonAtLeast,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # nativeBuildInputs
+  cython,
   glibcLocales,
+
+  # dependencies
   joblib,
   matplotlib,
   monty,
   networkx,
-  oldest-supported-numpy,
+  numpy,
   palettable,
   pandas,
   plotly,
   pybtex,
-  pydispatcher,
-  pytest-xdist,
-  pytestCheckHook,
-  pythonOlder,
   requests,
   ruamel-yaml,
   scipy,
-  seekpath,
-  setuptools,
   spglib,
   sympy,
   tabulate,
+  tqdm,
   uncertainties,
+
+  # optional-dependencies
+  netcdf4,
+  ase,
+  pytest,
+  pytest-cov,
+  invoke,
+  sphinx,
+  sphinx-rtd-theme,
+  numba,
+  vtk,
+
+  # tests
+  addBinToPathHook,
+  pytest-xdist,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pymatgen";
-  version = "2025.1.9";
+  version = "2025.1.24";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonAtLeast "3.13";
 
   src = fetchFromGitHub {
     owner = "materialsproject";
     repo = "pymatgen";
     tag = "v${version}";
-    hash = "sha256-mbXnuqgve8YjktJ2PSaMNk8ADioaGe+W12bYm/chpzE=";
+    hash = "sha256-0P3/M6VI2RKPArMwXD95sjW7dYOTXxUeu4tOliN0IGk=";
   };
 
   build-system = [ setuptools ];
@@ -51,49 +70,107 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    joblib
     matplotlib
     monty
     networkx
-    oldest-supported-numpy
+    numpy
     palettable
     pandas
     plotly
     pybtex
-    pydispatcher
     requests
     ruamel-yaml
     scipy
     spglib
     sympy
     tabulate
+    tqdm
     uncertainties
   ];
 
   optional-dependencies = {
+    abinit = [ netcdf4 ];
     ase = [ ase ];
-    joblib = [ joblib ];
-    seekpath = [ seekpath ];
+    ci = [
+      pytest
+      pytest-cov
+      # pytest-split
+    ];
+    docs = [
+      invoke
+      sphinx
+      # sphinx_markdown_builder
+      sphinx-rtd-theme
+    ];
+    electronic_structure = [
+      # fdint
+    ];
+    mlp = [
+      # chgnet
+      # matgl
+    ];
+    numba = [ numba ];
+    vis = [ vtk ];
   };
 
+  pythonImportsCheck = [ "pymatgen" ];
+
   nativeCheckInputs = [
+    addBinToPathHook
     pytestCheckHook
     pytest-xdist
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
-  preCheck = ''
+  preCheck =
     # ensure tests can find these
-    export PMG_TEST_FILES_DIR="$(realpath ./tests/files)"
-    # some tests cover the command-line scripts
-    export PATH=$out/bin:$PATH
-  '';
+    ''
+      export PMG_TEST_FILES_DIR="$(realpath ./tests/files)"
+    '';
 
-  pythonImportsCheck = [ "pymatgen" ];
+  disabledTests =
+    [
+      # Flaky
+      "test_numerical_eos_values"
+      "test_pca"
+      "test_static_si_no_kgrid"
+      "test_thermal_conductivity"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+      # AttributeError: 'NoneType' object has no attribute 'items'
+      "test_mean_field"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Fatal Python error: Aborted
+      # matplotlib/backend_bases.py", line 2654 in create_with_canvas
+      "test_angle"
+      "test_as_dict_from_dict"
+      "test_attributes"
+      "test_basic"
+      "test_core_state_eigen"
+      "test_eos_func"
+      "test_get_info_cohps_to_neighbors"
+      "test_get_plot"
+      "test_get_point_group_operations"
+      "test_matplotlib_plots"
+      "test_ph_plot_w_gruneisen"
+      "test_plot"
+      "test_proj_bandstructure_plot"
+      "test_structure"
+      "test_structure_environments"
+    ];
+
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Crash when running the pmg command
+    # Critical error: required built-in appearance SystemAppearance not found
+    "tests/cli/test_pmg_plot.py"
+  ];
 
-  meta = with lib; {
+  meta = {
     description = "Robust materials analysis code that defines core object representations for structures and molecules";
     homepage = "https://pymatgen.org/";
-    changelog = "https://github.com/materialsproject/pymatgen/releases/tag/${src.tag}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ psyanticy ];
+    changelog = "https://github.com/materialsproject/pymatgen/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ psyanticy ];
   };
 }
