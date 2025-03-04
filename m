From: "Corbin Wunderlich" <corbin.wunderlich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Delete virtualglLib
Date: Tue, 04 Mar 2025 16:08:44 +0000
Message-ID: <387038.patch.53580579e20a@nixpkgs.nixlore.dev>
In-Reply-To: <387038@nixpkgs.nixlore.dev>
References: <387038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387038/commits/53580579e20a3ac8ecb4d1f5ead67eb3ddc228b5
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The virtualglLib package was the actual VirtualGL package, as the actual
virtualgl package literally... copied the files from the lib. Just
having the lib renamed to virtualgl, will do.
---
 pkgs/tools/X11/virtualgl/default.nix | 110 +++++++++++++++++++--------
 pkgs/tools/X11/virtualgl/lib.nix     |  72 ------------------
 pkgs/top-level/aliases.nix           |   1 +
 pkgs/top-level/all-packages.nix      |   8 +-
 4 files changed, 81 insertions(+), 110 deletions(-)
 delete mode 100644 pkgs/tools/X11/virtualgl/lib.nix

diff --git a/pkgs/tools/X11/virtualgl/default.nix b/pkgs/tools/X11/virtualgl/default.nix
index de7f6d21fbf7..8bba4afa1fe6 100644
--- a/pkgs/tools/X11/virtualgl/default.nix
+++ b/pkgs/tools/X11/virtualgl/default.nix
@@ -1,46 +1,94 @@
 {
-  stdenv,
   lib,
-  virtualglLib,
-  virtualglLib_i686 ? null,
-  makeWrapper,
-  vulkan-loader,
+  stdenv,
+  fetchurl,
+  cmake,
+  libGL,
+  libGLU,
+  libXv,
+  libXtst,
+  libXi,
+  libjpeg_turbo,
+  fltk,
+  xorg,
+  opencl-headers,
+  opencl-clhpp,
+  ocl-icd,
   addDriverRunpath,
+  vulkan-loader,
+  makeWrapper,
+  customLibraries ? [ ], # If a program complains about missing graphics libraries, like vulkan-loader, override the package and add it to this list
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "virtualgl";
-  version = lib.getVersion virtualglLib;
+  version = "3.0.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/virtualgl/VirtualGL-${version}.tar.gz";
+    sha256 = "sha256-OIEbwAQ71yOuHIzM+iaK7QkUJrKg6sXpGuFQOUPjM2w=";
+  };
+
+  postPatch = ''
+    # the unit tests take significant hacks to build and can't run anyway due to the lack
+    # of a 3D X server in the build sandbox. so we just chop out their build instructions.
+    head -n $(grep -n 'UNIT TESTS' server/CMakeLists.txt | cut -d : -f 1) server/CMakeLists.txt > server/CMakeLists2.txt
+    mv server/CMakeLists2.txt server/CMakeLists.txt
+  '';
+
+  cmakeFlags = [
+    "-DVGL_SYSTEMFLTK=1"
+    "-DTJPEG_LIBRARY=${libjpeg_turbo.out}/lib/libturbojpeg.so"
+  ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
 
-  paths = [ virtualglLib ];
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+  ];
 
