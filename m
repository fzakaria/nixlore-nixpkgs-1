From: "chayleaf" <chayleaf-git@pavluk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.{shiboken,pyside}6: 6.5.2 -> 6.6.0
Date: Tue, 21 Nov 2023 05:29:07 +0000
Message-ID: <268872.patch.a683f652a9cf@nixpkgs.nixlore.dev>
In-Reply-To: <268872@nixpkgs.nixlore.dev>
References: <268872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268872/commits/a683f652a9cf0285704fe0d78b447e4dc1dc83a8
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://code.qt.io/cgit/pyside/pyside-setup.git/tree/doc/changelogs/changes-6.6.0
---
 .../python-modules/pyside6/default.nix        | 15 ++---------
 .../python-modules/shiboken6/default.nix      | 16 +++++++-----
 .../shiboken6/dont-ignore-python-path.patch   | 26 +++++++++++++++++++
 3 files changed, 38 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/development/python-modules/shiboken6/dont-ignore-python-path.patch

diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
index 17e98a85089d..000f81cae36e 100644
--- a/pkgs/development/python-modules/pyside6/default.nix
+++ b/pkgs/development/python-modules/pyside6/default.nix
@@ -1,29 +1,18 @@
 { lib
 , stdenv
-, fetchpatch2
 , cmake
 , ninja
 , python
 , moveBuildTree
 , shiboken6
-, libxcrypt
 }:
 
 stdenv.mkDerivation rec {
   pname = "pyside6";
 
-  inherit (shiboken6) version src;
+  inherit (shiboken6) version src postConfigure;
 
-  sourceRoot = "pyside-setup-everywhere-src-${version}/sources/${pname}";
-
-  patches = [
-    # Needed to build against qt 6.5.3, until pyside 6.5.3 is released
-    (fetchpatch2 {
-      url = "https://code.qt.io/cgit/pyside/pyside-setup.git/patch/sources/pyside6?id=63ef7628091c8827e3d0d688220d3ae165587eb2";
-      hash = "sha256-TN1xdBkrzZhNontShMC1SKyJK6a8fOk/Di3zX3kv5+I=";
-      stripLen = 2;
-    })
-  ];
+  sourceRoot = "pyside-setup-everywhere-src-${lib.removeSuffix ".0" version}/sources/${pname}";
 
   # FIXME: cmake/Macros/PySideModules.cmake supposes that all Qt frameworks on macOS
   # reside in the same directory as QtCore.framework, which is not true for Nix.
diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
index 134bc4ff2d43..981af39074d8 100644
--- a/pkgs/development/python-modules/shiboken6/default.nix
+++ b/pkgs/development/python-modules/shiboken6/default.nix
@@ -5,7 +5,6 @@
 , cmake
 , autoPatchelfHook
 , stdenv
-, libxcrypt
 }:
 
 let
@@ -13,20 +12,25 @@ let
 in
 stdenv'.mkDerivation rec {
   pname = "shiboken6";
-  version = "6.5.2";
+  version = "6.6.0";
 
   src = fetchurl {
     # https://download.qt.io/official_releases/QtForPython/shiboken6/
     url = "https://download.qt.io/official_releases/QtForPython/shiboken6/PySide6-${version}-src/pyside-setup-everywhere-src-${version}.tar.xz";
-    sha256 = "sha256-kNvx0U/NQcmKfL6kS4pJUeENC3mOFUdJdW5JRmVNG6g";
+    sha256 = "sha256-LdAC24hRqHFzNU84qoxuxC0P8frJnqQisp4t/OUtFjg=";
   };
 
-  sourceRoot = "pyside-setup-everywhere-src-${version}/sources/${pname}";
+  sourceRoot = "pyside-setup-everywhere-src-${lib.removeSuffix ".0" version}/sources/${pname}";
 
   patches = [
     ./fix-include-qt-headers.patch
+    ./dont-ignore-python-path.patch
   ];
 
+  postConfigure = ''
+    patchShebangs ../build/.qfp
+  '';
+
   nativeBuildInputs = [
     cmake
     python
@@ -47,14 +51,14 @@ stdenv'.mkDerivation rec {
     "-DBUILD_TESTS=OFF"
   ];
 
-  # Due to Shiboken.abi3.so being linked to libshiboken6.abi3.so.6.5 in the build tree,
+  # Due to Shiboken.abi3.so being linked to libshiboken6.abi3.so.6.6 in the build tree,
   # we need to remove the build tree reference from the RPATH and then add the correct
   # directory to the RPATH. On Linux, the second part is handled by autoPatchelfHook.
   # https://bugreports.qt.io/browse/PYSIDE-2233
   preFixup = ''
     echo "fixing RPATH of Shiboken.abi3.so"
   '' + lib.optionalString stdenv.isDarwin ''
-    install_name_tool -change {@rpath,$out/lib}/libshiboken6.abi3.6.5.dylib $out/${python.sitePackages}/shiboken6/Shiboken.abi3.so
+    install_name_tool -change {@rpath,$out/lib}/libshiboken6.abi3.6.6.dylib $out/${python.sitePackages}/shiboken6/Shiboken.abi3.so
   '' + lib.optionalString stdenv.isLinux ''
     patchelf $out/${python.sitePackages}/shiboken6/Shiboken.abi3.so --shrink-rpath --allowed-rpath-prefixes ${builtins.storeDir}
   '';
diff --git a/pkgs/development/python-modules/shiboken6/dont-ignore-python-path.patch b/pkgs/development/python-modules/shiboken6/dont-ignore-python-path.patch
new file mode 100644
index 000000000000..678f467c9e6c
--- /dev/null
+++ b/pkgs/development/python-modules/shiboken6/dont-ignore-python-path.patch
@@ -0,0 +1,26 @@
+diff --git a/libshiboken/CMakeLists.txt b/libshiboken/CMakeLists.txt
+index 2e558a39d..30e2aeff6 100644
+--- a/libshiboken/CMakeLists.txt
++++ b/libshiboken/CMakeLists.txt
+@@ -41,7 +41,7 @@ endif()
+ add_custom_command(
+     OUTPUT  "${CMAKE_CURRENT_BINARY_DIR}/embed/signature_bootstrap_inc.h"
+     OUTPUT  "${CMAKE_CURRENT_BINARY_DIR}/embed/signature_inc.h"
+-    COMMAND ${host_python_path} -E
++    COMMAND ${host_python_path}
+             "${CMAKE_CURRENT_SOURCE_DIR}/embed/embedding_generator.py"
+             --cmake-dir "${CMAKE_CURRENT_BINARY_DIR}/embed"
+             --use-pyc ${use_pyc_in_embedding}
+diff --git a/libshiboken/embed/embedding_generator.py b/libshiboken/embed/embedding_generator.py
+index a058fd372..6f503512d 100644
+--- a/libshiboken/embed/embedding_generator.py
++++ b/libshiboken/embed/embedding_generator.py
+@@ -42,7 +42,7 @@ from build_scripts import utils
+ 
+ 
+ def runpy(cmd, **kw):
+-    subprocess.call([sys.executable, '-E'] + cmd.split(), **kw)
++    subprocess.call([sys.executable] + cmd.split(), **kw)
+ 
+ 
+ def create_zipfile(use_pyc, quiet):
