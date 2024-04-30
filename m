From: "Martino Fontana" <tinozzo123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolphin-emu-primehack: 1.0.6a -> 1.0.7a
Date: Tue, 30 Apr 2024 12:50:06 +0000
Message-ID: <307984.patch.88a101cffd9c@nixpkgs.nixlore.dev>
In-Reply-To: <307984@nixpkgs.nixlore.dev>
References: <307984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307984/commits/88a101cffd9cf0fafe4878f7a98b9aaab1ef1c39
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/dolphin-emu/primehack.nix       | 157 ++++++++++--------
 pkgs/top-level/all-packages.nix               |   6 +-
 2 files changed, 94 insertions(+), 69 deletions(-)

diff --git a/pkgs/applications/emulators/dolphin-emu/primehack.nix b/pkgs/applications/emulators/dolphin-emu/primehack.nix
index b4698480a962..159017bae77b 100644
--- a/pkgs/applications/emulators/dolphin-emu/primehack.nix
+++ b/pkgs/applications/emulators/dolphin-emu/primehack.nix
@@ -1,138 +1,163 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, pkg-config
+, fetchpatch
 , cmake
+, pkg-config
 , wrapQtAppsHook
-, qtbase
+, alsa-lib
 , bluez
+, bzip2
+, cubeb
+, curl
+, enet
 , ffmpeg
-, libao
-, libGLU
+, fmt_10
+, gtest
+, hidapi
+, libevdev
 , libGL
-, pcre
-, gettext
-, libXrandr
+, libiconv
+, libpulseaudio
+, libspng
 , libusb1
-, libpthreadstubs
-, libXext
-, libXxf86vm
-, libXinerama
-, libSM
 , libXdmcp
-, readline
-, openal
-, udev
-, libevdev
-, portaudio
-, curl
-, alsa-lib
-, miniupnpc
-, enet
+, libXext
+, libXrandr
+, lz4
+, lzo
 , mbedtls_2
-, soundtouch
+, miniupnpc
+, openal
+, pugixml
+, qtbase
+, qtsvg
 , sfml
-, fmt
-, xz
+, udev
 , vulkan-loader
-, libpulseaudio
+, xxHash
+, xz
 
-# - Inputs used for Darwin
+  # Darwin-only dependencies
 , CoreBluetooth
 , ForceFeedback
+, IOBluetooth
 , IOKit
+, moltenvk
 , OpenGL
-, libpng
-, hidapi
+, VideoToolbox
 }:
 
 stdenv.mkDerivation rec {
   pname = "dolphin-emu-primehack";
-  version = "1.0.6a";
+  version = "1.0.7a";
 
   src = fetchFromGitHub {
     owner = "shiiion";
     repo = "dolphin";
     rev = version;
-    sha256 = "sha256-gc4+ofoLKR+cvm+SaWEnGaKrSjWMKq7pF6pEIi75Rtk=";
+    sha256 = "sha256-vuTSXQHnR4HxAGGiPg5tUzfiXROU3+E9kyjH+T6zVmc=";
     fetchSubmodules = true;
   };
 
+  patches = [
+    # fix build w/ glibc-2.39
+    (fetchpatch {
+      url = "https://github.com/dolphin-emu/dolphin/commit/3da2e15e6b95f02f66df461e87c8b896e450fdab.patch";
+      hash = "sha256-+8yGF412wQUYbyEuYWd41pgOgEbhCaezexxcI5CNehc=";
+    })
+  ];
+
   nativeBuildInputs = [
-    pkg-config
     cmake
-  ] ++ lib.optional stdenv.isLinux wrapQtAppsHook;
+    pkg-config
+    wrapQtAppsHook
+  ];
 
   buildInputs = [
+    bzip2
+    cubeb
     curl
+    enet
     ffmpeg
-    libao
-    libGLU
-    libGL
-    pcre
-    gettext
-    libpthreadstubs
+    fmt_10
+    gtest
+    hidapi
+    libiconv
     libpulseaudio
-    libXrandr
-    libXext
-    libXxf86vm
-    libXinerama
-    libSM
-    readline
-    openal
-    libXdmcp
-    portaudio
+    libspng
     libusb1
-    libpng
-    hidapi
-    miniupnpc
-    enet
+    libXdmcp
+    lz4
+    lzo
     mbedtls_2
-    soundtouch
+    miniupnpc
+    #minizip-ng # Not wanting to make a mess with patches, leaving the vendored one for now
+    openal
+    pugixml
+    qtbase
+    qtsvg
+    #SDL2 # Not used yet
     sfml
-    fmt
+    xxHash
     xz
-    qtbase
+    # Causes linker errors with minizip-ng, prefer vendored. Possible reason why: https://github.com/dolphin-emu/dolphin/pull/12070#issuecomment-1677311838
+    #zlib-ng
   ] ++ lib.optionals stdenv.isLinux [
+    alsa-lib
     bluez
-    udev
     libevdev
-    alsa-lib
+    libGL
+    libXext
+    libXrandr
+    # FIXME: Vendored version is newer than mgba's stable release, remove the comment on next mgba's version
+    #mgba # Derivation doesn't support Darwin
+    udev
     vulkan-loader
   ] ++ lib.optionals stdenv.isDarwin [
     CoreBluetooth
-    OpenGL
     ForceFeedback
+    IOBluetooth
     IOKit
+    moltenvk
+    OpenGL
+    VideoToolbox
   ];
 
   cmakeFlags = [
-    "-DUSE_SHARED_ENET=ON"
-    "-DENABLE_LTO=ON"
+    "-DDISTRIBUTOR=NixOS"
   ] ++ lib.optionals stdenv.isDarwin [
     "-DOSX_USE_DEFAULT_SEARCH_PATH=True"
+    "-DUSE_BUNDLED_MOLTENVK=OFF"
+    "-DMACOS_CODE_SIGNING=OFF"
+    # Bundles the application folder into a standalone executable, so we cannot devendor libraries
+    "-DSKIP_POSTPROCESS_BUNDLE=ON"
+    # Needs xcode so compilation fails with it enabled. We would want the version to be fixed anyways.
+    # Note: The updater isn't available on linux, so we don't need to disable it there.
+    "-DENABLE_AUTOUPDATE=OFF"
   ];
 
   qtWrapperArgs = lib.optionals stdenv.isLinux [
-    "--prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib"
+    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}"
     # https://bugs.dolphin-emu.org/issues/11807
     # The .desktop file should already set this, but Dolphin may be launched in other ways
     "--set QT_QPA_PLATFORM xcb"
   ];
 
