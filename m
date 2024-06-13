From: =?utf-8?q?Matthias_Ri=C3=9Fe?= <m.risse@fz-juelich.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] pythonPackages.fs_filepicker: init at 0.3.8
Date: Thu, 13 Jun 2024 15:13:16 +0000
Message-ID: <319585.patch.8b64507d2b2a@nixpkgs.nixlore.dev>
In-Reply-To: <319585@nixpkgs.nixlore.dev>
References: <319585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319585/commits/8b64507d2b2a60bc8e7cbcee00bb27794f4284a7
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fs_filepicker/default.nix  | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/fs_filepicker/default.nix

diff --git a/pkgs/development/python-modules/fs_filepicker/default.nix b/pkgs/development/python-modules/fs_filepicker/default.nix
new file mode 100644
index 000000000000..9dab4e8a73c8
--- /dev/null
+++ b/pkgs/development/python-modules/fs_filepicker/default.nix
@@ -0,0 +1,72 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, fs
+, future
+, humanfriendly
+, mock
+, pyqt5
+, pytestCheckHook
+, pythonRelaxDepsHook
+, qt5
+}:
+
+buildPythonPackage rec {
+  pname = "fs_filepicker";
+  version = "0.3.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Open-MSS";
+    repo = pname;
+    rev = version;
+    hash = "sha256-p4Uxl+kVSNUBlfclceArfLTsJxyxHTze1FhzH2CKXvI=";
+  };
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+    qt5.wrapQtAppsHook
+  ];
+
+  propagatedBuildInputs = [
+    fs
+    future
+    humanfriendly
+    pyqt5
+  ];
+
+  nativeCheckInputs = [
+    mock
+    pytestCheckHook
+  ];
+
+  pythonRelaxDeps = [
+    "future"
+  ];
+
+  prePatch = ''
+    # Necessary to avoid a segmentation fault in the test suite
+    substituteInPlace tests/test_fs_filepicker.py \
+      --replace 'self.application = QtWidgets.QApplication([])' 'self.application = QtWidgets.QApplication.instance() or QtWidgets.QApplication([])'
+  '';
+
+  # Properly wrap the pyqt application
+  dontWrapQtApps = true;
+  preFixup = ''
+    wrapQtApp "$out/bin/fs_filepicker"
+  '';
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    export QT_PLUGIN_PATH="${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}"
+    export QT_QPA_PLATFORM_PLUGIN_PATH="${qt5.qtbase.bin}/lib/qt-${qt5.qtbase.version}/plugins";
+    export QT_QPA_PLATFORM=offscreen
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/Open-MSS/fs_filepicker";
+    description = "QT file picker (Open|Save|GetDirectory) for accessing a pyfilesystem2";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ matrss ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40d6ac04ca3d..1b4f587e8116 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4614,6 +4614,8 @@ self: super: with self; {
 
   fs = callPackage ../development/python-modules/fs { };
 
+  fs_filepicker = callPackage ../development/python-modules/fs_filepicker { };
+
   fs-s3fs = callPackage ../development/python-modules/fs-s3fs { };
 
   fschat = callPackage ../development/python-modules/fschat { };
