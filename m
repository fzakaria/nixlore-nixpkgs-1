From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.plotpy: init at 2.6.3
Date: Mon, 15 Jul 2024 18:29:41 +0000
Message-ID: <327446.patch.97fb6ff0a657@nixpkgs.nixlore.dev>
In-Reply-To: <327446@nixpkgs.nixlore.dev>
References: <327446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327446/commits/97fb6ff0a6572b4ca9ca926565310cc74197c1eb
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plotpy/default.nix         | 117 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 119 insertions(+)
 create mode 100644 pkgs/development/python-modules/plotpy/default.nix

diff --git a/pkgs/development/python-modules/plotpy/default.nix b/pkgs/development/python-modules/plotpy/default.nix
new file mode 100644
index 000000000000..081a9bc25f95
--- /dev/null
+++ b/pkgs/development/python-modules/plotpy/default.nix
@@ -0,0 +1,117 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  cython_0,
+  setuptools,
+
+  # dependencies
+  guidata,
+  numpy,
+  pillow,
+  pythonqwt,
+  scikit-image,
+  scipy,
+  tifffile,
+
+  # tests
+  pytestCheckHook,
+  qt6,
+  pyqt6,
+
+  # passthru.tests
+  plotpy,
+  pyside6,
+  qt5,
+  pyqt5,
+  pyside2,
+}:
+
+buildPythonPackage rec {
+  pname = "plotpy";
+  version = "2.6.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PlotPyStack";
+    repo = "PlotPy";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-kMVq8X6XP18B5x35BTuC7Q5uFFwds1JxCaxlDuD/UfE=";
+  };
+
+  build-system = [
+    cython_0
+    setuptools
+  ];
+  # Both numpy versions are supported, see:
+  # https://github.com/PlotPyStack/PlotPy/blob/v2.6.2/pyproject.toml#L8-L9
+  postConfigure = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'numpy >= 2.0.0' numpy
+  '';
+
+  dependencies = [
+    guidata
+    numpy
+    pillow
+    pythonqwt
+    scikit-image
+    scipy
+    tifffile
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    # Not propagating this, to allow one to choose to choose a pyqt / pyside
+    # implementation.
+    pyqt6
+  ];
+
+  preCheck = ''
+    export QT_PLUGIN_PATH="${lib.getBin qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}"
+    export QT_QPA_PLATFORM=offscreen
+    # https://github.com/NixOS/nixpkgs/issues/255262
+    cd $out
+  '';
+
+  pythonImportsCheck = [
+    "plotpy"
+    "plotpy.tests"
+  ];
+
+  passthru = {
+    tests = {
+      # Upstream doesn't officially supports all of them, although they use
+      # qtpy, see: https://github.com/PlotPyStack/PlotPy/issues/20 . When this
+      # package was created, all worked besides withPySide2, with which there
+      # was a peculiar segmentation fault during the tests. In anycase, PySide2
+      # shouldn't be used for modern applications.
+      withPyQt6 = plotpy.override {
+        pyqt6 = pyqt6;
+        qt6 = qt6;
+      };
+      withPySide6 = plotpy.override {
+        pyqt6 = pyside6;
+        qt6 = qt6;
+      };
+      withPyQt5 = plotpy.override {
+        pyqt6 = pyqt5;
+        qt6 = qt5;
+      };
+      withPySide2 = plotpy.override {
+        pyqt6 = pyside2;
+        qt6 = qt5;
+      };
+    };
+  };
+
+  meta = {
+    description = "Curve and image plotting tools for Python/Qt applications";
+    homepage = "https://github.com/PlotPyStack/PlotPy";
+    changelog = "https://github.com/PlotPyStack/PlotPy/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index edd0f1ca7aab..1aa9e781b6df 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10459,6 +10459,8 @@ self: super: with self; {
 
   plotly = callPackage ../development/python-modules/plotly { };
 
+  plotpy = callPackage ../development/python-modules/plotpy { };
+
   plotnine = callPackage ../development/python-modules/plotnine { };
 
   pluggy = callPackage ../development/python-modules/pluggy { };
