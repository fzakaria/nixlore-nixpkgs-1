From: "Kyle Chui" <kyle.chui+github@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logiops: make 0.2.3 default
Date: Wed, 06 Mar 2024 20:45:41 +0000
Message-ID: <293843.patch.e11bb15a7d03@nixpkgs.nixlore.dev>
In-Reply-To: <293843@nixpkgs.nixlore.dev>
References: <293843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293843/commits/e11bb15a7d0391fcaa9aa86c8178cc43d711fb2b
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The newest version of `logiops` has quite a few bugs, the issues would
be quite hard to fix, and the package seems to have been unmaintained
for the last 8 months. See:

https://github.com/PixlOne/logiops/issues/409
https://github.com/NixOS/nixpkgs/pull/289701#issuecomment-1979679688
---
 pkgs/by-name/lo/logiops/package.nix           | 50 ++++-------------
 ..._POLICY_INSTALL_DIR-externally-overr.patch | 30 ----------
 pkgs/by-name/lo/logiops_0_2_3/package.nix     | 26 ---------
 pkgs/by-name/lo/logiops_0_3_3/package.nix     | 56 +++++++++++++++++++
 ..._POLICY_INSTALL_DIR-externally-overr.patch | 30 ++++++++++
 5 files changed, 96 insertions(+), 96 deletions(-)
 delete mode 100644 pkgs/by-name/lo/logiops/pkgs0001-Make-DBUS_SYSTEM_POLICY_INSTALL_DIR-externally-overr.patch
 delete mode 100644 pkgs/by-name/lo/logiops_0_2_3/package.nix
 create mode 100644 pkgs/by-name/lo/logiops_0_3_3/package.nix
 create mode 100644 pkgs/by-name/lo/logiops_0_3_3/pkgs0001-Make-DBUS_SYSTEM_POLICY_INSTALL_DIR-externally-overr.patch

diff --git a/pkgs/by-name/lo/logiops/package.nix b/pkgs/by-name/lo/logiops/package.nix
index e8cb020a32c5..71283a406214 100644
--- a/pkgs/by-name/lo/logiops/package.nix
+++ b/pkgs/by-name/lo/logiops/package.nix
@@ -1,51 +1,21 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  cmake,
-  glib,
-  udev,
-  libevdev,
-  libconfig,
-}:
+{ lib, stdenv, fetchFromGitHub, pkg-config, cmake, udev, libevdev, libconfig }:
 
