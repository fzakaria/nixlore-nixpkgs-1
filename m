From: "WeetHet" <stas.ale66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python312Packages.pymatgen: 2025.1.9 -> 2025.4.10
Date: Thu, 10 Apr 2025 19:31:43 +0000
Message-ID: <397787.patch.024d80abac12@nixpkgs.nixlore.dev>
In-Reply-To: <397787@nixpkgs.nixlore.dev>
References: <397787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397787/commits/024d80abac12d0ec1a1035959e3490794e75622f
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/materialsproject/pymatgen/compare/refs/tags/v2025.1.24...v2025.4.10
Changelog: https://github.com/materialsproject/pymatgen/releases/tag/v2025.4.10
---
 pkgs/development/python-modules/pymatgen/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymatgen/default.nix b/pkgs/development/python-modules/pymatgen/default.nix
index 2ddaebe899d3..235e5de1f079 100644
--- a/pkgs/development/python-modules/pymatgen/default.nix
+++ b/pkgs/development/python-modules/pymatgen/default.nix
@@ -50,7 +50,7 @@
 
 buildPythonPackage rec {
   pname = "pymatgen";
-  version = "2025.1.24";
+  version = "2025.4.10";
   pyproject = true;
 
   disabled = pythonAtLeast "3.13";
@@ -59,7 +59,7 @@ buildPythonPackage rec {
     owner = "materialsproject";
     repo = "pymatgen";
     tag = "v${version}";
-    hash = "sha256-0P3/M6VI2RKPArMwXD95sjW7dYOTXxUeu4tOliN0IGk=";
+    hash = "sha256-r8PftCOv2z8lVgBHjCtzuECQYSzKsLCPXkB/gFFhk4I=";
   };
 
   build-system = [ setuptools ];
@@ -135,6 +135,9 @@ buildPythonPackage rec {
       "test_pca"
       "test_static_si_no_kgrid"
       "test_thermal_conductivity"
+
+      # Needs moyopy, not packaged
+      "get_protostructure_label_from_moyopy"
     ]
     ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
       # AttributeError: 'NoneType' object has no attribute 'items'
@@ -158,6 +161,10 @@ buildPythonPackage rec {
       "test_proj_bandstructure_plot"
       "test_structure"
       "test_structure_environments"
+
+      # RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
+      "test_timer"
+      "test_timer_10_2_7"
     ];
 
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
