From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pythonqwt: init at 0.12.7
Date: Sun, 01 Sep 2024 16:32:04 +0000
Message-ID: <327446.c2323417416@nixpkgs.nixlore.dev>
In-Reply-To: <327446@nixpkgs.nixlore.dev>
References: <327446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327446#issuecomment-2323417416
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what you should do if PlotPy really only supports NumPy 2:
```diff
diff --git a/pkgs/by-name/pl/plotpy-test/package.nix b/pkgs/by-name/pl/plotpy-test/package.nix
new file mode 100644
index 000000000000..c07481355fac
--- /dev/null
+++ b/pkgs/by-name/pl/plotpy-test/package.nix
@@ -0,0 +1,12 @@
+{
+  python3,
+}:
+
+let
+  python = python3.override {
+    packageOverrides = self: super: {
+      numpy = self.numpy_2;
+    };
+  };
+in
+python.pkgs.plotpy
diff --git a/pkgs/development/python-modules/guidata/default.nix b/pkgs/development/python-modules/guidata/default.nix
index afa802aab927..5a00f6c32134 100644
--- a/pkgs/development/python-modules/guidata/default.nix
+++ b/pkgs/development/python-modules/guidata/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  numpy_2,
+  numpy,
   qtpy,
   h5py,
   requests,
@@ -32,19 +32,17 @@ buildPythonPackage rec {
   dependencies = [
     qtpy
     h5py
+    numpy
     requests
     tomli
   ];
+
   nativeCheckInputs = [
     pytestCheckHook
     # Not propagating this, to allow one to choose to either choose a pyqt /
     # pyside implementation
     pyqt6
   ];
-  buildInputs = [
-    # Can work with both numpy_2 and numpy_1, so not propagating it.
-    numpy_2
-  ];
 
   preCheck = ''
     export QT_PLUGIN_PATH="${lib.getBin qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}"
diff --git a/pkgs/development/python-modules/plotpy/default.nix b/pkgs/development/python-modules/plotpy/default.nix
index 05e47385f601..7c7ce8f27e8e 100644
--- a/pkgs/development/python-modules/plotpy/default.nix
+++ b/pkgs/development/python-modules/plotpy/default.nix
@@ -3,10 +3,11 @@
   buildPythonPackage,
   fetchFromGitHub,
   cython_0,
-  numpy_2,
+  numpy,
   setuptools,
   guidata,
   pillow,
+  plotpy-test,
   qwt,
   scikit-image,
   scipy,
@@ -32,8 +33,7 @@ buildPythonPackage rec {
 
   dependencies = [
     guidata
-    # Doesn't support numpy_1
-    numpy_2
+    numpy
     pillow
     qwt
     scikit-image
@@ -43,7 +43,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "plot_py" ];
 
+  passthru.tests = {
+    # builds plotpy in a Python package set with `numpy = numpy_2`
+    inherit plotpy-test;
+  };
+
   meta = {
+    broken = lib.versionOlder numpy.version "2";
     description = "Curve and image plotting tools for Python/Qt applications";
     homepage = "https://github.com/PlotPyStack/PlotPy";
     changelog = "https://github.com/PlotPyStack/PlotPy/blob/${src.rev}/CHANGELOG.md";
diff --git a/pkgs/development/python-modules/qwt/default.nix b/pkgs/development/python-modules/qwt/default.nix
index ace4905fa570..f3b99c5dfc69 100644
--- a/pkgs/development/python-modules/qwt/default.nix
+++ b/pkgs/development/python-modules/qwt/default.nix
@@ -27,18 +27,16 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    numpy
     qtpy
   ];
+
   nativeCheckInputs = [
     pytestCheckHook
     # Not propagating this, to allow one to choose to either choose a pyqt /
     # pyside implementation
     pyqt6
   ];
-  buildInputs = [
-    # Can work with both numpy_2 and numpy_1, so not propagating it.
-    numpy
-  ];
 
   preCheck = ''
     export QT_PLUGIN_PATH="${lib.getBin qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}"
```
The `plotpy-test` would make sure that a Python environment using NumPy 2 is built by Hydra.