-  # - Allow Dolphin to use nix-provided libraries instead of building them
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace 'DISTRIBUTOR "None"' 'DISTRIBUTOR "NixOS"'
-  '' + lib.optionalString stdenv.isDarwin ''
-    substituteInPlace CMakeLists.txt --replace 'if(NOT APPLE)' 'if(true)'
-    substituteInPlace CMakeLists.txt --replace 'if(LIBUSB_FOUND AND NOT APPLE)' 'if(LIBUSB_FOUND)'
+  # Use nix-provided libraries instead of submodules
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "if(NOT APPLE)" "if(true)" \
+      --replace-fail "if(LIBUSB_FOUND AND NOT APPLE)" "if(LIBUSB_FOUND)"
   '';
 
+  # Check out https://github.com/shiiion/dolphin/pull/118
   postInstall = ''
     mv $out/bin/dolphin-emu $out/bin/dolphin-emu-primehack
     mv $out/bin/dolphin-emu-nogui $out/bin/dolphin-emu-primehack-nogui
     mv $out/share/applications/dolphin-emu.desktop $out/share/applications/dolphin-emu-primehack.desktop
     mv $out/share/icons/hicolor/256x256/apps/dolphin-emu.png $out/share/icons/hicolor/256x256/apps/dolphin-emu-primehack.png
+    rm $out/share/icons/hicolor/scalable/apps/dolphin-emu.svg # https://github.com/shiiion/dolphin/issues/164
     substituteInPlace $out/share/applications/dolphin-emu-primehack.desktop --replace 'dolphin-emu' 'dolphin-emu-primehack'
     substituteInPlace $out/share/applications/dolphin-emu-primehack.desktop --replace 'Dolphin Emulator' 'PrimeHack'
   '' + lib.optionalString stdenv.hostPlatform.isLinux ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f798e32202bd..83730d6c61bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2826,9 +2826,9 @@ with pkgs;
     inherit (darwin) moltenvk;
   };
 
-  dolphin-emu-primehack = qt5.callPackage ../applications/emulators/dolphin-emu/primehack.nix {
-    inherit (darwin.apple_sdk.frameworks) CoreBluetooth ForceFeedback IOKit OpenGL;
-    fmt = fmt_8;
+  dolphin-emu-primehack = qt6Packages.callPackage ../applications/emulators/dolphin-emu/primehack.nix {
+    inherit (darwin.apple_sdk_11_0.frameworks) CoreBluetooth ForceFeedback IOBluetooth IOKit OpenGL VideoToolbox;
+    inherit (darwin) moltenvk;
   };
 
   ### APPLICATIONS/EMULATORS/RETROARCH