-  buildCommand =
-    ''
-      mkdir -p $out/bin
-      for i in ${virtualglLib}/bin/* ${virtualglLib}/bin/.vglrun*; do
-        ln -s "$i" $out/bin
-      done
+  buildInputs = [
+    libjpeg_turbo
+    libGL
+    libGLU
+    fltk
+    libXv
+    libXtst
+    libXi
+    xorg.xcbutilkeysyms
+    opencl-headers
+    opencl-clhpp
+    ocl-icd
+  ];
+
+  fixupPhase = ''
+    substituteInPlace $out/bin/vglrun \
+      --replace "LD_PRELOAD=libvglfaker" "LD_PRELOAD=$out/lib/libvglfaker" \
+      --replace "LD_PRELOAD=libdlfaker" "LD_PRELOAD=$out/lib/libdlfaker" \
+      --replace "LD_PRELOAD=libgefaker" "LD_PRELOAD=$out/lib/libgefaker"
 
       wrapProgram $out/bin/vglrun \
         --prefix LD_LIBRARY_PATH : "${
-          lib.makeLibraryPath [
-            virtualglLib
-            virtualglLib_i686
-
-            addDriverRunpath.driverLink
+          lib.makeLibraryPath (
+            [
+              addDriverRunpath.driverLink
 
-            # Needed for vulkaninfo to work
-            vulkan-loader
-          ]
+              #Needed for vulkaninfo to work
+              vulkan-loader
+            ]
+            ++ customLibraries
+          )
         }"
-    ''
-    + lib.optionalString (virtualglLib_i686 != null) ''
-      ln -sf ${virtualglLib_i686}/bin/.vglrun.vars32 $out/bin
-    '';
-
-  meta = {
-    platforms = lib.platforms.linux;
-    inherit (virtualglLib.meta) license;
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.virtualgl.org/";
+    description = "X11 GL rendering in a remote computer with full 3D hw acceleration";
+    license = licenses.wxWindows;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      abbradar
+    ];
   };
 }
diff --git a/pkgs/tools/X11/virtualgl/lib.nix b/pkgs/tools/X11/virtualgl/lib.nix
deleted file mode 100644
index 744fbfc50a81..000000000000
--- a/pkgs/tools/X11/virtualgl/lib.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  libGL,
-  libGLU,
-  libXv,
-  libXtst,
-  libXi,
-  libjpeg_turbo,
-  fltk,
-  xorg,
-  opencl-headers,
-  opencl-clhpp,
-  ocl-icd,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "virtualgl-lib";
-  version = "3.0.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/virtualgl/VirtualGL-${version}.tar.gz";
-    sha256 = "sha256-OIEbwAQ71yOuHIzM+iaK7QkUJrKg6sXpGuFQOUPjM2w=";
-  };
-
-  postPatch = ''
-    # the unit tests take significant hacks to build and can't run anyway due to the lack
-    # of a 3D X server in the build sandbox. so we just chop out their build instructions.
-    head -n $(grep -n 'UNIT TESTS' server/CMakeLists.txt | cut -d : -f 1) server/CMakeLists.txt > server/CMakeLists2.txt
-    mv server/CMakeLists2.txt server/CMakeLists.txt
-  '';
-
-  cmakeFlags = [
-    "-DVGL_SYSTEMFLTK=1"
-    "-DTJPEG_LIBRARY=${libjpeg_turbo.out}/lib/libturbojpeg.so"
-  ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [
-    libjpeg_turbo
-    libGL
-    libGLU
-    fltk
-    libXv
-    libXtst
-    libXi
-    xorg.xcbutilkeysyms
-    opencl-headers
-    opencl-clhpp
-    ocl-icd
-  ];
-
-  fixupPhase = ''
-    substituteInPlace $out/bin/vglrun \
-      --replace "LD_PRELOAD=libvglfaker" "LD_PRELOAD=$out/lib/libvglfaker" \
-      --replace "LD_PRELOAD=libdlfaker" "LD_PRELOAD=$out/lib/libdlfaker" \
-      --replace "LD_PRELOAD=libgefaker" "LD_PRELOAD=$out/lib/libgefaker"
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.virtualgl.org/";
-    description = "X11 GL rendering in a remote computer with full 3D hw acceleration";
-    license = licenses.wxWindows;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8ccf7791d8c6..c2871de2914e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1564,6 +1564,7 @@ mapAliases {
   viper4linux-gui = throw "'viper4linux-gui' was removed as it is broken and not maintained upstream"; # Added 2024-12-16
   viper4linux = throw "'viper4linux' was removed as it is broken and not maintained upstream"; # Added 2024-12-16
   virtscreen = throw "'virtscreen' has been removed, as it was broken and unmaintained"; # Added 2024-10-17
+  virtualglLib = throw "virtualglLib has been removed, as virtualgl has replaced it"; # Added 2025-03-03
   vistafonts = vista-fonts; # Added 2025-02-03
   vistafonts-chs = vista-fonts-chs; # Added 2025-02-03
   vistafonts-cht = vista-fonts-cht; # Added 2025-02-03
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f63a6ca93e41..303e56ed4f83 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15455,14 +15455,8 @@ with pkgs;
     extensionPack = virtualboxExtpack;
   });
 
-  virtualglLib = callPackage ../tools/X11/virtualgl/lib.nix {
-    fltk = fltk13;
-  };
-
   virtualgl = callPackage ../tools/X11/virtualgl {
-    virtualglLib_i686 = if stdenv.hostPlatform.system == "x86_64-linux"
-      then pkgsi686Linux.virtualglLib
-      else null;
+    fltk = fltk13;
   };
 
   primusLib = callPackage ../tools/X11/primus/lib.nix {
