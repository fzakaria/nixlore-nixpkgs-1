From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.qutip: mark as broken on darwin
Date: Mon, 11 Nov 2024 07:41:06 +0000
Message-ID: <355146.patch.69cafaa0853a@nixpkgs.nixlore.dev>
In-Reply-To: <355146@nixpkgs.nixlore.dev>
References: <355146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355146/commits/69cafaa0853ae8d3f116f8f9a799e1b56307abf9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qutip/default.nix          | 54 +++++++++++--------
 1 file changed, 32 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
index 14fbd3a853d8..8bf11e644f24 100644
--- a/pkgs/development/python-modules/qutip/default.nix
+++ b/pkgs/development/python-modules/qutip/default.nix
@@ -1,21 +1,28 @@
 {
   lib,
   buildPythonPackage,
-  cvxopt,
-  cvxpy,
-  cython_0,
   fetchFromGitHub,
-  ipython,
-  matplotlib,
-  numpy,
+
+  # build-system
+  cython_0,
   oldest-supported-numpy,
+  setuptools,
+
+  # dependencies
+  numpy,
   packaging,
-  pytest-rerunfailures,
+  scipy,
+
+  # tests
   pytestCheckHook,
+  pytest-rerunfailures,
   python,
-  pythonOlder,
-  scipy,
-  setuptools,
+
+  # optional-dependencies
+  matplotlib,
+  ipython,
+  cvxopt,
+  cvxpy,
 }:
 
 buildPythonPackage rec {
@@ -23,11 +30,9 @@ buildPythonPackage rec {
   version = "5.0.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
+    owner = "qutip";
+    repo = "qutip";
     tag = "v${version}";
     hash = "sha256-KT5Mk0w6EKTUZzGRnQ6XQPZfH5ZXVuiD+EwSflNqHNo=";
   };
@@ -38,13 +43,13 @@ buildPythonPackage rec {
       --replace-fail "numpy>=2.0.0" "numpy"
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     cython_0
-    setuptools
     oldest-supported-numpy
+    setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
     packaging
     scipy
@@ -78,16 +83,21 @@ buildPythonPackage rec {
     graphics = [ matplotlib ];
     ipython = [ ipython ];
     semidefinite = [
-      cvxpy
       cvxopt
+      cvxpy
     ];
   };
 
-  meta = with lib; {
+  meta = {
     description = "Open-source software for simulating the dynamics of closed and open quantum systems";
     homepage = "https://qutip.org/";
-    changelog = "https://github.com/qutip/qutip/releases/tag/v${version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ fabiangd ];
+    changelog = "https://github.com/qutip/qutip/releases/tag/${src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fabiangd ];
+    badPlatforms = [
+      # Tests fail at ~80%
+      # ../tests/test_animation.py::test_result_state Fatal Python error: Aborted
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
 }