-stdenv.mkDerivation (oldAttrs: {
+stdenv.mkDerivation rec {
   pname = "logiops";
-  version = "0.3.3";
+  version = "0.2.3";
 
   src = fetchFromGitHub {
-    owner = "PixlOne";
+    owner = "pixlone";
     repo = "logiops";
-    rev = "v${oldAttrs.version}";
-    sha256 = "sha256-9nFTud5szQN8jpG0e/Bkp+I9ELldfo66SdfVCUTuekg=";
-    # In v0.3.0, the `ipcgull` submodule was added as a dependency
-    # https://github.com/PixlOne/logiops/releases/tag/v0.3.0
-    fetchSubmodules = true;
+    rev = "v${version}";
+    sha256 = "sha256-1v728hbIM2ODtB+r6SYzItczRJCsbuTvhYD2OUM1+/E=";
   };
 
-  patches = [
-    ./pkgs0001-Make-DBUS_SYSTEM_POLICY_INSTALL_DIR-externally-overr.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs = [
-    udev
-    libevdev
-    libconfig
-    glib
-  ];
-
-  cmakeFlags = [
-    "-DLOGIOPS_VERSION=${oldAttrs.version}"
-    "-DDBUS_SYSTEM_POLICY_INSTALL_DIR=${placeholder "out"}/share/dbus-1/system.d"
-  ];
-
   PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
 
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ udev libevdev libconfig ];
+
   meta = with lib; {
     description = "Unofficial userspace driver for HID++ Logitech devices";
     homepage = "https://github.com/PixlOne/logiops";
@@ -53,4 +23,4 @@ stdenv.mkDerivation (oldAttrs: {
     maintainers = with maintainers; [ ckie ];
     platforms = with platforms; linux;
   };
-})
+}
diff --git a/pkgs/by-name/lo/logiops/pkgs0001-Make-DBUS_SYSTEM_POLICY_INSTALL_DIR-externally-overr.patch b/pkgs/by-name/lo/logiops/pkgs0001-Make-DBUS_SYSTEM_POLICY_INSTALL_DIR-externally-overr.patch
deleted file mode 100644
index 1c3ab61dd601..000000000000
--- a/pkgs/by-name/lo/logiops/pkgs0001-Make-DBUS_SYSTEM_POLICY_INSTALL_DIR-externally-overr.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-From b7588376e20661c8d79e7472732244c70b8e7d3f Mon Sep 17 00:00:00 2001
-From: ckie <git-525ff67@ckie.dev>
-Date: Mon, 16 Oct 2023 02:02:38 +0300
-Subject: [PATCH] Make DBUS_SYSTEM_POLICY_INSTALL_DIR externally overrideable
-
----
- src/logid/CMakeLists.txt | 6 ++++--
- 1 file changed, 4 insertions(+), 2 deletions(-)
-
-diff --git a/src/logid/CMakeLists.txt b/src/logid/CMakeLists.txt
-index b2616c8..58d6719 100644
---- a/src/logid/CMakeLists.txt
-+++ b/src/logid/CMakeLists.txt
-@@ -111,9 +111,11 @@ elseif (NOT SYSTEMD_FOUND AND SYSTEMD_SERVICES_INSTALL_DIR)
- endif ()
-
- # Install DBus conf
--# TODO: Is there a better way of setting the system policy directory?
--set(DBUS_SYSTEM_POLICY_INSTALL_DIR "/usr/share/dbus-1/system.d")
- configure_file(logiops-dbus.conf.in ${CMAKE_BINARY_DIR}/pizza.pixl.LogiOps.conf)
-+if (NOT DEFINED DBUS_SYSTEM_POLICY_INSTALL_DIR)
-+    # TODO: Is there a better way of setting the system policy directory?
-+    set(DBUS_SYSTEM_POLICY_INSTALL_DIR "/usr/share/dbus-1/system.d")
-+endif ()
- message(STATUS "dbus system policy will be installed at ${DBUS_SYSTEM_POLICY_INSTALL_DIR}")
- install(FILES ${CMAKE_BINARY_DIR}/pizza.pixl.LogiOps.conf
-         DESTINATION ${DBUS_SYSTEM_POLICY_INSTALL_DIR}
--- 
-2.42.0
-
diff --git a/pkgs/by-name/lo/logiops_0_2_3/package.nix b/pkgs/by-name/lo/logiops_0_2_3/package.nix
deleted file mode 100644
index 71283a406214..000000000000
--- a/pkgs/by-name/lo/logiops_0_2_3/package.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, cmake, udev, libevdev, libconfig }:
-
-stdenv.mkDerivation rec {
-  pname = "logiops";
-  version = "0.2.3";
-
-  src = fetchFromGitHub {
-    owner = "pixlone";
-    repo = "logiops";
-    rev = "v${version}";
-    sha256 = "sha256-1v728hbIM2ODtB+r6SYzItczRJCsbuTvhYD2OUM1+/E=";
-  };
-
-  PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
-
-  nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ udev libevdev libconfig ];
-
-  meta = with lib; {
-    description = "Unofficial userspace driver for HID++ Logitech devices";
-    homepage = "https://github.com/PixlOne/logiops";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ckie ];
-    platforms = with platforms; linux;
-  };
-}
diff --git a/pkgs/by-name/lo/logiops_0_3_3/package.nix b/pkgs/by-name/lo/logiops_0_3_3/package.nix
new file mode 100644
index 000000000000..e8cb020a32c5
--- /dev/null
+++ b/pkgs/by-name/lo/logiops_0_3_3/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  glib,
+  udev,
+  libevdev,
+  libconfig,
+}:
+
+stdenv.mkDerivation (oldAttrs: {
+  pname = "logiops";
+  version = "0.3.3";
+
+  src = fetchFromGitHub {
+    owner = "PixlOne";
+    repo = "logiops";
+    rev = "v${oldAttrs.version}";
+    sha256 = "sha256-9nFTud5szQN8jpG0e/Bkp+I9ELldfo66SdfVCUTuekg=";
+    # In v0.3.0, the `ipcgull` submodule was added as a dependency
+    # https://github.com/PixlOne/logiops/releases/tag/v0.3.0
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    ./pkgs0001-Make-DBUS_SYSTEM_POLICY_INSTALL_DIR-externally-overr.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    udev
+    libevdev
+    libconfig
+    glib
+  ];
+
+  cmakeFlags = [
+    "-DLOGIOPS_VERSION=${oldAttrs.version}"
+    "-DDBUS_SYSTEM_POLICY_INSTALL_DIR=${placeholder "out"}/share/dbus-1/system.d"
+  ];
+
+  PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
+
+  meta = with lib; {
+    description = "Unofficial userspace driver for HID++ Logitech devices";
+    homepage = "https://github.com/PixlOne/logiops";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ ckie ];
+    platforms = with platforms; linux;
+  };
+})
diff --git a/pkgs/by-name/lo/logiops_0_3_3/pkgs0001-Make-DBUS_SYSTEM_POLICY_INSTALL_DIR-externally-overr.patch b/pkgs/by-name/lo/logiops_0_3_3/pkgs0001-Make-DBUS_SYSTEM_POLICY_INSTALL_DIR-externally-overr.patch
new file mode 100644
index 000000000000..1c3ab61dd601
--- /dev/null
+++ b/pkgs/by-name/lo/logiops_0_3_3/pkgs0001-Make-DBUS_SYSTEM_POLICY_INSTALL_DIR-externally-overr.patch
@@ -0,0 +1,30 @@
+From b7588376e20661c8d79e7472732244c70b8e7d3f Mon Sep 17 00:00:00 2001
+From: ckie <git-525ff67@ckie.dev>
+Date: Mon, 16 Oct 2023 02:02:38 +0300
+Subject: [PATCH] Make DBUS_SYSTEM_POLICY_INSTALL_DIR externally overrideable
+
+---
+ src/logid/CMakeLists.txt | 6 ++++--
+ 1 file changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/src/logid/CMakeLists.txt b/src/logid/CMakeLists.txt
+index b2616c8..58d6719 100644
+--- a/src/logid/CMakeLists.txt
++++ b/src/logid/CMakeLists.txt
+@@ -111,9 +111,11 @@ elseif (NOT SYSTEMD_FOUND AND SYSTEMD_SERVICES_INSTALL_DIR)
+ endif ()
+
+ # Install DBus conf
+-# TODO: Is there a better way of setting the system policy directory?
+-set(DBUS_SYSTEM_POLICY_INSTALL_DIR "/usr/share/dbus-1/system.d")
+ configure_file(logiops-dbus.conf.in ${CMAKE_BINARY_DIR}/pizza.pixl.LogiOps.conf)
++if (NOT DEFINED DBUS_SYSTEM_POLICY_INSTALL_DIR)
++    # TODO: Is there a better way of setting the system policy directory?
++    set(DBUS_SYSTEM_POLICY_INSTALL_DIR "/usr/share/dbus-1/system.d")
++endif ()
+ message(STATUS "dbus system policy will be installed at ${DBUS_SYSTEM_POLICY_INSTALL_DIR}")
+ install(FILES ${CMAKE_BINARY_DIR}/pizza.pixl.LogiOps.conf
+         DESTINATION ${DBUS_SYSTEM_POLICY_INSTALL_DIR}
+-- 
+2.42.0
+
