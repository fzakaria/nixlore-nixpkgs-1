From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] dolphin-emu-primehack: move to by-name
Date: Sat, 15 Mar 2025 19:43:48 +0000
Message-ID: <390208.patch.cf0b43ee7a41@nixpkgs.nixlore.dev>
In-Reply-To: <390208@nixpkgs.nixlore.dev>
References: <390208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390208/commits/cf0b43ee7a417f2b27cf618f973ac3df149ab09e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/dolphin-emu/primehack.nix       | 162 ------------------
 .../do/dolphin-emu-primehack/package.nix      | 150 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |   8 -
 3 files changed, 150 insertions(+), 170 deletions(-)
 delete mode 100644 pkgs/applications/emulators/dolphin-emu/primehack.nix
 create mode 100644 pkgs/by-name/do/dolphin-emu-primehack/package.nix

diff --git a/pkgs/applications/emulators/dolphin-emu/primehack.nix b/pkgs/applications/emulators/dolphin-emu/primehack.nix
deleted file mode 100644
index 66200efda720..000000000000
--- a/pkgs/applications/emulators/dolphin-emu/primehack.nix
+++ /dev/null
@@ -1,162 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  cmake,
-  wrapQtAppsHook,
-  qtbase,
-  qtsvg,
-  bluez,
-  ffmpeg,
-  libao,
-  libGLU,
-  libGL,
-  pcre,
-  gettext,
-  libXrandr,
-  libusb1,
-  libpthreadstubs,
-  libXext,
-  libXxf86vm,
-  libXinerama,
-  libSM,
-  libXdmcp,
-  readline,
-  openal,
-  udev,
-  libevdev,
-  portaudio,
-  curl,
-  alsa-lib,
-  miniupnpc,
-  enet,
-  mbedtls_2,
-  soundtouch,
-  sfml,
-  fmt,
-  xz,
-  vulkan-loader,
-  libpulseaudio,
-
-  # - Inputs used for Darwin
-  CoreBluetooth,
-  ForceFeedback,
-  IOKit,
-  OpenGL,
-  libpng,
-  hidapi,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dolphin-emu-primehack";
-  version = "1.0.7a";
-
-  src = fetchFromGitHub {
-    owner = "shiiion";
-    repo = "dolphin";
-    rev = version;
-    hash = "sha256-vuTSXQHnR4HxAGGiPg5tUzfiXROU3+E9kyjH+T6zVmc=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-  ] ++ lib.optional stdenv.hostPlatform.isLinux wrapQtAppsHook;
-
-  buildInputs =
-    [
-      curl
-      ffmpeg
-      libao
-      libGLU
-      libGL
-      pcre
-      gettext
-      libpthreadstubs
-      libpulseaudio
-      libXrandr
-      libXext
-      libXxf86vm
-      libXinerama
-      libSM
-      readline
-      openal
-      libXdmcp
-      portaudio
-      libusb1
-      libpng
-      hidapi
-      miniupnpc
-      enet
-      mbedtls_2
-      soundtouch
-      sfml
-      fmt
-      xz
-      qtbase
-      qtsvg
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      bluez
-      udev
-      libevdev
-      alsa-lib
-      vulkan-loader
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      CoreBluetooth
-      OpenGL
-      ForceFeedback
-      IOKit
-    ];
-
-  cmakeFlags =
-    [
-      "-DUSE_SHARED_ENET=ON"
-      "-DENABLE_LTO=ON"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "-DOSX_USE_DEFAULT_SEARCH_PATH=True"
-    ];
-
-  qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
-    "--prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib"
-    # https://bugs.dolphin-emu.org/issues/11807
-    # The .desktop file should already set this, but Dolphin may be launched in other ways
-    "--set QT_QPA_PLATFORM xcb"
-  ];
-
-  # - Allow Dolphin to use nix-provided libraries instead of building them
-  postPatch =
-    ''
-      substituteInPlace CMakeLists.txt --replace 'DISTRIBUTOR "None"' 'DISTRIBUTOR "NixOS"'
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace CMakeLists.txt --replace 'if(NOT APPLE)' 'if(true)'
-      substituteInPlace CMakeLists.txt --replace 'if(LIBUSB_FOUND AND NOT APPLE)' 'if(LIBUSB_FOUND)'
-    '';
-
-  postInstall =
-    ''
-      mv $out/bin/dolphin-emu $out/bin/dolphin-emu-primehack
-      mv $out/bin/dolphin-emu-nogui $out/bin/dolphin-emu-primehack-nogui
-      mv $out/share/applications/dolphin-emu.desktop $out/share/applications/dolphin-emu-primehack.desktop
-      mv $out/share/icons/hicolor/256x256/apps/dolphin-emu.png $out/share/icons/hicolor/256x256/apps/dolphin-emu-primehack.png
-      substituteInPlace $out/share/applications/dolphin-emu-primehack.desktop --replace 'dolphin-emu' 'dolphin-emu-primehack'
-      substituteInPlace $out/share/applications/dolphin-emu-primehack.desktop --replace 'Dolphin Emulator' 'PrimeHack'
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      install -D $src/Data/51-usb-device.rules $out/etc/udev/rules.d/51-usb-device.rules
-    '';
-
-  meta = with lib; {
-    homepage = "https://github.com/shiiion/dolphin";
-    description = "Gamecube/Wii/Triforce emulator for x86_64 and ARMv8";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ Madouura ];
-    broken = stdenv.hostPlatform.isDarwin;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
new file mode 100644
index 000000000000..54735ae7dbbe
--- /dev/null
+++ b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
@@ -0,0 +1,150 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  qt6,
+  bluez,
+  ffmpeg,
+  libao,
+  libGLU,
+  libGL,
+  pcre,
+  gettext,
+  libXrandr,
+  libusb1,
+  libpthreadstubs,
+  libXext,
+  libXxf86vm,
+  libXinerama,
+  libSM,
+  libXdmcp,
+  readline,
+  openal,
+  udev,
+  libevdev,
+  portaudio,
+  curl,
+  alsa-lib,
+  miniupnpc,
+  enet,
+  mbedtls_2,
+  soundtouch,
+  sfml,
+  fmt,
+  xz,
+  vulkan-loader,
+  libpulseaudio,
+
+  # - Inputs used for Darwin
+  libpng,
+  hidapi,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dolphin-emu-primehack";
+  version = "1.0.7a";
+
+  src = fetchFromGitHub {
+    owner = "shiiion";
+    repo = "dolphin";
+    rev = version;
+    hash = "sha256-vuTSXQHnR4HxAGGiPg5tUzfiXROU3+E9kyjH+T6zVmc=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+  ] ++ lib.optional stdenv.hostPlatform.isLinux qt6.wrapQtAppsHook;
+
+  buildInputs =
+    [
+      curl
+      ffmpeg
+      libao
+      libGLU
+      libGL
+      pcre
+      gettext
+      libpthreadstubs
+      libpulseaudio
+      libXrandr
+      libXext
+      libXxf86vm
+      libXinerama
+      libSM
+      readline
+      openal
+      libXdmcp
+      portaudio
+      libusb1
+      libpng
+      hidapi
+      miniupnpc
+      enet
+      mbedtls_2
+      soundtouch
+      sfml
+      fmt
+      xz
+      qt6.qtbase
+      qt6.qtsvg
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      bluez
+      udev
+      libevdev
+      alsa-lib
+      vulkan-loader
+    ];
+
+  cmakeFlags =
+    [
+      "-DUSE_SHARED_ENET=ON"
+      "-DENABLE_LTO=ON"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "-DOSX_USE_DEFAULT_SEARCH_PATH=True"
+    ];
+
+  qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
+    "--prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib"
+    # https://bugs.dolphin-emu.org/issues/11807
+    # The .desktop file should already set this, but Dolphin may be launched in other ways
+    "--set QT_QPA_PLATFORM xcb"
+  ];
+
+  # - Allow Dolphin to use nix-provided libraries instead of building them
+  postPatch =
+    ''
+      substituteInPlace CMakeLists.txt --replace 'DISTRIBUTOR "None"' 'DISTRIBUTOR "NixOS"'
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace CMakeLists.txt --replace 'if(NOT APPLE)' 'if(true)'
+      substituteInPlace CMakeLists.txt --replace 'if(LIBUSB_FOUND AND NOT APPLE)' 'if(LIBUSB_FOUND)'
+    '';
+
+  postInstall =
+    ''
+      mv $out/bin/dolphin-emu $out/bin/dolphin-emu-primehack
+      mv $out/bin/dolphin-emu-nogui $out/bin/dolphin-emu-primehack-nogui
+      mv $out/share/applications/dolphin-emu.desktop $out/share/applications/dolphin-emu-primehack.desktop
+      mv $out/share/icons/hicolor/256x256/apps/dolphin-emu.png $out/share/icons/hicolor/256x256/apps/dolphin-emu-primehack.png
+      substituteInPlace $out/share/applications/dolphin-emu-primehack.desktop --replace 'dolphin-emu' 'dolphin-emu-primehack'
+      substituteInPlace $out/share/applications/dolphin-emu-primehack.desktop --replace 'Dolphin Emulator' 'PrimeHack'
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -D $src/Data/51-usb-device.rules $out/etc/udev/rules.d/51-usb-device.rules
+    '';
+
+  meta = with lib; {
+    homepage = "https://github.com/shiiion/dolphin";
+    description = "Gamecube/Wii/Triforce emulator for x86_64 and ARMv8";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ Madouura ];
+    broken = stdenv.hostPlatform.isDarwin;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d0d0322a884..be3503ff7b60 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1433,14 +1433,6 @@ with pkgs;
   zsnes = pkgsi686Linux.callPackage ../applications/emulators/zsnes { };
   zsnes2 = pkgsi686Linux.callPackage ../applications/emulators/zsnes/2.x.nix { };
 
-  ### APPLICATIONS/EMULATORS/BSNES
-
-  ### APPLICATIONS/EMULATORS/DOLPHIN-EMU
-
-  dolphin-emu-primehack = qt6.callPackage ../applications/emulators/dolphin-emu/primehack.nix {
-    inherit (darwin.apple_sdk.frameworks) CoreBluetooth ForceFeedback IOKit OpenGL;
-  };
-
   ### APPLICATIONS/EMULATORS/RETROARCH
 
   libretro = recurseIntoAttrs (callPackage ../applications/emulators/libretro { });
