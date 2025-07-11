From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.qscintilla-qt5/6: build package for both Qt 5 and Qt 6
Date: Fri, 11 Jul 2025 19:18:45 +0000
Message-ID: <424399.patch.5c03d833fcdf@nixpkgs.nixlore.dev>
In-Reply-To: <424399@nixpkgs.nixlore.dev>
References: <424399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424399/commits/5c03d833fcdfed83728ef4ee227412187fbf035c
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qscintilla-qt5/default.nix | 86 ------------------
 .../python-modules/qscintilla/default.nix     | 91 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 +-
 3 files changed, 96 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/development/python-modules/qscintilla-qt5/default.nix
 create mode 100644 pkgs/development/python-modules/qscintilla/default.nix

diff --git a/pkgs/development/python-modules/qscintilla-qt5/default.nix b/pkgs/development/python-modules/qscintilla-qt5/default.nix
deleted file mode 100644
index 3ba31569f4c3..000000000000
--- a/pkgs/development/python-modules/qscintilla-qt5/default.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  lib,
-  pythonPackages,
-  qscintilla,
-  qtbase,
-  qmake,
-  qtmacextras,
-  stdenv,
-}:
-
-let
-  inherit (pythonPackages)
-    buildPythonPackage
-    isPy3k
-    python
-    sip
-    sipbuild
-    pyqt5
-    pyqt-builder
-    ;
-in
-buildPythonPackage {
-  pname = "qscintilla-qt5";
-  version = qscintilla.version;
-  src = qscintilla.src;
-  format = "pyproject";
-
-  disabled = !isPy3k;
-
-  nativeBuildInputs = [
-    sip
-    qmake
-    pyqt-builder
-    qscintilla
-    pythonPackages.setuptools
-  ];
-  buildInputs = [ qtbase ];
-  propagatedBuildInputs = [ pyqt5 ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ qtmacextras ];
-
-  dontWrapQtApps = true;
-
-  postPatch =
-    ''
-      cd Python
-      cp pyproject-qt5.toml pyproject.toml
-      echo '[tool.sip.project]' >> pyproject.toml
-      echo 'sip-include-dirs = [ "${pyqt5}/${python.sitePackages}/PyQt5/bindings"]' \
-         >> pyproject.toml
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace project.py \
-        --replace \
-        "if self.project.qsci_external_lib:
-                  if self.qsci_features_dir is not None:" \
-        "if self.project.qsci_external_lib:
-                  self.builder_settings.append('QT += widgets')
-
-                  self.builder_settings.append('QT += printsupport')
-
-                  if self.qsci_features_dir is not None:"
-    '';
-
-  dontConfigure = true;
-
-  build = ''
-    sip-install --qsci-features-dir ${qscintilla}/mkspecs/features \
-    --qsci-include-dir ${qscintilla}/include \
-    --qsci-library-dir ${qscintilla}/lib --api-dir ${qscintilla}/share";
-  '';
-  postInstall = ''
-    # Needed by pythonImportsCheck to find the module
-    export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
-  '';
-
-  # Checked using pythonImportsCheck
-  doCheck = false;
-
-  pythonImportsCheck = [ "PyQt5.Qsci" ];
-
-  meta = with lib; {
-    description = "Python binding to QScintilla, Qt based text editing control";
-    license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ lsix ];
-    homepage = "https://www.riverbankcomputing.com/software/qscintilla/";
-  };
-}
diff --git a/pkgs/development/python-modules/qscintilla/default.nix b/pkgs/development/python-modules/qscintilla/default.nix
new file mode 100644
index 000000000000..d58b591c2aac
--- /dev/null
+++ b/pkgs/development/python-modules/qscintilla/default.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+
+  pythonPackages,
+  qmake,
+  qscintilla,
+  qtbase,
+  qtmacextras ? null,
+}:
+
+let
+  qtVersion = lib.versions.major qtbase.version;
+  pyQtPackage = pythonPackages."pyqt${qtVersion}";
+
+  inherit (pythonPackages)
+    isPy3k
+    python
+    sip
+    pyqt-builder
+    ;
+in
+pythonPackages.buildPythonPackage {
+  pname = "qscintilla-qt${qtVersion}";
+  version = qscintilla.version;
+  src = qscintilla.src;
+  format = "pyproject";
+
+  disabled = !isPy3k;
+
+  nativeBuildInputs = [
+    sip
+    qmake
+    pyqt-builder
+    qscintilla
+    pythonPackages.setuptools
+  ];
+
+  buildInputs = [ qtbase ];
+
+  propagatedBuildInputs = [
+    pyQtPackage
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ qtmacextras ];
+
+  dontWrapQtApps = true;
+
+  postPatch =
+    ''
+      cd Python
+      cp pyproject-qt${qtVersion}.toml pyproject.toml
+      echo '[tool.sip.project]' >> pyproject.toml
+      echo 'sip-include-dirs = [ "${pyQtPackage}/${python.sitePackages}/PyQt${qtVersion}/bindings"]' \
+         >> pyproject.toml
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace project.py \
+        --replace \
+        "if self.project.qsci_external_lib:
+                  if self.qsci_features_dir is not None:" \
+        "if self.project.qsci_external_lib:
+                  self.builder_settings.append('QT += widgets')
+
+                  self.builder_settings.append('QT += printsupport')
+
+                  if self.qsci_features_dir is not None:"
+    '';
+
+  dontConfigure = true;
+
+  build = ''
+    sip-install --qsci-features-dir ${qscintilla}/mkspecs/features \
+    --qsci-include-dir ${qscintilla}/include \
+    --qsci-library-dir ${qscintilla}/lib --api-dir ${qscintilla}/share";
+  '';
+  postInstall = ''
+    # Needed by pythonImportsCheck to find the module
+    export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
+  '';
+
+  # Checked using pythonImportsCheck
+  doCheck = false;
+
+  pythonImportsCheck = [ "PyQt${qtVersion}.Qsci" ];
+
+  meta = with lib; {
+    description = "Python binding to QScintilla, Qt based text editing control";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ lsix ];
+    homepage = "https://www.riverbankcomputing.com/software/qscintilla/";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 77a5e85f11f1..d8a13076b3d8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15142,7 +15142,11 @@ self: super: with self; {
 
   qscintilla = self.qscintilla-qt5;
 
-  qscintilla-qt5 = pkgs.libsForQt5.callPackage ../development/python-modules/qscintilla-qt5 {
+  qscintilla-qt5 = pkgs.libsForQt5.callPackage ../development/python-modules/qscintilla {
+    pythonPackages = self;
+  };
+
+  qscintilla-qt6 = pkgs.qt6Packages.callPackage ../development/python-modules/qscintilla {
     pythonPackages = self;
   };
 
