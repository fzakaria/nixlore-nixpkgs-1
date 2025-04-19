From: "PassiveLemon" <lemonl3mn@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wivrn: 0.24 -> 0.24.1
Date: Sat, 19 Apr 2025 15:07:56 +0000
Message-ID: <400093.patch.abec03b63528@nixpkgs.nixlore.dev>
In-Reply-To: <400093@nixpkgs.nixlore.dev>
References: <400093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400093/commits/abec03b635287cfb8ab2b3f9ecfceaefb2b4132f
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wivrn/package.nix | 71 +++++--------------------------
 1 file changed, 10 insertions(+), 61 deletions(-)

diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index 4f3f71d4d3ea..178aed6fcbea 100644
--- a/pkgs/by-name/wi/wivrn/package.nix
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -1,5 +1,4 @@
 {
-  # Commented packages are not currently in nixpkgs. They don't appear to cause a problem when not present.
   config,
   lib,
   stdenv,
@@ -8,82 +7,57 @@
   applyPatches,
   autoAddDriverRunpath,
   avahi,
-  bluez,
   boost,
-  cjson,
   cli11,
   cmake,
   cudaPackages ? { },
   cudaSupport ? config.cudaSupport,
-  dbus,
-  # depthai
-  doxygen,
   eigen,
-  elfutils,
   ffmpeg,
   freetype,
   git,
   glib,
   glm,
   glslang,
-  gst_all_1,
   harfbuzz,
-  hidapi,
   kdePackages,
-  # leapsdk
-  # leapv2
-  libGL,
-  libX11,
-  libXrandr,
-  libbsd,
   libdrm,
-  libjpeg,
-  libmd,
+  libGL,
   libnotify,
   libpulseaudio,
-  librealsense,
   librsvg,
-  libsurvive,
-  libunwind,
-  libusb1,
-  libuvc,
   libva,
+  libX11,
+  libXrandr,
   makeDesktopItem,
   nix-update-script,
   nlohmann_json,
   onnxruntime,
   opencomposite,
-  opencv4,
-  openhmd,
-  openvr,
   openxr-loader,
-  orc,
-  # percetto
+  ovrCompatSearchPaths ? "${opencomposite}/lib/opencomposite:${xrizer}/lib/xrizer",
   pipewire,
   pkg-config,
   python3,
   qt6,
-  SDL2,
   shaderc,
   spdlog,
   systemd,
   udev,
   vulkan-headers,
   vulkan-loader,
-  wayland,
-  wayland-protocols,
-  wayland-scanner,
   x264,
+  xrizer,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "wivrn";
-  version = "0.24";
+  version = "0.24.1";
 
   src = fetchFromGitHub {
     owner = "wivrn";
     repo = "wivrn";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-0F+JHhVT/Axo+ycoh/qCL/jVncD+GrcuvYrxKE+UFGc=";
+    hash = "sha256-aWQcGIrBoDAO7XqWb3dQLBKg5RZYxC7JxwZ+OBSwmEs=";
   };
 
   monado = applyPatches {
@@ -106,8 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  # Let's make sure our monado source revision matches what is used by WiVRn upstream
   postUnpack = ''
-    # Let's make sure our monado source revision matches what is used by WiVRn upstream
     ourMonadoRev="${finalAttrs.monado.src.rev}"
     theirMonadoRev=$(sed -n '/FetchContent_Declare(monado/,/)/p' ${finalAttrs.src.name}/CMakeLists.txt | grep "GIT_TAG" | awk '{print $2}')
     if [ ! "$theirMonadoRev" == "$ourMonadoRev" ]; then
@@ -121,7 +95,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs =
     [
       cmake
-      doxygen
       git
       glib
       glslang
@@ -138,62 +111,38 @@ stdenv.mkDerivation (finalAttrs: {
     [
       avahi
       boost
-      bluez
-      cjson
       cli11
-      dbus
       eigen
-      elfutils
       ffmpeg
       freetype
-      glib
       glm
-      gst_all_1.gst-plugins-base
-      gst_all_1.gstreamer
       harfbuzz
-      hidapi
       kdePackages.kcoreaddons
       kdePackages.ki18n
       kdePackages.kiconthemes
       kdePackages.kirigami
       kdePackages.qcoro
       kdePackages.qqc2-desktop-style
-      libbsd
       libdrm
       libGL
-      libjpeg
-      libmd
       libnotify
-      librealsense
-      libsurvive
-      libunwind
-      libusb1
-      libuvc
+      libpulseaudio
       libva
       libX11
       libXrandr
-      libpulseaudio
       nlohmann_json
-      opencv4
-      openhmd
-      openvr
       openxr-loader
       onnxruntime
-      orc
       pipewire
       qt6.qtbase
       qt6.qtsvg
       qt6.qttools
-      SDL2
       shaderc
       spdlog
       systemd
       udev
       vulkan-headers
       vulkan-loader
-      wayland
-      wayland-protocols
-      wayland-scanner
       x264
     ]
     ++ lib.optionals cudaSupport [
@@ -214,7 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "WIVRN_CHECK_CAPSYSNICE" false)
       (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
       (lib.cmakeFeature "WIVRN_OPENXR_MANIFEST_TYPE" "absolute")
-      (lib.cmakeFeature "OPENCOMPOSITE_SEARCH_PATH" "${opencomposite}/lib/opencomposite")
+      (lib.cmakeFeature "OVR_COMPAT_SEARCH_PATH" ovrCompatSearchPaths)
       (lib.cmakeFeature "GIT_DESC" "v${finalAttrs.version}")
       (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MONADO" "${finalAttrs.monado}")
     ]
