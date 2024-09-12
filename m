From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpi-imager: migrate to pkgs/by-name and reformat with nixfmt-rfc-style
Date: Thu, 12 Sep 2024 17:59:57 +0000
Message-ID: <341427.patch.fc61ce1f8ccd@nixpkgs.nixlore.dev>
In-Reply-To: <341427@nixpkgs.nixlore.dev>
References: <341427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341427/commits/fc61ce1f8ccd9134b5cd8a2aba6591c918bdf5a5
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/rp/rpi-imager/lsblkCheckFix.patch | 16 ++++
 pkgs/by-name/rp/rpi-imager/package.nix        | 86 +++++++++++++++++++
 pkgs/tools/misc/rpi-imager/default.nix        | 84 ------------------
 .../tools/misc/rpi-imager/lsblkCheckFix.patch | 16 ----
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 102 insertions(+), 102 deletions(-)
 create mode 100644 pkgs/by-name/rp/rpi-imager/lsblkCheckFix.patch
 create mode 100644 pkgs/by-name/rp/rpi-imager/package.nix
 delete mode 100644 pkgs/tools/misc/rpi-imager/default.nix
 delete mode 100644 pkgs/tools/misc/rpi-imager/lsblkCheckFix.patch

diff --git a/pkgs/by-name/rp/rpi-imager/lsblkCheckFix.patch b/pkgs/by-name/rp/rpi-imager/lsblkCheckFix.patch
new file mode 100644
index 000000000000..aa4fdeecfdb0
--- /dev/null
+++ b/pkgs/by-name/rp/rpi-imager/lsblkCheckFix.patch
@@ -0,0 +1,16 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 170ce7a..063a137 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -332,11 +332,6 @@ else()
+         if (NOT LSBLK)
+             message(FATAL_ERROR "Unable to locate lsblk (used for disk enumeration)")
+         endif()
+-
+-        execute_process(COMMAND "${LSBLK}" "--json" OUTPUT_QUIET RESULT_VARIABLE ret)
+-        if (ret EQUAL "1")
+-            message(FATAL_ERROR "util-linux package too old. lsblk does not support --json (used for disk enumeration)")
+-        endif()
+     endif()
+
+     configure_file(
diff --git a/pkgs/by-name/rp/rpi-imager/package.nix b/pkgs/by-name/rp/rpi-imager/package.nix
new file mode 100644
index 000000000000..ad04c817d5eb
--- /dev/null
+++ b/pkgs/by-name/rp/rpi-imager/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  curl,
+  fetchFromGitHub,
+  libarchive,
+  nix-update-script,
+  pkg-config,
+  qt5,
+  testers,
+  util-linux,
+  xz,
+  enableTelemetry ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rpi-imager";
+  version = "1.8.5";
+
+  src = fetchFromGitHub {
+    owner = "raspberrypi";
+    repo = "rpi-imager";
+    rev = "refs/tags/v${finalAttrs.version}";
+    sha256 = "sha256-JrotKMyAgQO3Y5RsFAar9N5/wDpWiBcy8RfvBWDiJMs=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  # By default, the builder checks for JSON support in lsblk by running "lsblk --json",
+  # but that throws an error, as /sys/dev doesn't exist in the sandbox.
+  # This patch removes the check.
+  patches = [ ./lsblkCheckFix.patch ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt5.wrapQtAppsHook
+    util-linux
+  ];
+
+  buildInputs =
+    [
+      curl
+      libarchive
+      qt5.qtbase
+      qt5.qtdeclarative
+      qt5.qtgraphicaleffects
+      qt5.qtquickcontrols2
+      qt5.qtsvg
+      qt5.qttools
+      xz
+    ]
+    ++ lib.optionals stdenv.isLinux [
+      qt5.qtwayland
+    ];
+
+  # Disable telemetry and update check.
+  cmakeFlags = lib.optionals (!enableTelemetry) [
+    "-DENABLE_CHECK_VERSION=OFF"
+    "-DENABLE_TELEMETRY=OFF"
+  ];
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "QT_QPA_PLATFORM=offscreen rpi-imager --version";
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    description = "Raspberry Pi Imaging Utility";
+    homepage = "https://github.com/raspberrypi/rpi-imager/";
+    changelog = "https://github.com/raspberrypi/rpi-imager/releases/tag/v${finalAttrs.version}";
+    license = licenses.asl20;
+    mainProgram = "rpi-imager";
+    maintainers = with maintainers; [
+      ymarkus
+      anthonyroussel
+    ];
+    platforms = platforms.all;
+    # does not build on darwin
+    broken = stdenv.isDarwin;
+  };
+})
diff --git a/pkgs/tools/misc/rpi-imager/default.nix b/pkgs/tools/misc/rpi-imager/default.nix
deleted file mode 100644
index 2a68d92b9c13..000000000000
--- a/pkgs/tools/misc/rpi-imager/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, wrapQtAppsHook
-, cmake
-, pkg-config
-, util-linux
-, curl
-, libarchive
-, qtbase
-, qtdeclarative
-, qtsvg
-, qttools
-, qtquickcontrols2
-, qtgraphicaleffects
-, xz
-, testers
-, nix-update-script
-, enableTelemetry ? false
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rpi-imager";
-  version = "1.8.5";
-
-  src = fetchFromGitHub {
-    owner = "raspberrypi";
-    repo = "rpi-imager";
-    rev = "refs/tags/v${finalAttrs.version}";
-    sha256 = "sha256-JrotKMyAgQO3Y5RsFAar9N5/wDpWiBcy8RfvBWDiJMs=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    util-linux
-    wrapQtAppsHook
-  ];
-
-  # Disable telemetry and update check.
-  cmakeFlags = lib.optionals (!enableTelemetry) [
-    "-DENABLE_CHECK_VERSION=OFF"
-    "-DENABLE_TELEMETRY=OFF"
-  ];
-
-  buildInputs = [
-    curl
-    libarchive
-    qtbase
-    qtdeclarative
-    qtsvg
-    qttools
-    qtquickcontrols2
-    qtgraphicaleffects
-    xz
-  ];
-
-  sourceRoot = "${finalAttrs.src.name}/src";
-
-  /* By default, the builder checks for JSON support in lsblk by running "lsblk --json",
-    but that throws an error, as /sys/dev doesn't exist in the sandbox.
-    This patch removes the check. */
-  patches = [ ./lsblkCheckFix.patch ];
-
-  passthru = {
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-      command = "QT_QPA_PLATFORM=offscreen rpi-imager --version";
-    };
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    description = "Raspberry Pi Imaging Utility";
-    homepage = "https://github.com/raspberrypi/rpi-imager/";
-    changelog = "https://github.com/raspberrypi/rpi-imager/releases/tag/v${finalAttrs.version}";
-    license = licenses.asl20;
-    mainProgram = "rpi-imager";
-    maintainers = with maintainers; [ ymarkus anthonyroussel ];
-    platforms = platforms.all;
-    # does not build on darwin
-    broken = stdenv.isDarwin;
-  };
-})
diff --git a/pkgs/tools/misc/rpi-imager/lsblkCheckFix.patch b/pkgs/tools/misc/rpi-imager/lsblkCheckFix.patch
deleted file mode 100644
index aa4fdeecfdb0..000000000000
--- a/pkgs/tools/misc/rpi-imager/lsblkCheckFix.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 170ce7a..063a137 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -332,11 +332,6 @@ else()
-         if (NOT LSBLK)
-             message(FATAL_ERROR "Unable to locate lsblk (used for disk enumeration)")
-         endif()
--
--        execute_process(COMMAND "${LSBLK}" "--json" OUTPUT_QUIET RESULT_VARIABLE ret)
--        if (ret EQUAL "1")
--            message(FATAL_ERROR "util-linux package too old. lsblk does not support --json (used for disk enumeration)")
--        endif()
-     endif()
-
-     configure_file(
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd5e3b427ba9..2c9708b3c6fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12144,8 +12144,6 @@ with pkgs;
 
   rpPPPoE = callPackage ../tools/networking/rp-pppoe { };
 
-  rpi-imager = libsForQt5.callPackage ../tools/misc/rpi-imager { };
-
   rpiboot = callPackage ../development/misc/rpiboot { };
 
   rpm = callPackage ../tools/package-management/rpm {
