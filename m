From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.neurokit2: fix
Date: Sun, 16 Feb 2025 00:42:11 +0000
Message-ID: <382454.patch.c1c622a84d99@nixpkgs.nixlore.dev>
In-Reply-To: <382454@nixpkgs.nixlore.dev>
References: <382454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382454/commits/c1c622a84d999f733dd27f4d34d02ce10958e259
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/neurokit2/default.nix      | 56 +++++++++++--------
 1 file changed, 33 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/neurokit2/default.nix b/pkgs/development/python-modules/neurokit2/default.nix
index acbfa7b94929..ebc3ceae150a 100644
--- a/pkgs/development/python-modules/neurokit2/default.nix
+++ b/pkgs/development/python-modules/neurokit2/default.nix
@@ -1,22 +1,26 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
   buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
   setuptools,
-  pytest,
-  scipy,
-  scikit-learn,
-  pandas,
+
+  # dependencies
   matplotlib,
+  numpy,
+  pandas,
   requests,
-  cvxopt,
-  biosppy,
-  pytest-cov-stub,
-  mock,
-  plotly,
+  scikit-learn,
+  scipy,
+
+  # tests
   astropy,
   coverage,
+  mock,
+  plotly,
+  pytest-cov-stub,
   pytestCheckHook,
 }:
 
@@ -34,22 +38,20 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace-fail '"pytest-runner"' '"pytest"'
+      --replace-fail '"pytest-runner", ' ""
   '';
 
   build-system = [
     setuptools
-    pytest
   ];
 
   dependencies = [
-    scipy
-    scikit-learn
-    pandas
     matplotlib
+    numpy
+    pandas
     requests
-    cvxopt
-    biosppy
+    scikit-learn
+    scipy
   ];
 
   nativeCheckInputs = [
@@ -68,25 +70,33 @@ buildPythonPackage rec {
 
   disabledTestPaths = [
     # Required dependencies not available in nixpkgs
-    "tests/tests_complexity.py"
-    "tests/tests_eeg.py"
-    "tests/tests_eog.py"
-    "tests/tests_ecg.py"
     "tests/tests_bio.py"
+    "tests/tests_complexity.py"
     "tests/tests_data.py"
-    "tests/tests_epochs.py"
+    "tests/tests_ecg.py"
+    "tests/tests_ecg_delineate.py"
     "tests/tests_ecg_findpeaks.py"
     "tests/tests_eda.py"
+    "tests/tests_eeg.py"
     "tests/tests_emg.py"
+    "tests/tests_eog.py"
+    "tests/tests_epochs.py"
     "tests/tests_hrv.py"
-    "tests/tests_rsp.py"
     "tests/tests_ppg.py"
+    "tests/tests_rsp.py"
     "tests/tests_signal.py"
 
     # Dependency is broken `mne-python`
     "tests/tests_microstates.py"
   ];
 
+  pytestFlagsArray = [
+    # Otherwise, test collection fails with:
+    # AttributeError: module 'scipy.ndimage._delegators' has no attribute '@py_builtins_signature'. Did you mean: 'grey_dilation_signature'?
+    # https://github.com/scipy/scipy/issues/22236
+    "--assert=plain"
+  ];
+
   pythonImportsCheck = [
     "neurokit2"
   ];
