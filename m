From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] xlink-luxonis: init at 2020.2
Date: Fri, 20 Sep 2024 14:49:54 +0000
Message-ID: <343281.patch.13a77408509e@nixpkgs.nixlore.dev>
In-Reply-To: <343281@nixpkgs.nixlore.dev>
References: <343281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343281/commits/13a77408509e0aec6165c9cb217a2f38240dfebf
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-allow-setting-libusb-paths.patch     | 15 ++++++
 pkgs/by-name/xl/xlink-luxonis/package.nix     | 49 +++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/xl/xlink-luxonis/0001-allow-setting-libusb-paths.patch
 create mode 100644 pkgs/by-name/xl/xlink-luxonis/package.nix

diff --git a/pkgs/by-name/xl/xlink-luxonis/0001-allow-setting-libusb-paths.patch b/pkgs/by-name/xl/xlink-luxonis/0001-allow-setting-libusb-paths.patch
new file mode 100644
index 000000000000..3c1c7d7499fe
--- /dev/null
+++ b/pkgs/by-name/xl/xlink-luxonis/0001-allow-setting-libusb-paths.patch
@@ -0,0 +1,15 @@
+diff --git a/XLink.cmake b/XLink.cmake
+index 8d55186..3a65233 100644
+--- a/XLink.cmake
++++ b/XLink.cmake
+@@ -19,8 +19,8 @@ if(WIN32)
+ else()
+     find_package(Threads REQUIRED)
+ 
+-    find_path(LIBUSB_INCLUDE_DIR NAMES libusb.h PATH_SUFFIXES "include" "libusb" "libusb-1.0")
+-    find_library(LIBUSB_LIBRARY NAMES usb-1.0 PATH_SUFFIXES "lib")
++    set(LIBUSB_INCLUDE_DIR "@LIBUSB_INCLUDE_DIR@")
++    set(LIBUSB_LIBRARY "@LIBUSB_LIBRARY@")
+ 
+     if(NOT LIBUSB_INCLUDE_DIR OR NOT LIBUSB_LIBRARY)
+         message(FATAL_ERROR "libusb is required")
diff --git a/pkgs/by-name/xl/xlink-luxonis/package.nix b/pkgs/by-name/xl/xlink-luxonis/package.nix
new file mode 100644
index 000000000000..12ba76d75bd3
--- /dev/null
+++ b/pkgs/by-name/xl/xlink-luxonis/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  libusb1,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xlink-luxonis";
+  version = "2020.2";
+
+  src = fetchFromGitHub {
+    owner = "luxonis";
+    repo = "xlink";
+    rev = "refs/tags/luxonis-${finalAttrs.version}";
+    hash = "sha256-3jP0Z23M78xyY3CVMYtg5D96klZp0stae850SPqqmdE=";
+  };
+
+  # Patches adapted from https://github.com/luxonis/depthai-core/issues/447#issuecomment-1164015416
+  patches = [ ./0001-allow-setting-libusb-paths.patch ];
+
+  postPatch = ''
+    sed -i "s|@LIBUSB_INCLUDE_DIR@|${libusb1.dev}/include/libusb-1.0|" XLink.cmake
+    sed -i "s|@LIBUSB_LIBRARY@|${libusb1}/lib/libusb-1.0.so|" XLink.cmake
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    libusb1
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "HUNTER_ENABLED" false)
+    (lib.cmakeBool "XLINK_LIBUSB_SYSTEM" true)
+  ];
+
+  meta = {
+    description = "A cross-platform library for communicating with devices over various physical links [Luxonis fork]";
+    homepage = "https://github.com/luxonis/XLink";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 tmayoff ];
+  };
+})
