From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maliit-framework: Fix QMake prf file, mkspecs location & missing dot executable
Date: Thu, 26 Jun 2025 10:39:28 +0000
Message-ID: <420192.patch.7b53fee9b8cf@nixpkgs.nixlore.dev>
In-Reply-To: <420192@nixpkgs.nixlore.dev>
References: <420192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420192/commits/7b53fee9b8cfa3ca911ddf85d21b6cc59879d2d9
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/maliit-framework/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/maliit-framework/default.nix b/pkgs/applications/misc/maliit-framework/default.nix
index 7480e3fd371d..0343f7e50ad3 100644
--- a/pkgs/applications/misc/maliit-framework/default.nix
+++ b/pkgs/applications/misc/maliit-framework/default.nix
@@ -21,6 +21,7 @@
 
   cmake,
   doxygen,
+  graphviz,
   pkg-config,
   wayland-protocols,
   wayland-scanner,
@@ -37,6 +38,13 @@ mkDerivation {
     hash = "sha256-iwWLnstQMG8F6uE5rKF6t2X43sXQuR/rIho2RN/D9jE=";
   };
 
+  postPatch = ''
+    # Fix doubled prefix
+    substituteInPlace src/maliit-plugins.prf.in \
+      --replace-fail '@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_LIBDIR@' '@CMAKE_INSTALL_FULL_LIBDIR@' \
+      --replace-fail '@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@' '@CMAKE_INSTALL_FULL_INCLUDEDIR@'
+  '';
+
   buildInputs = [
     at-spi2-atk
     at-spi2-core
@@ -56,13 +64,15 @@ mkDerivation {
   nativeBuildInputs = [
     cmake
     doxygen
+    graphviz
     pkg-config
     wayland-protocols
     wayland-scanner
   ];
 
   cmakeFlags = [
-    "-DQT5_PLUGINS_INSTALL_DIR=${placeholder "out"}/${qtbase.qtPluginPrefix}"
+    (lib.cmakeFeature "QT5_PLUGINS_INSTALL_DIR" "${placeholder "out"}/${qtbase.qtPluginPrefix}")
+    (lib.cmakeFeature "QT5_MKSPECS_INSTALL_DIR" "${placeholder "out"}/mkspecs")
   ];
 
   meta = with lib; {
