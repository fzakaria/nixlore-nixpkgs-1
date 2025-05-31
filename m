From: "ifurther" <55025025+ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.glueviz: change name to glue-core
Date: Sat, 31 May 2025 18:26:03 +0000
Message-ID: <412734.patch.2bca66d00f97@nixpkgs.nixlore.dev>
In-Reply-To: <412734@nixpkgs.nixlore.dev>
References: <412734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412734/commits/2bca66d00f97de004efe3acd8a66064b2982c304
X-GitHub-Login: ifurther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/glue-core/default.nix      | 90 +++++++++++++++++++
 .../python-modules/glueviz/default.nix        | 90 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 91 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/development/python-modules/glue-core/default.nix
 delete mode 100644 pkgs/development/python-modules/glueviz/default.nix

diff --git a/pkgs/development/python-modules/glue-core/default.nix b/pkgs/development/python-modules/glue-core/default.nix
new file mode 100644
index 000000000000..c026fc51f989
--- /dev/null
+++ b/pkgs/development/python-modules/glue-core/default.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  astropy,
+  dill,
+  echo,
+  fast-histogram,
+  h5py,
+  ipython,
+  matplotlib,
+  mpl-scatter-density,
+  numpy,
+  openpyxl,
+  pandas,
+  pytestCheckHook,
+  pytest-cov,
+  scipy,
+  scikit-image,
+  setuptools,
+  setuptools-scm,
+  shapely,
+  xlrd,
+}:
+
+buildPythonPackage rec {
+  pname = "glue-core";
+  version = "1.22.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "glue-viz";
+    repo = "glue";
+    tag = "v${version}";
+    hash = "sha256-5YwZxVer3icA/7YmUIXTuyIlZYKrlFn5+4OYMbfvIlU=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    astropy
+    dill
+    echo
+    fast-histogram
+    h5py
+    ipython
+    matplotlib
+    mpl-scatter-density
+    numpy
+    openpyxl
+    pandas
+    scipy
+    scikit-image
+    setuptools
+    shapely
+    xlrd
+  ];
+
+  dontConfigure = true;
+
+  # collecting ... qt.qpa.xcb: could not connect to display
+  # qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
+  doCheck = false;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov
+  ];
+
+  pythonImportsCheck = [ "glue" ];
+
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  meta = with lib; {
+    homepage = "https://glueviz.org";
+    description = "Linked Data Visualizations Across Multiple Files";
+    license = licenses.bsd3; # https://github.com/glue-viz/glue/blob/main/LICENSE
+    maintainers = with maintainers; [ ifurther ];
+  };
+}
diff --git a/pkgs/development/python-modules/glueviz/default.nix b/pkgs/development/python-modules/glueviz/default.nix
deleted file mode 100644
index 31d3a412118c..000000000000
--- a/pkgs/development/python-modules/glueviz/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pythonOlder,
-  astropy,
-  dill,
-  echo,
-  fast-histogram,
-  h5py,
-  ipython,
-  matplotlib,
-  mpl-scatter-density,
-  numpy,
-  openpyxl,
-  pandas,
-  pyqt-builder,
-  pytestCheckHook,
-  qt6,
-  scipy,
-  setuptools,
-  setuptools-scm,
-  shapely,
-  xlrd,
-}:
-
-buildPythonPackage rec {
-  pname = "glueviz";
-  version = "1.22.2";
-  pyproject = true;
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchFromGitHub {
-    owner = "glue-viz";
-    repo = "glue";
-    tag = "v${version}";
-    hash = "sha256-5YwZxVer3icA/7YmUIXTuyIlZYKrlFn5+4OYMbfvIlU=";
-  };
-
-  buildInputs = [ pyqt-builder ];
-
-  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  dependencies = [
-    astropy
-    dill
-    echo
-    fast-histogram
-    h5py
-    ipython
-    matplotlib
-    mpl-scatter-density
-    numpy
-    openpyxl
-    pandas
-    scipy
-    setuptools
-    shapely
-    xlrd
-  ];
-
-  dontConfigure = true;
-
-  # collecting ... qt.qpa.xcb: could not connect to display
-  # qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
-  doCheck = false;
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "glue" ];
-
-  dontWrapQtApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '';
-
-  meta = with lib; {
-    homepage = "https://glueviz.org";
-    description = "Linked Data Visualizations Across Multiple Files";
-    license = licenses.bsd3; # https://github.com/glue-viz/glue/blob/main/LICENSE
-    maintainers = with maintainers; [ ifurther ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b4dad01e546..3f7fc7566b7e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5722,7 +5722,7 @@ self: super: with self; {
 
   glom = callPackage ../development/python-modules/glom { };
 
-  glueviz = callPackage ../development/python-modules/glueviz { };
+  glue-core = callPackage ../development/python-modules/glue-core { };
 
   gluonts = callPackage ../development/python-modules/gluonts { };
 
