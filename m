From: "xyven1" <git@xyven.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.qtwidgets: init at 1.2
Date: Sun, 12 May 2024 01:23:47 +0000
Message-ID: <310975.patch.4f463ac163fc@nixpkgs.nixlore.dev>
In-Reply-To: <310975@nixpkgs.nixlore.dev>
References: <310975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310975/commits/4f463ac163fc5c659a662b8ccbeaff91b37acbd1
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qtwidgets/default.nix      | 37 +++++++++++++++++++
 .../qtwidgets/fix-qtgui-import.patch          | 10 +++++
 .../fix-setup-add-svgs-remove-markdown.patch  | 15 ++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/qtwidgets/default.nix
 create mode 100644 pkgs/development/python-modules/qtwidgets/fix-qtgui-import.patch
 create mode 100644 pkgs/development/python-modules/qtwidgets/fix-setup-add-svgs-remove-markdown.patch

diff --git a/pkgs/development/python-modules/qtwidgets/default.nix b/pkgs/development/python-modules/qtwidgets/default.nix
new file mode 100644
index 000000000000..6a2969a1989c
--- /dev/null
+++ b/pkgs/development/python-modules/qtwidgets/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pyqt5,
+  setuptools-scm,
+}:
+buildPythonPackage {
+  pname = "qtwidgets";
+  version = "1.2-unstable-2024-02-15";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pythonguis";
+    repo = "python-qtwidgets";
+    rev = "89bd9dc53990f04a82bb27cb056f0c513e40e8b0";
+    sha256 = "sha256-IoxNkuDR0jBh4EsTAzOBPAr5b4wEH5rLw2FAPSZj8Zo=";
+  };
+
+  patches = [
+    ./fix-qtgui-import.patch
+    ./fix-setup-add-svgs-remove-markdown.patch
+  ];
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [ pyqt5 ];
+
+  doCheck = false; # no tests
+
+  meta = {
+    description = "Custom widget library for PyQt5 and PySide2";
+    homepage = "https://github.com/pythonguis/python-qtwidgets";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ xyven1 ];
+  };
+}
diff --git a/pkgs/development/python-modules/qtwidgets/fix-qtgui-import.patch b/pkgs/development/python-modules/qtwidgets/fix-qtgui-import.patch
new file mode 100644
index 000000000000..2f321d7b1832
--- /dev/null
+++ b/pkgs/development/python-modules/qtwidgets/fix-qtgui-import.patch
@@ -0,0 +1,10 @@
+diff --git a/qtwidgets/rangeslider/rangeslider.py b/qtwidgets/rangeslider/rangeslider.py
+index 54baf2b..d01dbcf 100644
+--- a/qtwidgets/rangeslider/rangeslider.py
++++ b/qtwidgets/rangeslider/rangeslider.py
+@@ -3,3 +3,3 @@ import sys
+ if "PyQt5" in sys.modules:
+-    from PyQt5 import QtCore, QtWidgets
++    from PyQt5 import QtCore, QtWidgets, QtGui
+     from PyQt5.QtCore import Qt, pyqtSignal as Signal
+
diff --git a/pkgs/development/python-modules/qtwidgets/fix-setup-add-svgs-remove-markdown.patch b/pkgs/development/python-modules/qtwidgets/fix-setup-add-svgs-remove-markdown.patch
new file mode 100644
index 000000000000..112412e8da2a
--- /dev/null
+++ b/pkgs/development/python-modules/qtwidgets/fix-setup-add-svgs-remove-markdown.patch
@@ -0,0 +1,15 @@
+diff --git a/setup.py b/setup.py
+index 8d0cf6d..9cda286 100644
+--- a/setup.py
++++ b/setup.py
+@@ -16,9 +16,7 @@ setup(
+     url='http://github.com/learnpyqt/python-qtwidgets',
+     license='MIT',
+     packages=find_packages(),
+-    install_requires=[
+-        'markdown',
+-    ],
++    package_data={'': ['**/*.svg']},
+     include_package_data=True,
+     classifiers=[
+         'Development Status :: 2 - Pre-Alpha',
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e93d2c3c892b..d49f32036926 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15005,6 +15005,8 @@ self: super: with self; {
 
   qtpy = callPackage ../development/python-modules/qtpy { };
 
+  qtwidgets = callPackage ../development/python-modules/qtwidgets { };
+
   quadprog = callPackage ../development/python-modules/quadprog { };
 
   qualysclient = callPackage ../development/python-modules/qualysclient { };
