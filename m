From: "Matt Melling" <mattmelling@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] js8call: upgrade from hamlib 3 to wsjtx hamlib 4 fork
Date: Mon, 06 Nov 2023 18:53:54 +0000
Message-ID: <265897.patch.404f9ea3ac2d@nixpkgs.nixlore.dev>
In-Reply-To: <265897@nixpkgs.nixlore.dev>
References: <265897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265897/commits/404f9ea3ac2d824c5cde780c6b6e6fe87c48b547
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/js8call/cmake.patch    |  6 ------
 pkgs/applications/radio/js8call/default.nix    |  9 ++++++---
 pkgs/applications/radio/js8call/qt-fixes.patch | 13 +++++++++++++
 3 files changed, 19 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/applications/radio/js8call/qt-fixes.patch

diff --git a/pkgs/applications/radio/js8call/cmake.patch b/pkgs/applications/radio/js8call/cmake.patch
index 04552eac40ec..40173a3473fd 100644
--- a/pkgs/applications/radio/js8call/cmake.patch
+++ b/pkgs/applications/radio/js8call/cmake.patch
@@ -48,12 +48,6 @@ index 75b80b3..7c04265 100644
  
  # if (UNIX)
  #   if (NOT WSJT_SKIP_MANPAGES)
-@@ -1292,3 +1292,5 @@ configure_file ("${PROJECT_SOURCE_DIR}/CMakeCPackOptions.cmake.in"
- set (CPACK_PROJECT_CONFIG_FILE "${PROJECT_BINARY_DIR}/CMakeCPackOptions.cmake")
- 
- include (CPack)
-+
-+add_definitions (-DJS8_USE_HAMLIB_THREE)
 diff --git a/Configuration.cpp b/Configuration.cpp
 index 8258f97..63a29bb 100644
 --- a/Configuration.cpp
diff --git a/pkgs/applications/radio/js8call/default.nix b/pkgs/applications/radio/js8call/default.nix
index e89d3445697f..a13617c66dd2 100644
--- a/pkgs/applications/radio/js8call/default.nix
+++ b/pkgs/applications/radio/js8call/default.nix
@@ -3,7 +3,7 @@
 , fetchFromBitbucket
 , wrapQtAppsHook
 , pkg-config
-, hamlib
+, hamlib_4-wsjtx
 , libusb1
 , cmake
 , gfortran
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    hamlib
+    hamlib_4-wsjtx
     libusb1
     fftw
     fftwFloat
@@ -49,7 +49,10 @@ stdenv.mkDerivation rec {
         --replace "/usr/bin/" "$out/bin"
   '';
 
-  patches = [ ./cmake.patch ];
+  patches = [
+    ./cmake.patch
+    ./qt-fixes.patch
+  ];
 
   meta = with lib; {
     description = "Weak-signal keyboard messaging for amateur radio";
diff --git a/pkgs/applications/radio/js8call/qt-fixes.patch b/pkgs/applications/radio/js8call/qt-fixes.patch
new file mode 100644
index 000000000000..bb8ba7776f09
--- /dev/null
+++ b/pkgs/applications/radio/js8call/qt-fixes.patch
@@ -0,0 +1,13 @@
+diff --git a/qt_helpers.hpp b/qt_helpers.hpp
+index bc3ce74..31927e4 100644
+--- a/qt_helpers.hpp
++++ b/qt_helpers.hpp
+@@ -99,7 +99,7 @@ public:
+ 
+   static QVariant asQVariant(T * ptr)
+   {
+-    return qVariantFromValue (reinterpret_cast<void *> (ptr));
++    return QVariant::fromValue (reinterpret_cast<void *> (ptr));
+   }
+ };
+ 
