From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.spatialgeometry: init at 1.1.0; python3Packages.swift-sim: init at 1.1.0; python3Packages.roboticstoolbox-python: init at 1.1.1
Date: Sun, 23 Jun 2024 05:54:44 +0000
Message-ID: <321912.patch.64ebe6f540c9@nixpkgs.nixlore.dev>
In-Reply-To: <321912@nixpkgs.nixlore.dev>
References: <321912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321912/commits/64ebe6f540c9e416bca55032fbfcdc7f763559f4
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anthony Camarillo <anthony.camarillo.96@gmail.com>
---
 .../roboticstoolbox-python/default.nix        | 110 ++++++++++++++++++
 .../roboticstoolbox-python/tests.nix          |  37 ++++++
 .../spatialgeometry/default.nix               |  78 +++++++++++++
 .../python-modules/spatialgeometry/tests.nix  |  24 ++++
 .../python-modules/swift-sim/default.nix      |  62 ++++++++++
 pkgs/top-level/python-packages.nix            |   6 +
 6 files changed, 317 insertions(+)
 create mode 100644 pkgs/development/python-modules/roboticstoolbox-python/default.nix
 create mode 100644 pkgs/development/python-modules/roboticstoolbox-python/tests.nix
 create mode 100644 pkgs/development/python-modules/spatialgeometry/default.nix
 create mode 100644 pkgs/development/python-modules/spatialgeometry/tests.nix
 create mode 100644 pkgs/development/python-modules/swift-sim/default.nix

