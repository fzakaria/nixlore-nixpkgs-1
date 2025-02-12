From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312.cnvkit: cleanup & fix
Date: Wed, 12 Feb 2025 23:09:45 +0000
Message-ID: <381588.patch.ae0ca1c65a0b@nixpkgs.nixlore.dev>
In-Reply-To: <381588@nixpkgs.nixlore.dev>
References: <381588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381588/commits/ae0ca1c65a0b1253ff3c3625f199bf0ebb590c45
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cnvkit/default.nix         | 94 ++++++++++---------
 1 file changed, 51 insertions(+), 43 deletions(-)

diff --git a/pkgs/development/python-modules/cnvkit/default.nix b/pkgs/development/python-modules/cnvkit/default.nix
index 168ba0b0882b..4911f8b004cd 100644
--- a/pkgs/development/python-modules/cnvkit/default.nix
+++ b/pkgs/development/python-modules/cnvkit/default.nix
@@ -1,31 +1,31 @@
 {
   lib,
-  fetchFromGitHub,
-  rPackages,
   buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+
+  # dependencies
+  R,
   biopython,
+  matplotlib,
   numpy,
-  scipy,
-  scikit-learn,
   pandas,
-  matplotlib,
-  reportlab,
-  pysam,
-  future,
-  pillow,
   pomegranate,
   pyfaidx,
-  python,
-  pythonOlder,
-  R,
+  pysam,
+  rPackages,
+  reportlab,
+  scikit-learn,
+  scipy,
+
+  # tests
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "cnvkit";
   version = "0.9.12";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "etal";
@@ -34,50 +34,58 @@ buildPythonPackage rec {
     hash = "sha256-ZdE3EUNZpEXRHTRKwVhuj3BWQWczpdFbg4pVr0+AHiQ=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-numpy2-compat";
+      url = "https://github.com/etal/cnvkit/commit/5cb6aeaf40ea5572063cf9914c456c307b7ddf7a.patch";
+      hash = "sha256-VwGAMGKuX2Kx9xL9GX/PB94/7LkT0dSLbWIfVO8F9NI=";
+    })
+  ];
+
+  pythonRelaxDeps = [
+    # https://github.com/etal/cnvkit/issues/815
+    "pomegranate"
+  ];
+
+  # Numpy 2 compatibility
   postPatch = ''
-    # see https://github.com/etal/cnvkit/issues/589
-    substituteInPlace setup.py \
-      --replace 'joblib < 1.0' 'joblib'
-    # see https://github.com/etal/cnvkit/issues/680
-    substituteInPlace test/test_io.py \
-      --replace 'test_read_vcf' 'dont_test_read_vcf'
+    substituteInPlace skgenome/intersect.py \
+      --replace-fail "np.string_" "np.bytes_"
   '';
 
-  propagatedBuildInputs = [
+  dependencies = [
     biopython
+    matplotlib
     numpy
-    scipy
-    scikit-learn
     pandas
-    matplotlib
-    reportlab
+    pomegranate
     pyfaidx
     pysam
-    future
-    pillow
-    pomegranate
     rPackages.DNAcopy
+    reportlab
+    scikit-learn
+    scipy
   ];
 
-  nativeCheckInputs = [ R ];
+  pythonImportsCheck = [ "cnvlib" ];
 
-  checkPhase = ''
-    pushd test/
-    ${python.interpreter} test_io.py
-    ${python.interpreter} test_genome.py
-    ${python.interpreter} test_cnvlib.py
-    ${python.interpreter} test_commands.py
-    ${python.interpreter} test_r.py
-    popd # test/
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    R
+  ];
 
-  pythonImportsCheck = [ "cnvlib" ];
+  disabledTests = [
+    # AttributeError: module 'pomegranate' has no attribute 'NormalDistribution'
+    # https://github.com/etal/cnvkit/issues/815
+    "test_batch"
+    "test_segment_hmm"
+  ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://cnvkit.readthedocs.io";
     description = "Python library and command-line software toolkit to infer and visualize copy number from high-throughput DNA sequencing data";
     changelog = "https://github.com/etal/cnvkit/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = [ maintainers.jbedo ];
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jbedo ];
   };
 }
