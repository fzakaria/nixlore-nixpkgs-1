From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] dolphin-emu: format
Date: Sat, 15 Mar 2025 19:43:45 +0000
Message-ID: <390208.patch.1cd73eee4a26@nixpkgs.nixlore.dev>
In-Reply-To: <390208@nixpkgs.nixlore.dev>
References: <390208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390208/commits/1cd73eee4a263e6fe2961eaf5093a565e8f43647
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/dolphin-emu/default.nix         | 266 +++++++++---------
 1 file changed, 138 insertions(+), 128 deletions(-)

diff --git a/pkgs/applications/emulators/dolphin-emu/default.nix b/pkgs/applications/emulators/dolphin-emu/default.nix
index 26d84ff1da98..30fcee0993ae 100644
--- a/pkgs/applications/emulators/dolphin-emu/default.nix
+++ b/pkgs/applications/emulators/dolphin-emu/default.nix
@@ -1,56 +1,57 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, wrapQtAppsHook
-, alsa-lib
-, bluez
-, bzip2
-, cubeb
-, curl
-, enet
-, ffmpeg
-, fmt_10
-, gtest
-, hidapi
-, libevdev
-, libGL
-, libiconv
-, libpulseaudio
-, libspng
-, libusb1
-, libXdmcp
-, libXext
-, libXrandr
-, lz4
-, lzo
-, mbedtls_2
-, miniupnpc
-, minizip-ng
-, openal
-, pugixml
-, qtbase
-, qtsvg
-, SDL2
-, sfml
-, udev
-, vulkan-loader
-, xxHash
-, xz
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  wrapQtAppsHook,
+  alsa-lib,
+  bluez,
+  bzip2,
+  cubeb,
+  curl,
+  enet,
+  ffmpeg,
+  fmt_10,
+  gtest,
+  hidapi,
+  libevdev,
+  libGL,
+  libiconv,
+  libpulseaudio,
+  libspng,
+  libusb1,
+  libXdmcp,
+  libXext,
+  libXrandr,
+  lz4,
+  lzo,
+  mbedtls_2,
+  miniupnpc,
+  minizip-ng,
+  openal,
+  pugixml,
+  qtbase,
+  qtsvg,
+  SDL2,
+  sfml,
+  udev,
+  vulkan-loader,
+  xxHash,
+  xz,
 
   # Used in passthru
-, testers
+  testers,
 
   # Darwin-only dependencies
-, CoreBluetooth
-, ForceFeedback
-, IOBluetooth
-, IOKit
-, moltenvk
-, OpenGL
-, VideoToolbox
-, xcbuild
+  CoreBluetooth,
+  ForceFeedback,
+  IOBluetooth,
+  IOKit,
+  moltenvk,
+  OpenGL,
+  VideoToolbox,
+  xcbuild,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -67,79 +68,86 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    xcbuild # for plutil
-  ];
+  nativeBuildInputs =
+    [
+      cmake
+      pkg-config
+      wrapQtAppsHook
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      xcbuild # for plutil
+    ];
 
