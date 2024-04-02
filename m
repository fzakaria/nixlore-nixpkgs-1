From: "not-leader" <not-leader1@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolphin-emu-primehack: 1.0.6a -> 1.0.7a
Date: Tue, 02 Apr 2024 11:34:44 +0000
Message-ID: <300928.patch.3f1148580353@nixpkgs.nixlore.dev>
In-Reply-To: <300928@nixpkgs.nixlore.dev>
References: <300928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300928/commits/3f11485803535aeff25a100e55ed2fafa770ae84
X-GitHub-Login: not-leader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/dolphin-emu/primehack.nix       | 124 +-----------------
 pkgs/top-level/all-packages.nix               |   5 +-
 2 files changed, 7 insertions(+), 122 deletions(-)

diff --git a/pkgs/applications/emulators/dolphin-emu/primehack.nix b/pkgs/applications/emulators/dolphin-emu/primehack.nix
index 7c409692d939..31ba2b430b2c 100644
--- a/pkgs/applications/emulators/dolphin-emu/primehack.nix
+++ b/pkgs/applications/emulators/dolphin-emu/primehack.nix
@@ -1,133 +1,21 @@
 { lib
-, stdenv
 , fetchFromGitHub
-, pkg-config
-, cmake
-, wrapQtAppsHook
-, qtbase
-, bluez
-, ffmpeg
-, libao
-, libGLU
-, libGL
-, pcre
-, gettext
-, libXrandr
-, libusb1
-, libpthreadstubs
-, libXext
-, libXxf86vm
-, libXinerama
-, libSM
-, libXdmcp
-, readline
-, openal
-, udev
-, libevdev
-, portaudio
-, curl
-, alsa-lib
-, miniupnpc
-, enet
-, mbedtls_2
-, soundtouch
-, sfml
-, fmt
-, xz
-, vulkan-loader
-, libpulseaudio
-
-# - Inputs used for Darwin
-, CoreBluetooth
-, ForceFeedback
-, IOKit
-, OpenGL
-, libpng
-, hidapi
+, dolphin-emu
+, stdenv
 }:
 
-stdenv.mkDerivation rec {
+dolphin-emu.overrideAttrs (oldAttrs: rec {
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
 
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-  ] ++ lib.optional stdenv.isLinux wrapQtAppsHook;
-
-  buildInputs = [
-    curl
-    ffmpeg
-    libao
-    libGLU
-    libGL
-    pcre
-    gettext
-    libpthreadstubs
-    libpulseaudio
-    libXrandr
-    libXext
-    libXxf86vm
-    libXinerama
-    libSM
-    readline
-    openal
-    libXdmcp
-    portaudio
-    libusb1
-    libpng
-    hidapi
-    miniupnpc
-    enet
-    mbedtls_2
-    soundtouch
-    sfml
-    fmt
-    xz
-    qtbase
-  ] ++ lib.optionals stdenv.isLinux [
-    bluez
-    udev
-    libevdev
-    alsa-lib
-    vulkan-loader
-  ] ++ lib.optionals stdenv.isDarwin [
-    CoreBluetooth
-    OpenGL
-    ForceFeedback
-    IOKit
-  ];
-
-  cmakeFlags = [
-    "-DUSE_SHARED_ENET=ON"
-    "-DENABLE_LTO=ON"
-  ] ++ lib.optionals stdenv.isDarwin [
-    "-DOSX_USE_DEFAULT_SEARCH_PATH=True"
-  ];
-
-  qtWrapperArgs = lib.optionals stdenv.isLinux [
-    "--prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib"
-    # https://bugs.dolphin-emu.org/issues/11807
-    # The .desktop file should already set this, but Dolphin may be launched in other ways
-    "--set QT_QPA_PLATFORM xcb"
-  ];
-
-  # - Allow Dolphin to use nix-provided libraries instead of building them
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace 'DISTRIBUTOR "None"' 'DISTRIBUTOR "NixOS"'
-  '' + lib.optionalString stdenv.isDarwin ''
-    substituteInPlace CMakeLists.txt --replace 'if(NOT APPLE)' 'if(true)'
-    substituteInPlace CMakeLists.txt --replace 'if(LIBUSB_FOUND AND NOT APPLE)' 'if(LIBUSB_FOUND)'
-  '';
-
   postInstall = ''
     mv $out/bin/dolphin-emu $out/bin/dolphin-emu-primehack
     mv $out/bin/dolphin-emu-nogui $out/bin/dolphin-emu-primehack-nogui
@@ -147,4 +35,4 @@ stdenv.mkDerivation rec {
     broken = stdenv.isDarwin;
     platforms = platforms.unix;
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9f1dbba2960..29bf7f6f3543 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2863,10 +2863,7 @@ with pkgs;
       else stdenv;
   };
 
-  dolphin-emu-primehack = qt5.callPackage ../applications/emulators/dolphin-emu/primehack.nix {
-    inherit (darwin.apple_sdk.frameworks) CoreBluetooth ForceFeedback IOKit OpenGL;
-    fmt = fmt_8;
-  };
+  dolphin-emu-primehack = callPackage ../applications/emulators/dolphin-emu/primehack.nix { };
 
   ### APPLICATIONS/EMULATORS/RETROARCH
 
