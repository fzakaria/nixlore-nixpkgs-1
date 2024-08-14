From: "Alexandru Scvortov" <code@scvalex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] labplot: use qt6 and kdePackages instead of qt6 and the kde5 stuff
Date: Wed, 14 Aug 2024 11:04:40 +0000
Message-ID: <334597.patch.81c37258301b@nixpkgs.nixlore.dev>
In-Reply-To: <334597@nixpkgs.nixlore.dev>
References: <334597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334597/commits/81c37258301be4539bbee44b1cb9461b7c00860d
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/labplot/default.nix          | 71 +++++++------------
 1 file changed, 27 insertions(+), 44 deletions(-)

diff --git a/pkgs/applications/science/math/labplot/default.nix b/pkgs/applications/science/math/labplot/default.nix
index 89b8ec8cf937..9cdfb13ba897 100644
--- a/pkgs/applications/science/math/labplot/default.nix
+++ b/pkgs/applications/science/math/labplot/default.nix
@@ -4,41 +4,21 @@
   fetchpatch,
   fetchurl,
   cmake,
-  extra-cmake-modules,
   shared-mime-info,
-  wrapQtAppsHook,
-
-  qtbase,
-
-  karchive,
-  kcompletion,
-  kconfig,
-  kcoreaddons,
-  kcrash,
-  kdoctools,
-  ki18n,
-  kiconthemes,
-  kio,
-  knewstuff,
-  kparts,
-  ktextwidgets,
-  kxmlgui,
-  syntax-highlighting,
-
+  qt6,
+  kdePackages,
   gsl,
-
-  poppler,
+  bison,
+  pkg-config,
   fftw,
   hdf5,
   netcdf,
   cfitsio,
   libcerf,
-  cantor,
   zlib,
   lz4,
   readstat,
   matio,
-  qtserialport,
   discount,
 }:
 
@@ -58,43 +38,46 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     shared-mime-info
-    wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    qtbase
+    qt6.qtbase
+    qt6.qtsvg
 
-    karchive
-    kcompletion
-    kconfig
-    kcoreaddons
-    kcrash
-    kdoctools
-    ki18n
-    kiconthemes
-    kio
-    knewstuff
-    kparts
-    ktextwidgets
-    kxmlgui
+    kdePackages.karchive
+    kdePackages.kcompletion
+    kdePackages.kconfig
+    kdePackages.kcoreaddons
+    kdePackages.kcrash
+    kdePackages.kdoctools
+    kdePackages.ki18n
+    kdePackages.kiconthemes
+    kdePackages.kio
+    kdePackages.knewstuff
+    kdePackages.kparts
+    kdePackages.ktextwidgets
+    kdePackages.kxmlgui
 
-    syntax-highlighting
+    kdePackages.syntax-highlighting
     gsl
 
-    poppler
+    kdePackages.poppler
+    bison
+    pkg-config
     fftw
     hdf5
     netcdf
     cfitsio
     libcerf
-    cantor
+    # kdePackages.cantor
     zlib
     lz4
     readstat
     matio
-    qtserialport
+    qt6.qtserialport
     discount
   ];
 