-  buildInputs = [
-    bzip2
-    cubeb
-    curl
-    enet
-    ffmpeg
-    fmt_10
-    gtest
-    hidapi
-    libiconv
-    libpulseaudio
-    libspng
-    libusb1
-    libXdmcp
-    lz4
-    lzo
-    mbedtls_2
-    miniupnpc
-    minizip-ng
-    openal
-    pugixml
-    qtbase
-    qtsvg
-    SDL2
-    sfml
-    xxHash
-    xz
-    # Causes linker errors with minizip-ng, prefer vendored. Possible reason why: https://github.com/dolphin-emu/dolphin/pull/12070#issuecomment-1677311838
-    #zlib-ng
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
-    bluez
-    libevdev
-    libGL
-    libXext
-    libXrandr
-    # FIXME: Vendored version is newer than mgba's stable release, remove the comment on next mgba's version
-    #mgba # Derivation doesn't support Darwin
-    udev
-    vulkan-loader
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    CoreBluetooth
-    ForceFeedback
-    IOBluetooth
-    IOKit
-    moltenvk
-    OpenGL
-    VideoToolbox
-  ];
+  buildInputs =
+    [
+      bzip2
+      cubeb
+      curl
+      enet
+      ffmpeg
+      fmt_10
+      gtest
+      hidapi
+      libiconv
+      libpulseaudio
+      libspng
+      libusb1
+      libXdmcp
+      lz4
+      lzo
+      mbedtls_2
+      miniupnpc
+      minizip-ng
+      openal
+      pugixml
+      qtbase
+      qtsvg
+      SDL2
+      sfml
+      xxHash
+      xz
+      # Causes linker errors with minizip-ng, prefer vendored. Possible reason why: https://github.com/dolphin-emu/dolphin/pull/12070#issuecomment-1677311838
+      #zlib-ng
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+      bluez
+      libevdev
+      libGL
+      libXext
+      libXrandr
+      # FIXME: Vendored version is newer than mgba's stable release, remove the comment on next mgba's version
+      #mgba # Derivation doesn't support Darwin
+      udev
+      vulkan-loader
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      CoreBluetooth
+      ForceFeedback
+      IOBluetooth
+      IOKit
+      moltenvk
+      OpenGL
+      VideoToolbox
+    ];
 
-  cmakeFlags = [
-    "-DDISTRIBUTOR=NixOS"
-    "-DDOLPHIN_WC_REVISION=${finalAttrs.src.rev}"
-    "-DDOLPHIN_WC_DESCRIBE=${finalAttrs.version}"
-    "-DDOLPHIN_WC_BRANCH=master"
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DOSX_USE_DEFAULT_SEARCH_PATH=True"
-    "-DUSE_BUNDLED_MOLTENVK=OFF"
-    "-DMACOS_CODE_SIGNING=OFF"
-    # Bundles the application folder into a standalone executable, so we cannot devendor libraries
-    "-DSKIP_POSTPROCESS_BUNDLE=ON"
-    # Needs xcode so compilation fails with it enabled. We would want the version to be fixed anyways.
-    # Note: The updater isn't available on linux, so we don't need to disable it there.
-    "-DENABLE_AUTOUPDATE=OFF"
-  ];
+  cmakeFlags =
+    [
+      "-DDISTRIBUTOR=NixOS"
+      "-DDOLPHIN_WC_REVISION=${finalAttrs.src.rev}"
+      "-DDOLPHIN_WC_DESCRIBE=${finalAttrs.version}"
+      "-DDOLPHIN_WC_BRANCH=master"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "-DOSX_USE_DEFAULT_SEARCH_PATH=True"
+      "-DUSE_BUNDLED_MOLTENVK=OFF"
+      "-DMACOS_CODE_SIGNING=OFF"
+      # Bundles the application folder into a standalone executable, so we cannot devendor libraries
+      "-DSKIP_POSTPROCESS_BUNDLE=ON"
+      # Needs xcode so compilation fails with it enabled. We would want the version to be fixed anyways.
+      # Note: The updater isn't available on linux, so we don't need to disable it there.
+      "-DENABLE_AUTOUPDATE=OFF"
+    ];
 
   qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
     "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}"
@@ -148,14 +156,16 @@ stdenv.mkDerivation (finalAttrs: {
     "--set QT_QPA_PLATFORM xcb"
   ];
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -D $src/Data/51-usb-device.rules $out/etc/udev/rules.d/51-usb-device.rules
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Only gets installed automatically if the standalone executable is used
-    mkdir -p $out/Applications
-    cp -r ./Binaries/Dolphin.app $out/Applications
-    ln -s $out/Applications/Dolphin.app/Contents/MacOS/Dolphin $out/bin
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -D $src/Data/51-usb-device.rules $out/etc/udev/rules.d/51-usb-device.rules
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # Only gets installed automatically if the standalone executable is used
+      mkdir -p $out/Applications
+      cp -r ./Binaries/Dolphin.app $out/Applications
+      ln -s $out/Applications/Dolphin.app/Contents/MacOS/Dolphin $out/bin
+    '';
 
   passthru = {
     tests.version = testers.testVersion {