diff --git a/pkgs/development/python-modules/roboticstoolbox-python/default.nix b/pkgs/development/python-modules/roboticstoolbox-python/default.nix
new file mode 100644
index 000000000000..cdaa883bc90a
--- /dev/null
+++ b/pkgs/development/python-modules/roboticstoolbox-python/default.nix
@@ -0,0 +1,110 @@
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
+  pgraph-python,
+  progress,
+  rtb-data,
+  scipy,
+  spatialgeometry,
+  spatialmath-python,
+  swift-sim,
+  typing-extensions,
+  pybullet,
+  bdsim,
+  black,
+  flake8,
+  pytest,
+  pytest-cov,
+  pyyaml,
+  qpsolvers,
+  quadprog,
+  sympy,
+  callPackage,
+}:
+
+buildPythonPackage rec {
+  pname = "roboticstoolbox-python";
+  version = "1.1.1";
+  pyproject = true;
+
+  outputs = [
+    "out"
+    "testsout"
+  ];
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    pname = "roboticstoolbox_python";
+    inherit version;
+    hash = "sha256-JhX4CHhLkZB5J6tA45zC4024mlPnGhS0D5c3VhIuqeQ=";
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
+    pgraph-python
+    progress
+    rtb-data
+    scipy
+    spatialgeometry
+    spatialmath-python
+    swift-sim
+    typing-extensions
+  ];
+
+  passthru.optional-dependencies = {
+    collision = [ pybullet ];
+    dev = [
+      bdsim
+      black
+      flake8
+      pybullet
+      pytest
+      pytest-cov
+      pyyaml
+      qpsolvers
+      quadprog
+      sympy
+    ];
+  };
+
+  postInstall = ''
+    mkdir $testsout
+    cp -R tests $testsout/tests
+  '';
+
+  # Tests have been put in their own derivation as there is a circular
+  # dependency between spatialgeometry and roboticstoolbox-python. Check in
+  # passthru.tests.pytest for the tests.
+  doCheck = false;
+
+  passthru.tests = {
+    pytest = callPackage ./tests.nix { };
+  };
+
+  pythonImportsCheck = [ "roboticstoolbox" ];
+
+  meta = with lib; {
+    description = "A Python library for robotics education and research";
+    homepage = "https://pypi.org/project/roboticstoolbox-python/";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      djacu
+      a-camarillo
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/roboticstoolbox-python/tests.nix b/pkgs/development/python-modules/roboticstoolbox-python/tests.nix
new file mode 100644
index 000000000000..089fd6fa2f90
--- /dev/null
+++ b/pkgs/development/python-modules/roboticstoolbox-python/tests.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  roboticstoolbox-python,
+  pybullet,
+  quadprog,
+  qpsolvers,
+  setuptools,
+  sympy,
+  pytestCheckHook,
+  pythonAtLeast,
+}:
+buildPythonPackage {
+  pname = "roboticstoolbox-python-tests";
+  inherit (roboticstoolbox-python) version;
+
+  src = roboticstoolbox-python.testsout;
+
+  format = "other";
+  dontBuild = true;
+  dontInstall = true;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    roboticstoolbox-python
+    pybullet
+    quadprog
+    qpsolvers
+    setuptools
+    sympy
+  ];
+
+  disabledTestPaths = lib.optionals (pythonAtLeast "3.12") [
+    # does not work on 3.12 as it requires distutils which was removed
+    "tests/test_CustomXacro.py"
+  ];
+}
diff --git a/pkgs/development/python-modules/spatialgeometry/default.nix b/pkgs/development/python-modules/spatialgeometry/default.nix
new file mode 100644
index 000000000000..da7fd6bb7e6a
--- /dev/null
+++ b/pkgs/development/python-modules/spatialgeometry/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  oldest-supported-numpy,
+  setuptools,
+  spatialmath-python,
+  pybullet,
+  black,
+  flake8,
+  pytest,
+  pytest-cov,
+  pyyaml,
+  callPackage,
+}:
+
+buildPythonPackage rec {
+  pname = "spatialgeometry";
+  version = "1.1.0";
+  pyproject = true;
+
+  outputs = [
+    "out"
+    "testsout"
+  ];
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-mLKxAj7tYZfSbzHPRkPFHRpBBZrGA2oQsW3Diexq9aY=";
+  };
+
+  nativeBuildInputs = [
+    oldest-supported-numpy
+    setuptools
+  ];
+
+  propagatedBuildInputs = [ spatialmath-python ];
+
+  passthru.optional-dependencies = {
+    collision = [ pybullet ];
+    dev = [
+      black
+      flake8
+      pytest
+      pytest-cov
+      pyyaml
+    ];
+  };
+
+  postInstall = ''
+    mkdir $testsout
+    cp -R tests $testsout/tests
+  '';
+
+  # Tests have been put in their own derivation as there is a circular
+  # dependency between spatialgeometry and roboticstoolbox-python. Check in
+  # passthru.tests.pytest for the tests.
+  doCheck = false;
+
+  passthru.tests = {
+    pytest = callPackage ./tests.nix { };
+  };
+
+  pythonImportsCheck = [ "spatialgeometry" ];
+
+  meta = with lib; {
+    description = "A Shape and Geometry Description Package";
+    homepage = "https://pypi.org/project/spatialgeometry/";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      djacu
+      a-camarillo
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/spatialgeometry/tests.nix b/pkgs/development/python-modules/spatialgeometry/tests.nix
new file mode 100644
index 000000000000..f984653f881b
--- /dev/null
+++ b/pkgs/development/python-modules/spatialgeometry/tests.nix
@@ -0,0 +1,24 @@
+{
+  buildPythonPackage,
+  spatialgeometry,
+  roboticstoolbox-python,
+  pybullet,
+  pytestCheckHook,
+}:
+buildPythonPackage {
+  pname = "spatialgeometry-tests";
+  inherit (spatialgeometry) version;
+
+  src = spatialgeometry.testsout;
+
+  format = "other";
+  dontBuild = true;
+  dontInstall = true;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    spatialgeometry
+    roboticstoolbox-python
+    pybullet
+  ];
+}
diff --git a/pkgs/development/python-modules/swift-sim/default.nix b/pkgs/development/python-modules/swift-sim/default.nix
new file mode 100644
index 000000000000..acbd78fcceb9
--- /dev/null
+++ b/pkgs/development/python-modules/swift-sim/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  oldest-supported-numpy,
+  setuptools,
+  numpy,
+  spatialgeometry,
+  websockets,
+  black,
+  flake8,
+  pytest,
+  pytest-cov,
+  pyyaml,
+}:
+
+buildPythonPackage rec {
+  pname = "swift-sim";
+  version = "1.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-d6mTSEGe0sqFT2leEyjlwxOi/axhLtSyQG4lUd4U99A=";
+  };
+
+  nativeBuildInputs = [
+    oldest-supported-numpy
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+    spatialgeometry
+    websockets
+  ];
+
+  passthru.optional-dependencies = {
+    dev = [
+      black
+      flake8
+      pytest
+      pytest-cov
+      pyyaml
+    ];
+  };
+
+  pythonImportsCheck = [ "swift" ];
+
+  meta = with lib; {
+    description = "A Python/Javascript Robot Simulator and Visualiser";
+    homepage = "https://pypi.org/project/swift-sim/";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      djacu
+      a-camarillo
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96e0970710fb..65ba12ec79a2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13480,6 +13480,8 @@ self: super: with self; {
 
   robotframework-tools = callPackage ../development/python-modules/robotframework-tools { };
 
+  roboticstoolbox-python = callPackage ../development/python-modules/roboticstoolbox-python { };
+
   robotstatuschecker = callPackage ../development/python-modules/robotstatuschecker { };
 
   robotsuite = callPackage ../development/python-modules/robotsuite { };
@@ -14342,6 +14344,8 @@ self: super: with self; {
 
   spatial-image = callPackage ../development/python-modules/spatial-image { };
 
+  spatialgeometry = callPackage ../development/python-modules/spatialgeometry { };
+
   spatialmath-python = callPackage ../development/python-modules/spatialmath-python { };
 
   spdx = callPackage ../development/python-modules/spdx { };
@@ -14836,6 +14840,8 @@ self: super: with self; {
 
   swift = callPackage ../development/python-modules/swift { };
 
+  swift-sim = callPackage ../development/python-modules/swift-sim { };
+
   swisshydrodata = callPackage ../development/python-modules/swisshydrodata { };
 
   swspotify = callPackage ../development/python-modules/swspotify { };
