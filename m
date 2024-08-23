From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] aquamarine: fix build
Date: Fri, 23 Aug 2024 07:59:50 +0000
Message-ID: <336718.patch.6b25e1888763@nixpkgs.nixlore.dev>
In-Reply-To: <336718@nixpkgs.nixlore.dev>
References: <336718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336718/commits/6b25e1888763d7a5ef6414f26961ca2988ffd19a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This tries to load wayland.xml from wayland-client.pc, but it's
installed alongside wayland-scanner.
---
 ...nd.xml-is-in-wayland-scanner-pkgdata.patch | 37 +++++++++++++++++++
 pkgs/by-name/aq/aquamarine/package.nix        |  5 +++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/aq/aquamarine/CMakeLists-wayland.xml-is-in-wayland-scanner-pkgdata.patch

diff --git a/pkgs/by-name/aq/aquamarine/CMakeLists-wayland.xml-is-in-wayland-scanner-pkgdata.patch b/pkgs/by-name/aq/aquamarine/CMakeLists-wayland.xml-is-in-wayland-scanner-pkgdata.patch
new file mode 100644
index 000000000000..dbce9fe936f1
--- /dev/null
+++ b/pkgs/by-name/aq/aquamarine/CMakeLists-wayland.xml-is-in-wayland-scanner-pkgdata.patch
@@ -0,0 +1,37 @@
+From 735130758ee6fca74115ca4ec89c6d0dd26777eb Mon Sep 17 00:00:00 2001
+From: Florian Klink <flokli@flokli.de>
+Date: Mon, 19 Aug 2024 14:17:37 +0300
+Subject: [PATCH] CMakeLists: wayland.xml is in wayland-scanner pkgdatadir
+
+See https://gitlab.freedesktop.org/wayland/wayland/-/blob/6c4a695045155583a99f3fbce7bb745f79c2e726/meson.build#L129-136
+---
+ CMakeLists.txt | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index fc4db31..a61e375 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -71,8 +71,8 @@ endif()
+ # Protocols
+ pkg_get_variable(WAYLAND_PROTOCOLS_DIR wayland-protocols pkgdatadir)
+ message(STATUS "Found wayland-protocols at ${WAYLAND_PROTOCOLS_DIR}")
+-pkg_get_variable(WAYLAND_CLIENT_DIR wayland-client pkgdatadir)
+-message(STATUS "Found wayland-client at ${WAYLAND_CLIENT_DIR}")
++pkg_get_variable(WAYLAND_SCANNER_PKGDATA_DIR wayland-scanner pkgdatadir)
++message(STATUS "Found wayland-scanner pkgdatadir at ${WAYLAND_SCANNER_PKGDATA_DIR}")
+ 
+ function(protocolNew protoPath protoName external)
+   if(external)
+@@ -94,7 +94,7 @@ function(protocolWayland)
+     OUTPUT ${CMAKE_SOURCE_DIR}/protocols/wayland.cpp
+            ${CMAKE_SOURCE_DIR}/protocols/wayland.hpp
+     COMMAND hyprwayland-scanner --wayland-enums --client
+-            ${WAYLAND_CLIENT_DIR}/wayland.xml ${CMAKE_SOURCE_DIR}/protocols/
++            ${WAYLAND_SCANNER_PKGDATA_DIR}/wayland.xml ${CMAKE_SOURCE_DIR}/protocols/
+     WORKING_DIRECTORY ${CMAKE_SOURCE_DIR})
+   target_sources(aquamarine PRIVATE protocols/wayland.cpp protocols/wayland.hpp)
+ endfunction()
+-- 
+2.45.2
+
diff --git a/pkgs/by-name/aq/aquamarine/package.nix b/pkgs/by-name/aq/aquamarine/package.nix
index da7bb52a9dd6..6c8290f4d721 100644
--- a/pkgs/by-name/aq/aquamarine/package.nix
+++ b/pkgs/by-name/aq/aquamarine/package.nix
@@ -19,6 +19,7 @@
   udev,
   wayland,
   wayland-protocols,
+  wayland-scanner,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "aquamarine";
@@ -31,6 +32,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1RYuBS/CQhtyIeXrLDvGWJhuVG1kiQMG+aYaBkoGnEU=";
   };
 
+  # https://github.com/hyprwm/aquamarine/pull/55
+  patches = [ ./CMakeLists-wayland.xml-is-in-wayland-scanner-pkgdata.patch ];
+
   nativeBuildInputs = [
     cmake
     hyprwayland-scanner
@@ -51,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     udev
     wayland
     wayland-protocols
+    wayland-scanner
   ];
 
   strictDeps = true;
