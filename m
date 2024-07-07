From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libtorrent-rasterbar-2_0_x: migrate to pkgs/by-name
Date: Sun, 07 Jul 2024 16:04:36 +0000
Message-ID: <325297.patch.e224800f9379@nixpkgs.nixlore.dev>
In-Reply-To: <325297@nixpkgs.nixlore.dev>
References: <325297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325297/commits/e224800f937941cf38c47d23ed57c8429f229651
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../distutils.patch                           | 20 ++++++
 .../li/libtorrent-rasterbar-2_0_x/package.nix | 66 +++++++++++++++++++
 .../libtorrent-rasterbar/default.nix          | 66 -------------------
 .../libtorrent-rasterbar/distutils.patch      | 20 ------
 pkgs/top-level/all-packages.nix               |  5 --
 pkgs/top-level/python-packages.nix            |  2 +-
 6 files changed, 87 insertions(+), 92 deletions(-)
 create mode 100644 pkgs/by-name/li/libtorrent-rasterbar-2_0_x/distutils.patch
 create mode 100644 pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
 delete mode 100644 pkgs/development/libraries/libtorrent-rasterbar/default.nix
 delete mode 100644 pkgs/development/libraries/libtorrent-rasterbar/distutils.patch

diff --git a/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/distutils.patch b/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/distutils.patch
new file mode 100644
index 000000000000..57c90b69808c
--- /dev/null
+++ b/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/distutils.patch
@@ -0,0 +1,20 @@
+diff --git a/bindings/python/CMakeLists.txt b/bindings/python/CMakeLists.txt
+index 2f4de4854..a68d547e6 100644
+--- a/bindings/python/CMakeLists.txt
++++ b/bindings/python/CMakeLists.txt
+@@ -95,8 +95,13 @@ if (python-install-system-dir)
+ else()
+ 	execute_process(
+ 		COMMAND "${Python3_EXECUTABLE}" -c [=[
+-import distutils.sysconfig
+-print(distutils.sysconfig.get_python_lib(prefix='', plat_specific=True))
++try:
++	import distutils.sysconfig
++	print(distutils.sysconfig.get_python_lib(prefix='', plat_specific=True))
++except ModuleNotFoundError:
++	import os, sys
++	version = f"{sys.version_info.major}.{sys.version_info.minor}"
++	print(os.sep.join(["lib", f"python{version}", "site-packages"]))
+ ]=]
+ 		OUTPUT_VARIABLE _PYTHON3_SITE_ARCH
+ 		OUTPUT_STRIP_TRAILING_WHITESPACE
diff --git a/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
new file mode 100644
index 000000000000..573fd5ad5b63
--- /dev/null
+++ b/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
@@ -0,0 +1,66 @@
+{ lib, stdenv, fetchFromGitHub, cmake
+, zlib, boost, openssl, python3, ncurses, darwin
+}:
+
+let
+  version = "2.0.10";
+
+  # Make sure we override python, so the correct version is chosen
+  boostPython = boost.override { enablePython = true; python = python3; };
+
+in stdenv.mkDerivation {
+  pname = "libtorrent-rasterbar";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "arvidn";
+    repo = "libtorrent";
+    rev = "v${version}";
+    sha256 = "sha256-JrAYtoS8wNmmhbgnprD7vNz1N64ekIryjK77rAKTyaQ=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ boostPython openssl zlib python3 ncurses ]
+    ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];
+
+  patches = [
+    # provide distutils alternative for python 3.12
+    ./distutils.patch
+  ];
+
+  # https://github.com/arvidn/libtorrent/issues/6865
+  postPatch = ''
+    substituteInPlace cmake/Modules/GeneratePkgConfig/target-compile-settings.cmake.in \
+      --replace 'set(_INSTALL_LIBDIR "@CMAKE_INSTALL_LIBDIR@")' \
+                'set(_INSTALL_LIBDIR "@CMAKE_INSTALL_LIBDIR@")
+                 set(_INSTALL_FULL_LIBDIR "@CMAKE_INSTALL_FULL_LIBDIR@")'
+    substituteInPlace cmake/Modules/GeneratePkgConfig/pkg-config.cmake.in \
+      --replace '$'{prefix}/@_INSTALL_LIBDIR@ @_INSTALL_FULL_LIBDIR@
+  '';
+
+  postInstall = ''
+    moveToOutput "include" "$dev"
+    moveToOutput "lib/${python3.libPrefix}" "$python"
+  '';
+
+  postFixup = ''
+    substituteInPlace "$dev/lib/cmake/LibtorrentRasterbar/LibtorrentRasterbarTargets-release.cmake" \
+      --replace "\''${_IMPORT_PREFIX}/lib" "$out/lib"
+  '';
+
+  outputs = [ "out" "dev" "python" ];
+
+  cmakeFlags = [
+    "-Dpython-bindings=on"
+  ];
+
+  meta = with lib; {
+    homepage = "https://libtorrent.org/";
+    description = "C++ BitTorrent implementation focusing on efficiency and scalability";
+    license = licenses.bsd3;
+    maintainers = [ ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/libtorrent-rasterbar/default.nix b/pkgs/development/libraries/libtorrent-rasterbar/default.nix
deleted file mode 100644
index 55c284987a9b..000000000000
--- a/pkgs/development/libraries/libtorrent-rasterbar/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake
-, zlib, boost, openssl, python, ncurses, SystemConfiguration
-}:
-
-let
-  version = "2.0.10";
-
-  # Make sure we override python, so the correct version is chosen
-  boostPython = boost.override { enablePython = true; inherit python; };
-
-in stdenv.mkDerivation {
-  pname = "libtorrent-rasterbar";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "arvidn";
-    repo = "libtorrent";
-    rev = "v${version}";
-    sha256 = "sha256-JrAYtoS8wNmmhbgnprD7vNz1N64ekIryjK77rAKTyaQ=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [ boostPython openssl zlib python ncurses ]
-    ++ lib.optionals stdenv.isDarwin [ SystemConfiguration ];
-
-  patches = [
-    # provide distutils alternative for python 3.12
-    ./distutils.patch
-  ];
-
-  # https://github.com/arvidn/libtorrent/issues/6865
-  postPatch = ''
-    substituteInPlace cmake/Modules/GeneratePkgConfig/target-compile-settings.cmake.in \
-      --replace 'set(_INSTALL_LIBDIR "@CMAKE_INSTALL_LIBDIR@")' \
-                'set(_INSTALL_LIBDIR "@CMAKE_INSTALL_LIBDIR@")
-                 set(_INSTALL_FULL_LIBDIR "@CMAKE_INSTALL_FULL_LIBDIR@")'
-    substituteInPlace cmake/Modules/GeneratePkgConfig/pkg-config.cmake.in \
-      --replace '$'{prefix}/@_INSTALL_LIBDIR@ @_INSTALL_FULL_LIBDIR@
-  '';
-
-  postInstall = ''
-    moveToOutput "include" "$dev"
-    moveToOutput "lib/${python.libPrefix}" "$python"
-  '';
-
-  postFixup = ''
-    substituteInPlace "$dev/lib/cmake/LibtorrentRasterbar/LibtorrentRasterbarTargets-release.cmake" \
-      --replace "\''${_IMPORT_PREFIX}/lib" "$out/lib"
-  '';
-
-  outputs = [ "out" "dev" "python" ];
-
-  cmakeFlags = [
-    "-Dpython-bindings=on"
-  ];
-
-  meta = with lib; {
-    homepage = "https://libtorrent.org/";
-    description = "C++ BitTorrent implementation focusing on efficiency and scalability";
-    license = licenses.bsd3;
-    maintainers = [ ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/libtorrent-rasterbar/distutils.patch b/pkgs/development/libraries/libtorrent-rasterbar/distutils.patch
deleted file mode 100644
index 57c90b69808c..000000000000
--- a/pkgs/development/libraries/libtorrent-rasterbar/distutils.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/bindings/python/CMakeLists.txt b/bindings/python/CMakeLists.txt
-index 2f4de4854..a68d547e6 100644
---- a/bindings/python/CMakeLists.txt
-+++ b/bindings/python/CMakeLists.txt
-@@ -95,8 +95,13 @@ if (python-install-system-dir)
- else()
- 	execute_process(
- 		COMMAND "${Python3_EXECUTABLE}" -c [=[
--import distutils.sysconfig
--print(distutils.sysconfig.get_python_lib(prefix='', plat_specific=True))
-+try:
-+	import distutils.sysconfig
-+	print(distutils.sysconfig.get_python_lib(prefix='', plat_specific=True))
-+except ModuleNotFoundError:
-+	import os, sys
-+	version = f"{sys.version_info.major}.{sys.version_info.minor}"
-+	print(os.sep.join(["lib", f"python{version}", "site-packages"]))
- ]=]
- 		OUTPUT_VARIABLE _PYTHON3_SITE_ARCH
- 		OUTPUT_STRIP_TRAILING_WHITESPACE
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b08a863961ba..73fd44b1cf4f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22625,11 +22625,6 @@ with pkgs;
 
   libtomcrypt = callPackage ../development/libraries/libtomcrypt { };
 
-  libtorrent-rasterbar-2_0_x = callPackage ../development/libraries/libtorrent-rasterbar {
-    inherit (darwin.apple_sdk.frameworks) SystemConfiguration;
-    python = python3;
-  };
-
   libtorrent-rasterbar-1_2_x = callPackage ../development/libraries/libtorrent-rasterbar/1.2.nix {
     inherit (darwin.apple_sdk.frameworks) SystemConfiguration;
     python = python3;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5cd47e370b09..e23d65b5ce22 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6879,7 +6879,7 @@ self: super: with self; {
 
   libtmux = callPackage ../development/python-modules/libtmux { };
 
-  libtorrent-rasterbar = (toPythonModule (pkgs.libtorrent-rasterbar.override { inherit python; })).python;
+  libtorrent-rasterbar = (toPythonModule (pkgs.libtorrent-rasterbar.override { python3 = python; })).python;
 
   libusb1 = callPackage ../development/python-modules/libusb1 {
     inherit (pkgs) libusb1;
