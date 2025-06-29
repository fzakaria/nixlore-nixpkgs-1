From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pymatgen: 2025.1.24 -> 2025.6.24
Date: Sun, 29 Jun 2025 04:38:46 +0000
Message-ID: <420916.patch.9a9121b48398@nixpkgs.nixlore.dev>
In-Reply-To: <420916@nixpkgs.nixlore.dev>
References: <420916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420916/commits/9a9121b483985677221c605472542c82d4dc031e
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymatgen/default.nix          | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymatgen/default.nix b/pkgs/development/python-modules/pymatgen/default.nix
index 2ddaebe899d3..adb87f41b992 100644
--- a/pkgs/development/python-modules/pymatgen/default.nix
+++ b/pkgs/development/python-modules/pymatgen/default.nix
@@ -13,11 +13,13 @@
   glibcLocales,
 
   # dependencies
+  bibtexparser,
   joblib,
   matplotlib,
   monty,
   networkx,
   numpy,
+  orjson,
   palettable,
   pandas,
   plotly,
@@ -50,7 +52,7 @@
 
 buildPythonPackage rec {
   pname = "pymatgen";
-  version = "2025.1.24";
+  version = "2025.6.14";
   pyproject = true;
 
   disabled = pythonAtLeast "3.13";
@@ -59,7 +61,7 @@ buildPythonPackage rec {
     owner = "materialsproject";
     repo = "pymatgen";
     tag = "v${version}";
-    hash = "sha256-0P3/M6VI2RKPArMwXD95sjW7dYOTXxUeu4tOliN0IGk=";
+    hash = "sha256-HMYYhXT5k/EjG1sIBq/53K9ogeSk8ZEJQBrDHCgz+SA=";
   };
 
   build-system = [ setuptools ];
@@ -70,11 +72,13 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    bibtexparser
     joblib
     matplotlib
     monty
     networkx
     numpy
+    orjson
     palettable
     pandas
     plotly
@@ -116,6 +120,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pymatgen" ];
 
+  pytestFlagsArray = [
+    # We have not packaged moyopy yet.
+    "--deselect=tests/analysis/test_prototypes.py::test_get_protostructure_label_from_moyopy"
+  ];
+
   nativeCheckInputs = [
     addBinToPathHook
     pytestCheckHook
@@ -158,6 +167,9 @@ buildPythonPackage rec {
       "test_proj_bandstructure_plot"
       "test_structure"
       "test_structure_environments"
+
+      # attempt to insert nil object from objects[1]
+      "test_timer_10_2_7"
     ];
 
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
