From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aquamarine: 0.3.1 -> 0.3.3
Date: Mon, 19 Aug 2024 22:04:26 +0000
Message-ID: <335930.patch.25327c029e7d@nixpkgs.nixlore.dev>
In-Reply-To: <335930@nixpkgs.nixlore.dev>
References: <335930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335930/commits/25327c029e7dcf433f0386d5ab9728bed53ce484
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix changelog link
---
 ...nd.xml-is-in-wayland-scanner-pkgdata.patch | 37 -------------------
 pkgs/by-name/aq/aquamarine/package.nix        |  9 ++---
 2 files changed, 3 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/aq/aquamarine/CMakeLists-wayland.xml-is-in-wayland-scanner-pkgdata.patch

diff --git a/pkgs/by-name/aq/aquamarine/CMakeLists-wayland.xml-is-in-wayland-scanner-pkgdata.patch b/pkgs/by-name/aq/aquamarine/CMakeLists-wayland.xml-is-in-wayland-scanner-pkgdata.patch
deleted file mode 100644
index dbce9fe936f1..000000000000
--- a/pkgs/by-name/aq/aquamarine/CMakeLists-wayland.xml-is-in-wayland-scanner-pkgdata.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-From 735130758ee6fca74115ca4ec89c6d0dd26777eb Mon Sep 17 00:00:00 2001
-From: Florian Klink <flokli@flokli.de>
-Date: Mon, 19 Aug 2024 14:17:37 +0300
-Subject: [PATCH] CMakeLists: wayland.xml is in wayland-scanner pkgdatadir
-
-See https://gitlab.freedesktop.org/wayland/wayland/-/blob/6c4a695045155583a99f3fbce7bb745f79c2e726/meson.build#L129-136
----
- CMakeLists.txt | 6 +++---
- 1 file changed, 3 insertions(+), 3 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index fc4db31..a61e375 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -71,8 +71,8 @@ endif()
- # Protocols
- pkg_get_variable(WAYLAND_PROTOCOLS_DIR wayland-protocols pkgdatadir)
- message(STATUS "Found wayland-protocols at ${WAYLAND_PROTOCOLS_DIR}")
--pkg_get_variable(WAYLAND_CLIENT_DIR wayland-client pkgdatadir)
--message(STATUS "Found wayland-client at ${WAYLAND_CLIENT_DIR}")
-+pkg_get_variable(WAYLAND_SCANNER_PKGDATA_DIR wayland-scanner pkgdatadir)
-+message(STATUS "Found wayland-scanner pkgdatadir at ${WAYLAND_SCANNER_PKGDATA_DIR}")
- 
- function(protocolNew protoPath protoName external)
-   if(external)
-@@ -94,7 +94,7 @@ function(protocolWayland)
-     OUTPUT ${CMAKE_SOURCE_DIR}/protocols/wayland.cpp
-            ${CMAKE_SOURCE_DIR}/protocols/wayland.hpp
-     COMMAND hyprwayland-scanner --wayland-enums --client
--            ${WAYLAND_CLIENT_DIR}/wayland.xml ${CMAKE_SOURCE_DIR}/protocols/
-+            ${WAYLAND_SCANNER_PKGDATA_DIR}/wayland.xml ${CMAKE_SOURCE_DIR}/protocols/
-     WORKING_DIRECTORY ${CMAKE_SOURCE_DIR})
-   target_sources(aquamarine PRIVATE protocols/wayland.cpp protocols/wayland.hpp)
- endfunction()
--- 
-2.45.2
-
diff --git a/pkgs/by-name/aq/aquamarine/package.nix b/pkgs/by-name/aq/aquamarine/package.nix
index 6c8290f4d721..0bc91bde511b 100644
--- a/pkgs/by-name/aq/aquamarine/package.nix
+++ b/pkgs/by-name/aq/aquamarine/package.nix
@@ -23,18 +23,15 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "aquamarine";
-  version = "0.3.1";
+  version = "0.3.3";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "aquamarine";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-1RYuBS/CQhtyIeXrLDvGWJhuVG1kiQMG+aYaBkoGnEU=";
+    hash = "sha256-zushuLkBblDZGVo2qbiMTJ51LSkqYJpje/R2dvfec1U=";
   };
 
-  # https://github.com/hyprwm/aquamarine/pull/55
-  patches = [ ./CMakeLists-wayland.xml-is-in-wayland-scanner-pkgdata.patch ];
-
   nativeBuildInputs = [
     cmake
     hyprwayland-scanner
@@ -70,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/hyprwm/aquamarine/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/hyprwm/aquamarine/releases/tag/v${finalAttrs.version}";
     description = "A very light linux rendering backend library";
     homepage = "https://github.com/hyprwm/aquamarine";
     license = lib.licenses.bsd3;
