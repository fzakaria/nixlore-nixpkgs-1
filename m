From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dolphin-emu: move to by-name
Date: Sat, 15 Mar 2025 19:43:46 +0000
Message-ID: <390208.patch.6b444b590fa7@nixpkgs.nixlore.dev>
In-Reply-To: <390208@nixpkgs.nixlore.dev>
References: <390208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390208/commits/6b444b590fa7e553839bf7942ea66b3370f975a5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/dolphin-emu/default.nix         | 187 ------------------
 pkgs/by-name/do/dolphin-emu/package.nix       | 173 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |   5 -
 3 files changed, 173 insertions(+), 192 deletions(-)
 delete mode 100644 pkgs/applications/emulators/dolphin-emu/default.nix
 create mode 100644 pkgs/by-name/do/dolphin-emu/package.nix

diff --git a/pkgs/applications/emulators/dolphin-emu/default.nix b/pkgs/applications/emulators/dolphin-emu/default.nix
deleted file mode 100644
index 30fcee0993ae..000000000000
--- a/pkgs/applications/emulators/dolphin-emu/default.nix
+++ /dev/null
@@ -1,187 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  wrapQtAppsHook,
-  alsa-lib,
-  bluez,
-  bzip2,
-  cubeb,
-  curl,
-  enet,
-  ffmpeg,
-  fmt_10,
-  gtest,
-  hidapi,
-  libevdev,
-  libGL,
-  libiconv,
-  libpulseaudio,
-  libspng,
-  libusb1,
-  libXdmcp,
-  libXext,
-  libXrandr,
-  lz4,
-  lzo,
-  mbedtls_2,
-  miniupnpc,
-  minizip-ng,
-  openal,
-  pugixml,
-  qtbase,
-  qtsvg,
-  SDL2,
-  sfml,
-  udev,
-  vulkan-loader,
-  xxHash,
-  xz,
-
-  # Used in passthru
-  testers,
-
-  # Darwin-only dependencies
-  CoreBluetooth,
-  ForceFeedback,
-  IOBluetooth,
-  IOKit,
-  moltenvk,
-  OpenGL,
-  VideoToolbox,
-  xcbuild,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "dolphin-emu";
-  version = "2503";
-
-  src = fetchFromGitHub {
-    owner = "dolphin-emu";
-    repo = "dolphin";
-    tag = finalAttrs.version;
-    hash = "sha256-oqJKXFcsFgoYjUqdk3Z/CIFhOa8w0drcF4JwtHRI1Hs=";
-    fetchSubmodules = true;
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs =
-    [
-      cmake
-      pkg-config
-      wrapQtAppsHook
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      xcbuild # for plutil
-    ];
-
-  buildInputs =
-    [
-      bzip2
-      cubeb
-      curl
-      enet
-      ffmpeg
-      fmt_10
-      gtest
-      hidapi
-      libiconv
-      libpulseaudio
-      libspng
-      libusb1
-      libXdmcp
-      lz4
-      lzo
-      mbedtls_2
-      miniupnpc
-      minizip-ng
-      openal
-      pugixml
-      qtbase
-      qtsvg
-      SDL2
-      sfml
-      xxHash
-      xz
-      # Causes linker errors with minizip-ng, prefer vendored. Possible reason why: https://github.com/dolphin-emu/dolphin/pull/12070#issuecomment-1677311838
-      #zlib-ng
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      alsa-lib
-      bluez
-      libevdev
-      libGL
-      libXext
-      libXrandr
-      # FIXME: Vendored version is newer than mgba's stable release, remove the comment on next mgba's version
-      #mgba # Derivation doesn't support Darwin
-      udev
-      vulkan-loader
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      CoreBluetooth
-      ForceFeedback
-      IOBluetooth
-      IOKit
-      moltenvk
-      OpenGL
-      VideoToolbox
-    ];
-
-  cmakeFlags =
-    [
-      "-DDISTRIBUTOR=NixOS"
-      "-DDOLPHIN_WC_REVISION=${finalAttrs.src.rev}"
-      "-DDOLPHIN_WC_DESCRIBE=${finalAttrs.version}"
-      "-DDOLPHIN_WC_BRANCH=master"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "-DOSX_USE_DEFAULT_SEARCH_PATH=True"
-      "-DUSE_BUNDLED_MOLTENVK=OFF"
-      "-DMACOS_CODE_SIGNING=OFF"
-      # Bundles the application folder into a standalone executable, so we cannot devendor libraries
-      "-DSKIP_POSTPROCESS_BUNDLE=ON"
-      # Needs xcode so compilation fails with it enabled. We would want the version to be fixed anyways.
-      # Note: The updater isn't available on linux, so we don't need to disable it there.
-      "-DENABLE_AUTOUPDATE=OFF"
-    ];
-
-  qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
-    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}"
-    # https://bugs.dolphin-emu.org/issues/11807
-    # The .desktop file should already set this, but Dolphin may be launched in other ways
-    "--set QT_QPA_PLATFORM xcb"
-  ];
-
-  postInstall =
-    lib.optionalString stdenv.hostPlatform.isLinux ''
-      install -D $src/Data/51-usb-device.rules $out/etc/udev/rules.d/51-usb-device.rules
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      # Only gets installed automatically if the standalone executable is used
-      mkdir -p $out/Applications
-      cp -r ./Binaries/Dolphin.app $out/Applications
-      ln -s $out/Applications/Dolphin.app/Contents/MacOS/Dolphin $out/bin
-    '';
-
-  passthru = {
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-      command = "dolphin-emu-nogui --version";
-      inherit (finalAttrs) version;
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://dolphin-emu.org";
-    description = "Gamecube/Wii/Triforce emulator for x86_64 and ARMv8";
-    mainProgram = if stdenv.hostPlatform.isDarwin then "Dolphin" else "dolphin-emu";
-    branch = "master";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ pbsds ];
-  };
-})
diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
new file mode 100644
index 000000000000..b9f393823c4f
--- /dev/null
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -0,0 +1,173 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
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
+  qt6,
+  SDL2,
+  sfml,
+  udev,
+  vulkan-loader,
+  xxHash,
+  xz,
+
+  # Used in passthru
+  testers,
+
+  # Darwin-only dependencies
+  moltenvk,
+  xcbuild,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dolphin-emu";
+  version = "2503";
+
+  src = fetchFromGitHub {
+    owner = "dolphin-emu";
+    repo = "dolphin";
+    tag = finalAttrs.version;
+    hash = "sha256-oqJKXFcsFgoYjUqdk3Z/CIFhOa8w0drcF4JwtHRI1Hs=";
+    fetchSubmodules = true;
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs =
+    [
+      cmake
+      pkg-config
+      qt6.wrapQtAppsHook
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      xcbuild # for plutil
+    ];
+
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
+      qt6.qtbase
+      qt6.qtsvg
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
+      moltenvk
+    ];
+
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
+
+  qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
+    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}"
+    # https://bugs.dolphin-emu.org/issues/11807
+    # The .desktop file should already set this, but Dolphin may be launched in other ways
+    "--set QT_QPA_PLATFORM xcb"
+  ];
+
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
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "dolphin-emu-nogui --version";
+      inherit (finalAttrs) version;
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://dolphin-emu.org";
+    description = "Gamecube/Wii/Triforce emulator for x86_64 and ARMv8";
+    mainProgram = if stdenv.hostPlatform.isDarwin then "Dolphin" else "dolphin-emu";
+    branch = "master";
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ pbsds ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16fd58b44885..2d0d0322a884 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1437,11 +1437,6 @@ with pkgs;
 
   ### APPLICATIONS/EMULATORS/DOLPHIN-EMU
 
-  dolphin-emu = qt6Packages.callPackage ../applications/emulators/dolphin-emu {
-    stdenv = if stdenv.hostPlatform.isDarwin then overrideSDK stdenv "11.0" else stdenv;
-    inherit (darwin.apple_sdk_11_0.frameworks) CoreBluetooth ForceFeedback IOBluetooth IOKit OpenGL VideoToolbox;
-  };
-
   dolphin-emu-primehack = qt6.callPackage ../applications/emulators/dolphin-emu/primehack.nix {
     inherit (darwin.apple_sdk.frameworks) CoreBluetooth ForceFeedback IOKit OpenGL;
   };
