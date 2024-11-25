From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bambu-studio: don't link osmesa
Date: Mon, 25 Nov 2024 21:23:26 +0000
Message-ID: <359120.patch.4a596a3c6e74@nixpkgs.nixlore.dev>
In-Reply-To: <359120@nixpkgs.nixlore.dev>
References: <359120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359120/commits/4a596a3c6e7427ec2e9f1285c5cca5fcc8f675c8
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not actually used by anything.
---
 pkgs/by-name/ba/bambu-studio/package.nix            |  4 ++--
 .../by-name/ba/bambu-studio/patches/no-osmesa.patch | 13 +++++++++++++
 2 files changed, 15 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ba/bambu-studio/patches/no-osmesa.patch

diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
index a7d9933b3215..53cfee7062ef 100644
--- a/pkgs/by-name/ba/bambu-studio/package.nix
+++ b/pkgs/by-name/ba/bambu-studio/package.nix
@@ -27,7 +27,6 @@
   hicolor-icon-theme,
   ilmbase,
   libpng,
-  mesa,
   mpfr,
   nlopt,
   opencascade-occt_7_6,
@@ -97,7 +96,6 @@ stdenv.mkDerivation rec {
     hicolor-icon-theme
     ilmbase
     libpng
-    mesa.osmesa
     mpfr
     nlopt
     opencascade-occt_7_6
@@ -115,6 +113,8 @@ stdenv.mkDerivation rec {
     ./patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
     # Fix an issue with
     ./patches/dont-link-opencv-world-bambu.patch
+    # Don't link osmesa
+    ./patches/no-osmesa.patch
     # Fix the build with newer Boost versions. All but one commit is
     # from <https://github.com/bambulab/BambuStudio/pull/3968>.
     ./0001-Replace-deprecated-boost-filesystem-string_file.hpp-.patch
diff --git a/pkgs/by-name/ba/bambu-studio/patches/no-osmesa.patch b/pkgs/by-name/ba/bambu-studio/patches/no-osmesa.patch
new file mode 100644
index 000000000000..09298b3e55b6
--- /dev/null
+++ b/pkgs/by-name/ba/bambu-studio/patches/no-osmesa.patch
@@ -0,0 +1,13 @@
+diff --git a/src/slic3r/CMakeLists.txt b/src/slic3r/CMakeLists.txt
+index e695acd48..174e233e6 100644
+--- a/src/slic3r/CMakeLists.txt
++++ b/src/slic3r/CMakeLists.txt
+@@ -587,7 +587,7 @@ elseif (CMAKE_SYSTEM_NAME STREQUAL "Linux")
+     FIND_LIBRARY(WAYLAND_EGL_LIBRARIES    NAMES wayland-egl)
+     FIND_LIBRARY(WAYLAND_CLIENT_LIBRARIES NAMES wayland-client)
+     find_package(CURL REQUIRED)
+-    target_link_libraries(libslic3r_gui ${DBUS_LIBRARIES} OSMesa)
++    target_link_libraries(libslic3r_gui ${DBUS_LIBRARIES})
+     target_link_libraries(libslic3r_gui
+         OpenGL::EGL
+         ${WAYLAND_SERVER_LIBRARIES}
