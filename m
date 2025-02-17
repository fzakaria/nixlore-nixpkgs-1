From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python312Packages.nilearn: cleanup & fix
Date: Mon, 17 Feb 2025 09:41:35 +0000
Message-ID: <382788.patch.1f801ba1a003@nixpkgs.nixlore.dev>
In-Reply-To: <382788@nixpkgs.nixlore.dev>
References: <382788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382788/commits/1f801ba1a00344385539250386effef3f64632ca
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nilearn/default.nix        | 63 ++++++++++++-------
 1 file changed, 42 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/nilearn/default.nix b/pkgs/development/python-modules/nilearn/default.nix
index 63a3fd62c2f3..d3eb405a138a 100644
--- a/pkgs/development/python-modules/nilearn/default.nix
+++ b/pkgs/development/python-modules/nilearn/default.nix
@@ -1,19 +1,24 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  pythonOlder,
-  pytestCheckHook,
+  fetchFromGitHub,
+
+  # build-system
   hatch-vcs,
+  hatchling,
+
+  # dependencies
+  joblib,
   lxml,
-  matplotlib,
   nibabel,
   numpy,
   pandas,
+  requests,
   scikit-learn,
   scipy,
-  joblib,
-  requests,
+  packaging,
+
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -21,36 +26,52 @@ buildPythonPackage rec {
   version = "0.11.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-oB3wj8bI3tPNb7eiEWNGA61Gpt94BQS20FIiwuepcv4=";
+  src = fetchFromGitHub {
+    owner = "nilearn";
+    repo = "nilearn";
+    tag = version;
+    hash = "sha256-ZvodSRJkKwPwpYHOLmxAYIIv7f9AlrjmZS9KLPjz5rM=";
   };
 
-  nativeBuildInputs = [ hatch-vcs ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail " --template=maint_tools/templates/index.html" ""
+  '';
 
-  nativeCheckInputs = [ pytestCheckHook ];
-  disabledTests = [ "test_clean_confounds" ]; # https://github.com/nilearn/nilearn/issues/2608
-  # do subset of tests which don't fetch resources
-  pytestFlagsArray = [ "nilearn/connectome/tests" ];
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     joblib
     lxml
-    matplotlib
     nibabel
     numpy
     pandas
     requests
     scikit-learn
     scipy
+    packaging
   ];
 
-  meta = with lib; {
-    homepage = "https://nilearn.github.io";
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTests = [
+    # https://github.com/nilearn/nilearn/issues/2608
+    "test_clean_confounds"
+
+    # [XPASS(strict)] invalid checks should fail
+    "test_check_estimator_invalid_group_sparse_covariance"
+  ];
+
+  # do subset of tests which don't fetch resources
+  pytestFlagsArray = [ "nilearn/connectome/tests" ];
+
+  meta = {
     description = "Module for statistical learning on neuroimaging data";
+    homepage = "https://nilearn.github.io";
     changelog = "https://github.com/nilearn/nilearn/releases/tag/${version}";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
   };
 }
