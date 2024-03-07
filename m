From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.pyqt6-charts: normalize pname
Date: Thu, 07 Mar 2024 23:18:21 +0000
Message-ID: <294144.patch.935d477da4b4@nixpkgs.nixlore.dev>
In-Reply-To: <294144@nixpkgs.nixlore.dev>
References: <294144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294144/commits/935d477da4b49dd58d2315481ebea540a6a31c80
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyqt6-charts.nix           | 77 ------------------
 .../python-modules/pyqt6-charts/default.nix   | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 79 insertions(+), 78 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyqt6-charts.nix
 create mode 100644 pkgs/development/python-modules/pyqt6-charts/default.nix

diff --git a/pkgs/development/python-modules/pyqt6-charts.nix b/pkgs/development/python-modules/pyqt6-charts.nix
deleted file mode 100644
index 258a9c2eb8f4..000000000000
--- a/pkgs/development/python-modules/pyqt6-charts.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, sip
-, pyqt-builder
-, qt6Packages
-, pythonOlder
-, pyqt6
-, python
-}:
-
-buildPythonPackage rec {
-  pname = "PyQt6_Charts";
-  version = "6.6.0";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.6";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-FMxuXRnK6AEpUkpC+mMy0NXa2kKCqUI0Jea5rhtrxW0=";
-  };
-
-  # fix include path and increase verbosity
-  postPatch = ''
-    sed -i \
-      '/\[tool.sip.project\]/a\
-      verbose = true\
-      sip-include-dirs = [\"${pyqt6}/${python.sitePackages}/PyQt6/bindings\"]' \
-      pyproject.toml
-  '';
-
-  enableParallelBuilding = true;
-  # HACK: paralellize compilation of make calls within pyqt's setup.py
-  # pkgs/stdenv/generic/setup.sh doesn't set this for us because
-  # make gets called by python code and not its build phase
-  # format=pyproject means the pip-build-hook hook gets used to build this project
-  # pkgs/development/interpreters/python/hooks/pip-build-hook.sh
-  # does not use the enableParallelBuilding flag
-  preBuild = ''
-    export MAKEFLAGS+="''${enableParallelBuilding:+-j$NIX_BUILD_CORES}"
-  '';
-
-  dontWrapQtApps = true;
-
-  nativeBuildInputs = with qt6Packages; [
-    qtcharts
-    sip
-    qmake
-    pyqt-builder
-  ];
-
-  buildInputs = with qt6Packages; [
-    qtcharts
-  ];
-
-  propagatedBuildInputs = [
-    pyqt6
-  ];
-
-  dontConfigure = true;
-
-  # has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "PyQt6.QtCharts"
-  ];
-
-  meta = with lib; {
-    description = "Python bindings for Qt6 QtCharts";
-    homepage = "https://riverbankcomputing.com/";
-    license = licenses.gpl3Only;
-    platforms = platforms.mesaPlatforms;
-    maintainers = with maintainers; [ dandellion ];
-  };
-}
diff --git a/pkgs/development/python-modules/pyqt6-charts/default.nix b/pkgs/development/python-modules/pyqt6-charts/default.nix
new file mode 100644
index 000000000000..fd969f6a805a
--- /dev/null
+++ b/pkgs/development/python-modules/pyqt6-charts/default.nix
@@ -0,0 +1,78 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, sip
+, pyqt-builder
+, qt6Packages
+, pythonOlder
+, pyqt6
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "pyqt6-charts";
+  version = "6.6.0";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    pname = "PyQt6_Charts";
+    inherit version;
+    sha256 = "sha256-FMxuXRnK6AEpUkpC+mMy0NXa2kKCqUI0Jea5rhtrxW0=";
+  };
+
+  # fix include path and increase verbosity
+  postPatch = ''
+    sed -i \
+      '/\[tool.sip.project\]/a\
+      verbose = true\
+      sip-include-dirs = [\"${pyqt6}/${python.sitePackages}/PyQt6/bindings\"]' \
+      pyproject.toml
+  '';
+
+  enableParallelBuilding = true;
+  # HACK: paralellize compilation of make calls within pyqt's setup.py
+  # pkgs/stdenv/generic/setup.sh doesn't set this for us because
+  # make gets called by python code and not its build phase
+  # format=pyproject means the pip-build-hook hook gets used to build this project
+  # pkgs/development/interpreters/python/hooks/pip-build-hook.sh
+  # does not use the enableParallelBuilding flag
+  preBuild = ''
+    export MAKEFLAGS+="''${enableParallelBuilding:+-j$NIX_BUILD_CORES}"
+  '';
+
+  dontWrapQtApps = true;
+
+  nativeBuildInputs = with qt6Packages; [
+    qtcharts
+    sip
+    qmake
+    pyqt-builder
+  ];
+
+  buildInputs = with qt6Packages; [
+    qtcharts
+  ];
+
+  propagatedBuildInputs = [
+    pyqt6
+  ];
+
+  dontConfigure = true;
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "PyQt6.QtCharts"
+  ];
+
+  meta = with lib; {
+    description = "Python bindings for Qt6 QtCharts";
+    homepage = "https://riverbankcomputing.com/";
+    license = licenses.gpl3Only;
+    platforms = platforms.mesaPlatforms;
+    maintainers = with maintainers; [ dandellion ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d329acdd76d3..399ac292f07f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11299,7 +11299,7 @@ self: super: with self; {
 
   pyqt6 = callPackage ../development/python-modules/pyqt/6.x.nix { };
 
-  pyqt6-charts = callPackage ../development/python-modules/pyqt6-charts.nix { };
+  pyqt6-charts = callPackage ../development/python-modules/pyqt6-charts { };
 
   pyqt6-sip = callPackage ../development/python-modules/pyqt/pyqt6-sip.nix { };
 
