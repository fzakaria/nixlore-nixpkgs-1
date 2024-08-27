From: "iivusly" <iivusly@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: add mac bin
Date: Tue, 27 Aug 2024 08:31:46 +0000
Message-ID: <337659.patch.5b2a682a730e@nixpkgs.nixlore.dev>
In-Reply-To: <337659@nixpkgs.nixlore.dev>
References: <337659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337659/commits/5b2a682a730e8a86604bb0b38de927f49c233cac
X-GitHub-Login: iivusly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/darwin.nix |  48 +++++
 .../applications/video/obs-studio/default.nix | 203 +----------------
 pkgs/applications/video/obs-studio/linux.nix  | 204 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 +-
 4 files changed, 263 insertions(+), 196 deletions(-)
 create mode 100644 pkgs/applications/video/obs-studio/darwin.nix
 create mode 100644 pkgs/applications/video/obs-studio/linux.nix

diff --git a/pkgs/applications/video/obs-studio/darwin.nix b/pkgs/applications/video/obs-studio/darwin.nix
new file mode 100644
index 000000000000..a1aa276954d5
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/darwin.nix
@@ -0,0 +1,48 @@
+{
+  stdenvNoCC,
+  lib,
+
+  fetchurl,
+  undmg,
+
+  pname,
+  version,
+  meta
+}:
+
+let
+  sources = {
+    "x86_64-darwin" = {
+      url = "https://github.com/obsproject/obs-studio/releases/download/${version}/OBS-Studio-${version}-macOS-Intel.dmg";
+      hash = "sha256-ZW57Br9gYOa+4QHnkXylBwFlb7b+l4i86zN28kWV6dM=";
+    };
+    "aarch64-darwin" = {
+      url = "https://github.com/obsproject/obs-studio/releases/download/${version}/OBS-Studio-${version}-macOS-Apple.dmg";
+      hash = "sha256-ZxT4/LyNwfa5KsHaWOLHVw3GX++4GdaFNjdXEZc74Ps=";
+    };
+  };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit pname version;
+
+  src = fetchurl (sources.${stdenvNoCC.system} or (throw "unsupported system ${stdenvNoCC.hostPlatform.system}"));
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r *.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  meta = meta // {
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ iivusly ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 204f0e1311fa..5dbc86b4b655 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -1,198 +1,16 @@
-{ config
-, uthash
-, lib
-, stdenv
-, nv-codec-headers-12
-, fetchFromGitHub
-, fetchpatch
-, addDriverRunpath
-, cmake
-, fdk_aac
-, ffmpeg
-, jansson
-, libjack2
-, libxkbcommon
-, libpthreadstubs
-, libXdmcp
-, qtbase
-, qtsvg
-, speex
-, libv4l
-, x264
-, curl
-, wayland
-, xorg
-, pkg-config
-, libvlc
-, libGL
-, mbedtls
-, wrapGAppsHook3
-, scriptingSupport ? true
-, luajit
-, swig4
-, python3
-, alsaSupport ? stdenv.isLinux
-, alsa-lib
-, pulseaudioSupport ? config.pulseaudio or stdenv.isLinux
-, libpulseaudio
-, libcef
-, pciutils
-, pipewireSupport ? stdenv.isLinux
-, withFdk ? true
-, pipewire
-, libdrm
-, librist
-, libva
-, srt
-, qtwayland
-, wrapQtAppsHook
-, nlohmann_json
-, websocketpp
-, asio
-, decklinkSupport ? false
-, blackmagic-desktop-video
-, libdatachannel
-, libvpl
-, qrcodegencpp
-, nix-update-script
+{
+  stdenvNoCC,
+  lib,
+  callPackage,
+  qt6Packages,
+  ffmpeg-full,
 }:
 
 let
-  inherit (lib) optional optionals;
-in
 
-stdenv.mkDerivation (finalAttrs: {
   pname = "obs-studio";
   version = "30.2.3";
 
-  src = fetchFromGitHub {
-    owner = "obsproject";
-    repo = "obs-studio";
-    rev = finalAttrs.version;
-    hash = "sha256-4bAzW62xX9apKOAJyn3iys1bFdHj4re2reMZtlGsn5s=";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    # Lets obs-browser build against CEF 90.1.0+
-    ./Enable-file-access-and-universal-access-for-file-URL.patch
-    ./fix-nix-plugin-path.patch
-
-    # Fix libobs.pc for plugins on non-x86 systems
-    (fetchpatch {
-      name = "fix-arm64-cmake.patch";
-      url = "https://git.alpinelinux.org/aports/plain/community/obs-studio/broken-config.patch?id=a92887564dcc65e07b6be8a6224fda730259ae2b";
-      hash = "sha256-yRSw4VWDwMwysDB3Hw/tsmTjEQUhipvrVRQcZkbtuoI=";
-      includes = [ "*/CompilerConfig.cmake" ];
-    })
-  ];
-
-  nativeBuildInputs = [
-    addDriverRunpath
-    cmake
-    pkg-config
-    wrapGAppsHook3
-    wrapQtAppsHook
-  ]
-  ++ optional scriptingSupport swig4;
-
-  buildInputs = [
-    curl
-    ffmpeg
-    jansson
-    libcef
-    libjack2
-    libv4l
-    libxkbcommon
-    libpthreadstubs
-    libXdmcp
-    qtbase
-    qtsvg
-    speex
-    wayland
-    x264
-    libvlc
-    mbedtls
-    pciutils
-    librist
-    libva
-    srt
-    qtwayland
-    nlohmann_json
-    websocketpp
-    asio
-    libdatachannel
-    libvpl
-    qrcodegencpp
-    uthash
-    nv-codec-headers-12
-  ]
-  ++ optionals scriptingSupport [ luajit python3 ]
-  ++ optional alsaSupport alsa-lib
-  ++ optional pulseaudioSupport libpulseaudio
-  ++ optionals pipewireSupport [ pipewire libdrm ]
-  ++ optional withFdk fdk_aac;
-
-  # Copied from the obs-linuxbrowser
-  postUnpack = ''
-    mkdir -p cef/Release cef/Resources cef/libcef_dll_wrapper/
-    for i in ${libcef}/share/cef/*; do
-      ln -s $i cef/Release/
-      ln -s $i cef/Resources/
-    done
-    ln -s ${libcef}/lib/libcef.so cef/Release/
-    ln -s ${libcef}/lib/libcef_dll_wrapper.a cef/libcef_dll_wrapper/
-    ln -s ${libcef}/include cef/
-  '';
-
-  cmakeFlags = [
-    "-DOBS_VERSION_OVERRIDE=${finalAttrs.version}"
-    "-Wno-dev" # kill dev warnings that are useless for packaging
-    # Add support for browser source
-    "-DBUILD_BROWSER=ON"
-    "-DCEF_ROOT_DIR=../../cef"
-    "-DENABLE_JACK=ON"
-    (lib.cmakeBool "ENABLE_QSV11" stdenv.hostPlatform.isx86_64)
-    (lib.cmakeBool "ENABLE_LIBFDK" withFdk)
-    (lib.cmakeBool "ENABLE_ALSA" alsaSupport)
-    (lib.cmakeBool "ENABLE_PULSEAUDIO" pulseaudioSupport)
-    (lib.cmakeBool "ENABLE_PIPEWIRE" pipewireSupport)
-    (lib.cmakeBool "ENABLE_AJA" false) # TODO: fix linking against libajantv2
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=sign-compare" # https://github.com/obsproject/obs-studio/issues/10200
-  ];
-
-  dontWrapGApps = true;
-  preFixup = let
-    wrapperLibraries = [
-      xorg.libX11
-      libvlc
-      libGL
-    ] ++ optionals decklinkSupport [
-      blackmagic-desktop-video
-    ];
-  in ''
-    # Remove libcef before patchelf, otherwise it will fail
-    rm $out/lib/obs-plugins/libcef.so
-
-    qtWrapperArgs+=(
-      --prefix LD_LIBRARY_PATH : "$out/lib:${lib.makeLibraryPath wrapperLibraries}"
-      ''${gappsWrapperArgs[@]}
-    )
-  '';
-
-  postFixup = lib.optionalString stdenv.isLinux ''
-    addDriverRunpath $out/lib/lib*.so
-    addDriverRunpath $out/lib/obs-plugins/*.so
-
-    # Link libcef again after patchelfing other libs
-    ln -s ${libcef}/lib/* $out/lib/obs-plugins/
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
   meta = with lib; {
     description = "Free and open source software for video recording and live streaming";
     longDescription = ''
@@ -201,9 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
       video content, efficiently
     '';
     homepage = "https://obsproject.com";
-    maintainers = with maintainers; [ eclairevoyant jb55 materus fpletz ];
-    license = with licenses; [ gpl2Plus ] ++ optional withFdk fraunhofer-fdk;
-    platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" ];
-    mainProgram = "obs";
+    platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" ] ++ platforms.darwin;
   };
-})
+in if stdenvNoCC.isDarwin
+then callPackage ./darwin.nix { inherit pname version meta; }
+else qt6Packages.callPackage ./linux.nix { inherit pname version meta; ffmpeg = ffmpeg-full; }
diff --git a/pkgs/applications/video/obs-studio/linux.nix b/pkgs/applications/video/obs-studio/linux.nix
new file mode 100644
index 000000000000..3a82f0d17849
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/linux.nix
@@ -0,0 +1,204 @@
+{ config
+, uthash
+, lib
+, stdenv
+, nv-codec-headers-12
+, fetchFromGitHub
+, fetchpatch
+, addDriverRunpath
+, cmake
+, fdk_aac
+, ffmpeg
+, jansson
+, libjack2
+, libxkbcommon
+, libpthreadstubs
+, libXdmcp
+, qtbase
+, qtsvg
+, speex
+, libv4l
+, x264
+, curl
+, wayland
+, xorg
+, pkg-config
+, libvlc
+, libGL
+, mbedtls
+, wrapGAppsHook3
+, scriptingSupport ? true
+, luajit
+, swig4
+, python3
+, alsaSupport ? stdenv.isLinux
+, alsa-lib
+, pulseaudioSupport ? config.pulseaudio or stdenv.isLinux
+, libpulseaudio
+, libcef
+, pciutils
+, pipewireSupport ? stdenv.isLinux
+, withFdk ? true
+, pipewire
+, libdrm
+, librist
+, libva
+, srt
+, qtwayland
+, wrapQtAppsHook
+, nlohmann_json
+, websocketpp
+, asio
+, decklinkSupport ? false
+, blackmagic-desktop-video
+, libdatachannel
+, libvpl
+, qrcodegencpp
+, nix-update-script
+
+, pname
+, version
+, meta
+}:
+
+let
+  inherit (lib) optional optionals;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "obsproject";
+    repo = "obs-studio";
+    rev = finalAttrs.version;
+    hash = "sha256-4bAzW62xX9apKOAJyn3iys1bFdHj4re2reMZtlGsn5s=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    # Lets obs-browser build against CEF 90.1.0+
+    ./Enable-file-access-and-universal-access-for-file-URL.patch
+    ./fix-nix-plugin-path.patch
+
+    # Fix libobs.pc for plugins on non-x86 systems
+    (fetchpatch {
+      name = "fix-arm64-cmake.patch";
+      url = "https://git.alpinelinux.org/aports/plain/community/obs-studio/broken-config.patch?id=a92887564dcc65e07b6be8a6224fda730259ae2b";
+      hash = "sha256-yRSw4VWDwMwysDB3Hw/tsmTjEQUhipvrVRQcZkbtuoI=";
+      includes = [ "*/CompilerConfig.cmake" ];
+    })
+  ];
+
+  nativeBuildInputs = [
+    addDriverRunpath
+    cmake
+    pkg-config
+    wrapGAppsHook3
+    wrapQtAppsHook
+  ]
+  ++ optional scriptingSupport swig4;
+
+  buildInputs = [
+    curl
+    ffmpeg
+    jansson
+    libcef
+    libjack2
+    libv4l
+    libxkbcommon
+    libpthreadstubs
+    libXdmcp
+    qtbase
+    qtsvg
+    speex
+    wayland
+    x264
+    libvlc
+    mbedtls
+    pciutils
+    librist
+    libva
+    srt
+    qtwayland
+    nlohmann_json
+    websocketpp
+    asio
+    libdatachannel
+    libvpl
+    qrcodegencpp
+    uthash
+    nv-codec-headers-12
+  ]
+  ++ optionals scriptingSupport [ luajit python3 ]
+  ++ optional alsaSupport alsa-lib
+  ++ optional pulseaudioSupport libpulseaudio
+  ++ optionals pipewireSupport [ pipewire libdrm ]
+  ++ optional withFdk fdk_aac;
+
+  # Copied from the obs-linuxbrowser
+  postUnpack = ''
+    mkdir -p cef/Release cef/Resources cef/libcef_dll_wrapper/
+    for i in ${libcef}/share/cef/*; do
+      ln -s $i cef/Release/
+      ln -s $i cef/Resources/
+    done
+    ln -s ${libcef}/lib/libcef.so cef/Release/
+    ln -s ${libcef}/lib/libcef_dll_wrapper.a cef/libcef_dll_wrapper/
+    ln -s ${libcef}/include cef/
+  '';
+
+  cmakeFlags = [
+    "-DOBS_VERSION_OVERRIDE=${finalAttrs.version}"
+    "-Wno-dev" # kill dev warnings that are useless for packaging
+    # Add support for browser source
+    "-DBUILD_BROWSER=ON"
+    "-DCEF_ROOT_DIR=../../cef"
+    "-DENABLE_JACK=ON"
+    (lib.cmakeBool "ENABLE_QSV11" stdenv.hostPlatform.isx86_64)
+    (lib.cmakeBool "ENABLE_LIBFDK" withFdk)
+    (lib.cmakeBool "ENABLE_ALSA" alsaSupport)
+    (lib.cmakeBool "ENABLE_PULSEAUDIO" pulseaudioSupport)
+    (lib.cmakeBool "ENABLE_PIPEWIRE" pipewireSupport)
+    (lib.cmakeBool "ENABLE_AJA" false) # TODO: fix linking against libajantv2
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=sign-compare" # https://github.com/obsproject/obs-studio/issues/10200
+  ];
+
+  dontWrapGApps = true;
+  preFixup = let
+    wrapperLibraries = [
+      xorg.libX11
+      libvlc
+      libGL
+    ] ++ optionals decklinkSupport [
+      blackmagic-desktop-video
+    ];
+  in ''
+    # Remove libcef before patchelf, otherwise it will fail
+    rm $out/lib/obs-plugins/libcef.so
+
+    qtWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : "$out/lib:${lib.makeLibraryPath wrapperLibraries}"
+      ''${gappsWrapperArgs[@]}
+    )
+  '';
+
+  postFixup = lib.optionalString stdenv.isLinux ''
+    addDriverRunpath $out/lib/lib*.so
+    addDriverRunpath $out/lib/obs-plugins/*.so
+
+    # Link libcef again after patchelfing other libs
+    ln -s ${libcef}/lib/* $out/lib/obs-plugins/
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = meta // {
+    license = with lib.licenses; [ gpl2Plus ] ++ optional withFdk fraunhofer-fdk;
+    maintainers = with lib.maintainers; [ eclairevoyant jb55 materus fpletz ];
+    mainProgram = "obs";
+  };
+ })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3455cf20d6e8..726fdc914010 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32444,9 +32444,7 @@ with pkgs;
 
   obs-cli = callPackage ../applications/misc/obs-cli { };
 
-  obs-studio = qt6Packages.callPackage ../applications/video/obs-studio {
-    ffmpeg = ffmpeg-full;
-  };
+  obs-studio = callPackage ../applications/video/obs-studio { };
 
   obs-studio-plugins = recurseIntoAttrs (callPackage ../applications/video/obs-studio/plugins {});
   wrapOBS = callPackage ../applications/video/obs-studio/wrapper.nix { };
