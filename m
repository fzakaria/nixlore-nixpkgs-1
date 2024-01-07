From: "Rasmus Rendal" <rasmus@rend.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyqtdarktheme: init at 2.1.0
Date: Sun, 07 Jan 2024 12:43:39 +0000
Message-ID: <279361.patch.fae6a975d02f@nixpkgs.nixlore.dev>
In-Reply-To: <279361@nixpkgs.nixlore.dev>
References: <279361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279361/commits/fae6a975d02fedf9f6677f816becb830a6d72eb3
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyqtdarktheme/argument.patch              | 13 ++++++++
 .../python-modules/pyqtdarktheme/default.nix  | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyqtdarktheme/argument.patch
 create mode 100644 pkgs/development/python-modules/pyqtdarktheme/default.nix

diff --git a/pkgs/development/python-modules/pyqtdarktheme/argument.patch b/pkgs/development/python-modules/pyqtdarktheme/argument.patch
new file mode 100644
index 000000000000..aa1bfd833ff5
--- /dev/null
+++ b/pkgs/development/python-modules/pyqtdarktheme/argument.patch
@@ -0,0 +1,13 @@
+diff --git a/qdarktheme/_proxy_style.py b/qdarktheme/_proxy_style.py
+index b1fb358..f04f01e 100644
+--- a/qdarktheme/_proxy_style.py
++++ b/qdarktheme/_proxy_style.py
+@@ -14,7 +14,7 @@ class QDarkThemeStyle(QProxyStyle):
+ 
+     def __init__(self):
+         """Initialize style proxy."""
+-        super().__init__()
++        super().__init__(None)
+ 
+     def standardIcon(  # noqa: N802
+         self, standard_icon: QStyle.StandardPixmap, option: QStyleOption | None, widget
diff --git a/pkgs/development/python-modules/pyqtdarktheme/default.nix b/pkgs/development/python-modules/pyqtdarktheme/default.nix
new file mode 100644
index 000000000000..a5ebecae429b
--- /dev/null
+++ b/pkgs/development/python-modules/pyqtdarktheme/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  stdenv,
+  python3Packages,
+}:
+buildPythonPackage rec {
+  pname = "pyqtdarktheme";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "5yutan5";
+    repo = "PyQtDarkTheme";
+    rev = "v${version}";
+    hash = "sha256-jK+wnIyPE8Bav0pzbvVisYYCzdRshYw1S2t0H3Pro5M=";
+  };
+
+  patches = [./argument.patch];
+
+  propagatedBuildInputs = with python3Packages; [poetry-core darkdetect];
+
+  meta = with lib; {
+    description = "A flat dark theme for PySide and PyQt";
+    homepage = "A flat dark theme for PySide and PyQt";
+    license = licenses.mit;
+    maintainers = [maintainers.rasmusrendal];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 73ace0d799d5..79a4f3d18a9e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11008,6 +11008,8 @@ self: super: with self; {
       setuptools sip;
   };
 
+  pyqtdarktheme = callPackage ../development/python-modules/pyqtdarktheme { };
+
   pyqtdatavisualization = pkgs.libsForQt5.callPackage ../development/python-modules/pyqtdatavisualization {
     inherit (self) buildPythonPackage pyqt5 pyqt-builder python pythonOlder
       setuptools sip;
