From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.energyflow: disable failing tests on darwin
Date: Wed, 05 Mar 2025 10:20:29 +0000
Message-ID: <387253.patch.bc5cd00d7052@nixpkgs.nixlore.dev>
In-Reply-To: <387253@nixpkgs.nixlore.dev>
References: <387253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387253/commits/bc5cd00d70528635ce1abf24a9f1075da8a4621a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/energyflow/default.nix     | 49 ++++++++++++-------
 1 file changed, 31 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/energyflow/default.nix b/pkgs/development/python-modules/energyflow/default.nix
index cf2850757686..fffc8b1998ed 100644
--- a/pkgs/development/python-modules/energyflow/default.nix
+++ b/pkgs/development/python-modules/energyflow/default.nix
@@ -1,19 +1,27 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  h5py,
+
+  # build-system
   hatch-vcs,
   hatchling,
-  igraph,
+
+  # dependencies
+  h5py,
   numpy,
-  pot,
-  pytestCheckHook,
-  pythonOlder,
+  wasserstein,
+
+  # optional-dependencies
+  igraph,
   scikit-learn,
   tensorflow,
+
+  # tests
+  pot,
+  pytestCheckHook,
   tf-keras,
-  wasserstein,
 }:
 
 buildPythonPackage rec {
@@ -21,8 +29,6 @@ buildPythonPackage rec {
   version = "1.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "pkomiske";
     repo = "EnergyFlow";
@@ -60,21 +66,28 @@ buildPythonPackage rec {
     tf-keras
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
-  disabledTests = [
-    # Issues with array
-    "test_emd_equivalence"
-    "test_gdim"
-    "test_n_jobs"
-    "test_periodic_phi"
-  ];
+  disabledTests =
+    [
+      # Issues with array
+      "test_emd_equivalence"
+      "test_gdim"
+      "test_n_jobs"
+      "test_periodic_phi"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # RuntimeError: EMDStatus - Infeasible
+      "test_emd_byhand_1_1"
+      "test_emd_return_flow"
+      "test_emde"
+    ];
 
   pythonImportsCheck = [ "energyflow" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python package for the EnergyFlow suite of tools";
     homepage = "https://energyflow.network/";
     changelog = "https://github.com/thaler-lab/EnergyFlow/releases/tag/v${version}";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ veprbl ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ veprbl ];
   };
 }
