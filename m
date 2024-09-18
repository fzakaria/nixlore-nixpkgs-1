From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mesa: 24.2.8 -> 24.3.1
Date: Wed, 18 Sep 2024 13:15:59 +0000
Message-ID: <342794.patch.09cbcd64756d@nixpkgs.nixlore.dev>
In-Reply-To: <342794@nixpkgs.nixlore.dev>
References: <342794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342794/commits/09cbcd64756d25b37b31a752ded344ad63db8e8b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/common.nix    |  4 +--
 .../libraries/mesa/darwin-build-fix.patch     | 14 ++++----
 pkgs/development/libraries/mesa/darwin.nix    |  1 +
 pkgs/development/libraries/mesa/default.nix   | 16 ++++-----
 pkgs/development/libraries/mesa/opencl.patch  | 36 +++++++------------
 5 files changed, 29 insertions(+), 42 deletions(-)

diff --git a/pkgs/development/libraries/mesa/common.nix b/pkgs/development/libraries/mesa/common.nix
index 80f9c133a63d..94aee5e1593c 100644
--- a/pkgs/development/libraries/mesa/common.nix
+++ b/pkgs/development/libraries/mesa/common.nix
@@ -5,14 +5,14 @@
 # nix build .#legacyPackages.x86_64-darwin.mesa .#legacyPackages.aarch64-darwin.mesa
 rec {
   pname = "mesa";
-  version = "24.2.8";
+  version = "24.3.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mesa";
     repo = "mesa";
     rev = "mesa-${version}";
-    hash = "sha256-70X0Ba7t8l9Vs/w/3dd4UpTR7woIvd7NRwO/ph2rKu8=";
+    hash = "sha256-+UyeS2KkVexYdHj9WW8qVE8GLXyQn8G3ZW/Htog/m3I=";
   };
 
   meta = {
diff --git a/pkgs/development/libraries/mesa/darwin-build-fix.patch b/pkgs/development/libraries/mesa/darwin-build-fix.patch
index f253169b1594..ed4c5afa0adc 100644
--- a/pkgs/development/libraries/mesa/darwin-build-fix.patch
+++ b/pkgs/development/libraries/mesa/darwin-build-fix.patch
@@ -1,13 +1,13 @@
 diff --git a/src/glx/glxext.c b/src/glx/glxext.c
-index eee9f040151..289691db26b 100644
+index b03554487c3..9738dbdcaf2 100644
 --- a/src/glx/glxext.c
 +++ b/src/glx/glxext.c
-@@ -800,7 +800,7 @@ AllocAndFetchScreenConfigs(Display * dpy, struct glx_display * priv, Bool zink,
+@@ -28,7 +28,7 @@
+ #include "glxextensions.h"
  
- #if defined(GLX_USE_APPLE)
-       if (psc == NULL && priv->driswDisplay) {
--         psc = priv->driswDisplay->createScreen(i, priv);
-+         psc = priv->driswDisplay->createScreen(i, priv, driver_name_is_inferred);
-       }
+ #include "util/u_debug.h"
+-#ifndef GLX_USE_APPLEGL
++#if !defined(GLX_USE_APPLEGL) || defined(GLX_USE_APPLE)
+ #include "dri_common.h"
  #endif
  
diff --git a/pkgs/development/libraries/mesa/darwin.nix b/pkgs/development/libraries/mesa/darwin.nix
index 5be2a27f74e9..cc3c6d0423e7 100644
--- a/pkgs/development/libraries/mesa/darwin.nix
+++ b/pkgs/development/libraries/mesa/darwin.nix
@@ -21,6 +21,7 @@ in stdenv.mkDerivation {
   inherit (common) pname version src meta;
 
   patches = [
+    # Submitted upstream: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/32497
     ./darwin-build-fix.patch
   ];
 
diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index c3e5f1392757..5e2651b764b3 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -6,7 +6,6 @@
 , expat
 , fetchCrate
 , fetchFromGitLab
-, fetchpatch
 , file
 , flex
 , glslang
@@ -15,7 +14,6 @@
 , jdupes
 , libdrm
 , libglvnd
-, libomxil-bellagio
 , libunwind
 , libva-minimal
 , libvdpau
@@ -181,17 +179,15 @@ in stdenv.mkDerivation {
     (lib.mesonOption "platforms" (lib.concatStringsSep "," eglPlatforms))
     (lib.mesonOption "gallium-drivers" (lib.concatStringsSep "," galliumDrivers))
     (lib.mesonOption "vulkan-drivers" (lib.concatStringsSep "," vulkanDrivers))
-    (lib.mesonOption "vulkan-layers" (builtins.concatStringsSep "," vulkanLayers))
+    (lib.mesonOption "vulkan-layers" (lib.concatStringsSep "," vulkanLayers))
 
-    # Make sure we know where to find all the drivers
+    # Make sure we know where to put all the drivers
     (lib.mesonOption "dri-drivers-path" "${placeholder "drivers"}/lib/dri")
     (lib.mesonOption "vdpau-libs-path" "${placeholder "drivers"}/lib/vdpau")
-    (lib.mesonOption "omx-libs-path" "${placeholder "drivers"}/lib/bellagio")
     (lib.mesonOption "va-libs-path" "${placeholder "drivers"}/lib/dri")
     (lib.mesonOption "d3d-drivers-path" "${placeholder "drivers"}/lib/d3d")
 
     # Set search paths for non-Mesa drivers (e.g. Nvidia)
-    (lib.mesonOption "dri-search-path" "${libglvnd.driverLink}/lib/dri")
     (lib.mesonOption "gbm-backends-path" "${libglvnd.driverLink}/lib/gbm:${placeholder "out"}/lib/gbm")
 
     # Enable glvnd for dynamic libGL dispatch
@@ -236,7 +232,6 @@ in stdenv.mkDerivation {
     expat
     spirv-tools
     libglvnd
-    libomxil-bellagio
     libunwind
     libva-minimal
     libvdpau
@@ -308,10 +303,13 @@ in stdenv.mkDerivation {
 
   postInstall = ''
     # Move driver-related bits to $drivers
+    moveToOutput "lib/gbm" $drivers
     moveToOutput "lib/lib*_mesa*" $drivers
+    moveToOutput "lib/libgallium*" $drivers
+    moveToOutput "lib/libglapi*" $drivers
     moveToOutput "lib/libpowervr_rogue*" $drivers
-    moveToOutput "lib/libxatracker*" $drivers
     moveToOutput "lib/libvulkan_*" $drivers
+    moveToOutput "lib/libxatracker*" $drivers
 
     # Update search path used by glvnd (it's pointing to $out but drivers are in $drivers)
     for js in $drivers/share/glvnd/egl_vendor.d/*.json; do
@@ -378,7 +376,7 @@ in stdenv.mkDerivation {
     done
 
     # add RPATH here so Zink can find libvulkan.so
-    patchelf --add-rpath ${vulkan-loader}/lib $out/lib/libgallium*.so
+    patchelf --add-rpath ${vulkan-loader}/lib $drivers/lib/libgallium*.so
   '';
 
   env.NIX_CFLAGS_COMPILE = toString ([
diff --git a/pkgs/development/libraries/mesa/opencl.patch b/pkgs/development/libraries/mesa/opencl.patch
index cd27f0a2e86f..8444237d3d54 100644
--- a/pkgs/development/libraries/mesa/opencl.patch
+++ b/pkgs/development/libraries/mesa/opencl.patch
@@ -1,48 +1,36 @@
 diff --git a/meson.build b/meson.build
-index fbb0b29322d..b4825056449 100644
+index c150bff74ff..37fa7f0531b 100644
 --- a/meson.build
 +++ b/meson.build
-@@ -1805,7 +1805,7 @@ endif
+@@ -1850,7 +1850,7 @@ endif
  
  dep_clang = null_dep
- if with_clc
+ if with_clc or with_gallium_clover
 -  llvm_libdir = dep_llvm.get_variable(cmake : 'LLVM_LIBRARY_DIR', configtool: 'libdir')
 +  llvm_libdir = get_option('clang-libdir')
  
    dep_clang = cpp.find_library('clang-cpp', dirs : llvm_libdir, required : false)
  
 diff --git a/meson_options.txt b/meson_options.txt
-index e885ba61a8a..591ed957c85 100644
+index 82324617884..4bde97a8568 100644
 --- a/meson_options.txt
 +++ b/meson_options.txt
-@@ -23,6 +23,12 @@ option(
-   description : 'the window system EGL assumes for EGL_DEFAULT_DISPLAY',
+@@ -738,3 +738,10 @@ option(
+     'none', 'dri2'
+   ],
  )
- 
++
 +option(
 +  'clang-libdir',
 +  type : 'string',
 +  value : '',
 +  description : 'Locations to search for clang libraries.'
 +)
- option(
-   'android-stub',
-   type : 'boolean',
 diff --git a/src/gallium/targets/opencl/meson.build b/src/gallium/targets/opencl/meson.build
-index 7c14135898e..74dc6850603 100644
+index ab2c83556a8..a59e88e122f 100644
 --- a/src/gallium/targets/opencl/meson.build
 +++ b/src/gallium/targets/opencl/meson.build
-@@ -39,7 +39,8 @@ if dep_llvm.version().version_compare('>=10.0.0')
-   polly_isl_dep = cpp.find_library('PollyISL', dirs : llvm_libdir, required : false)
- endif
- 
--dep_clang = cpp.find_library('clang-cpp', dirs : llvm_libdir, required : false)
-+clang_libdir = get_option('clang-libdir')
-+dep_clang = cpp.find_library('clang-cpp', dirs : clang_libdir, required : false)
- 
- # meson will return clang-cpp from system dirs if it's not found in llvm_libdir
- linker_rpath_arg = '-Wl,--rpath=@0@'.format(llvm_libdir)
-@@ -123,7 +124,7 @@ if with_opencl_icd
+@@ -56,7 +56,7 @@ if with_opencl_icd
      configuration : _config,
      input : 'mesa.icd.in',
      output : 'mesa.icd',
@@ -52,10 +40,10 @@ index 7c14135898e..74dc6850603 100644
      install_dir : join_paths(get_option('sysconfdir'), 'OpenCL', 'vendors'),
    )
 diff --git a/src/gallium/targets/rusticl/meson.build b/src/gallium/targets/rusticl/meson.build
-index b2963fe6dfa..99d6d801b94 100644
+index 35833dc7423..41a95927cab 100644
 --- a/src/gallium/targets/rusticl/meson.build
 +++ b/src/gallium/targets/rusticl/meson.build
-@@ -76,7 +76,7 @@ configure_file(
+@@ -63,7 +63,7 @@ configure_file(
    configuration : _config,
    input : 'rusticl.icd.in',
    output : 'rusticl.icd',
