From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spatialmath-python: init at 1.1.10
Date: Sun, 23 Jun 2024 05:46:32 +0000
Message-ID: <321908.patch.e6aa19a9ce80@nixpkgs.nixlore.dev>
In-Reply-To: <321908@nixpkgs.nixlore.dev>
References: <321908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321908/commits/e6aa19a9ce805590cb674e39544b1c6e5da014c8
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anthony Camarillo <anthony.camarillo.96@gmail.com>
---
 .../spatialmath-python/default.nix            | 76 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/spatialmath-python/default.nix

diff --git a/pkgs/development/python-modules/spatialmath-python/default.nix b/pkgs/development/python-modules/spatialmath-python/default.nix
new file mode 100644
index 000000000000..3613763f3105
--- /dev/null
+++ b/pkgs/development/python-modules/spatialmath-python/default.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  oldest-supported-numpy,
+  setuptools,
+  ansitable,
+  matplotlib,
+  numpy,
+  scipy,
+  typing-extensions,
+  coverage,
+  flake8,
+  pytest,
+  pytest-timeout,
+  pytest-xvfb,
+  sympy,
+  pytestCheckHook,
+  pythonRelaxDepsHook,
+}:
+
+buildPythonPackage rec {
+  pname = "spatialmath-python";
+  version = "1.1.10";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    pname = "spatialmath_python";
+    inherit version;
+    hash = "sha256-7h29RHCrxdexpabtxMQx/7RahQmCDGHhdJ1WETvtfYg=";
+  };
+
+  nativeBuildInputs = [
+    oldest-supported-numpy
+    setuptools
+    pythonRelaxDepsHook
+  ];
+
+  pythonRemoveDeps = [ "pre-commit" ];
+
+  propagatedBuildInputs = [
+    ansitable
+    matplotlib
+    numpy
+    scipy
+    typing-extensions
+  ];
+
+  passthru.optional-dependencies = {
+    dev = [
+      coverage
+      flake8
+      pytest
+      pytest-timeout
+      pytest-xvfb
+      sympy
+    ];
+  };
+
+  pythonImportsCheck = [ "spatialmath" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = with lib; {
+    description = "Provides spatial maths capability for Python";
+    homepage = "https://pypi.org/project/spatialmath-python/";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      djacu
+      a-camarillo
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 80c03faf8f4b..bb59bc90477d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14538,6 +14538,8 @@ self: super: with self; {
 
   spatial-image = callPackage ../development/python-modules/spatial-image { };
 
+  spatialmath-python = callPackage ../development/python-modules/spatialmath-python { };
+
   spdx = callPackage ../development/python-modules/spdx { };
 
   spdx-lookup = callPackage ../development/python-modules/spdx-lookup { };
