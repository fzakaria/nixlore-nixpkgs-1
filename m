From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bdsim: init at 1.1.1
Date: Sun, 23 Jun 2024 05:50:55 +0000
Message-ID: <321910.patch.5645ed1b6b20@nixpkgs.nixlore.dev>
In-Reply-To: <321910@nixpkgs.nixlore.dev>
References: <321910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321910/commits/5645ed1b6b20cef69a9954e2a829643cd1be0723
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anthony Camarillo <anthony.camarillo.96@gmail.com>
---
 .../python-modules/bdsim/default.nix          | 84 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/python-modules/bdsim/default.nix

diff --git a/pkgs/development/python-modules/bdsim/default.nix b/pkgs/development/python-modules/bdsim/default.nix
new file mode 100644
index 000000000000..57cf89d4cc09
--- /dev/null
+++ b/pkgs/development/python-modules/bdsim/default.nix
@@ -0,0 +1,84 @@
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
+  progress,
+  scipy,
+  spatialmath-python,
+  coverage,
+  flake8,
+  pytest,
+  pytest-timeout,
+  pytest-xvfb,
+  sympy,
+  pillow,
+  pyqt5,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "bdsim";
+  version = "1.1.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-BK1lzCwSu9NZZmTaSNyDWPm47bepaQmD0MrbaajDw1g=";
+  };
+
+  nativeBuildInputs = [
+    oldest-supported-numpy
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    ansitable
+    matplotlib
+    numpy
+    progress
+    scipy
+    spatialmath-python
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
+    edit = [
+      pillow
+      pyqt5
+    ];
+  };
+
+  pythonImportsCheck = [ "bdsim" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTests = [
+    # examples not packaged in pypi
+    "test_bdrun"
+  ];
+
+  meta = with lib; {
+    description = "Simulate dynamic systems expressed in block diagram form using Python";
+    homepage = "https://pypi.org/project/bdsim/";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      djacu
+      a-camarillo
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4f2d7ec087df..41e8a3a9bf2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1492,6 +1492,8 @@ self: super: with self; {
 
   bdffont = callPackage ../development/python-modules/bdffont { };
 
+  bdsim = callPackage ../development/python-modules/bdsim { };
+
   beaker = callPackage ../development/python-modules/beaker { };
 
   before-after = callPackage ../development/python-modules/before-after { };
