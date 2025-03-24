From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] freerdp: drop freerdp 2.x, move to by-name
Date: Mon, 24 Mar 2025 15:59:25 +0000
Message-ID: <392754.patch.3703bd3dd591@nixpkgs.nixlore.dev>
In-Reply-To: <392754@nixpkgs.nixlore.dev>
References: <392754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392754/commits/3703bd3dd59165a12d4c677d4fd510c1c2c3401e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The freerdp package name previuously pointed to the unmaintained freerdp version 2.x.
Version 2.x is no longer used in nixpkgs.
It was never clear `freerdp` would be pinned to 2.x versions indefinitely.

This removes the pin on the freerdp package and moves the package to by-name pattern.
---
 .../networking/remote/freerdp/3.nix           | 212 ---------------
 .../networking/remote/freerdp/default.nix     | 243 ------------------
 pkgs/by-name/fr/freerdp/package.nix           | 212 +++++++++++++++
 pkgs/top-level/all-packages.nix               |  13 +-
 4 files changed, 213 insertions(+), 467 deletions(-)
 delete mode 100644 pkgs/applications/networking/remote/freerdp/3.nix
 delete mode 100644 pkgs/applications/networking/remote/freerdp/default.nix
 create mode 100644 pkgs/by-name/fr/freerdp/package.nix

diff --git a/pkgs/applications/networking/remote/freerdp/3.nix b/pkgs/applications/networking/remote/freerdp/3.nix
deleted file mode 100644
index 5c8de9b45f1c..000000000000
--- a/pkgs/applications/networking/remote/freerdp/3.nix
+++ /dev/null
@@ -1,212 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  docbook-xsl-nons,
-  libxslt,
-  pkg-config,
-  alsa-lib,
-  faac,
-  faad2,
-  ffmpeg,
-  fuse3,
-  glib,
-  openh264,
-  openssl,
-  pcre2,
-  pkcs11helper,
-  uriparser,
-  zlib,
-  libX11,
-  libXcursor,
-  libXdamage,
-  libXdmcp,
-  libXext,
-  libXi,
-  libXinerama,
-  libXrandr,
-  libXrender,
-  libXtst,
-  libXv,
-  libxkbcommon,
-  libxkbfile,
-  wayland,
-  wayland-scanner,
-  icu,
-  libunwind,
-  orc,
-  cairo,
-  cjson,
-  libusb1,
-  libpulseaudio,
-  cups,
-  pcsclite,
-  SDL2,
-  SDL2_ttf,
-  SDL2_image,
-  systemd,
-  libjpeg_turbo,
-  libkrb5,
-  libopus,
-  buildServer ? true,
-  nocaps ? false,
-  withUnfree ? false,
-
-  # tries to compile and run generate_argument_docbook.c
-  withManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
-
-  gnome-remote-desktop,
-  remmina,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "freerdp";
-  version = "3.14.0";
-
-  src = fetchFromGitHub {
-    owner = "FreeRDP";
-    repo = "FreeRDP";
-    rev = finalAttrs.version;
-    hash = "sha256-Dd7J0QpKNY0cbTldtKkXjBoAJUSCyDf9Pzoah+Ak9Vw=";
-  };
-
-  postPatch =
-    ''
-      export HOME=$TMP
-
-      # skip NIB file generation on darwin
-      substituteInPlace "client/Mac/CMakeLists.txt" "client/Mac/cli/CMakeLists.txt" \
-        --replace-fail "if(NOT IS_XCODE)" "if(FALSE)"
-
-      substituteInPlace "libfreerdp/freerdp.pc.in" \
-        --replace-fail "Requires:" "Requires: @WINPR_PKG_CONFIG_FILENAME@"
-
-      substituteInPlace client/SDL/SDL2/dialogs/{sdl_input.cpp,sdl_select.cpp,sdl_widget.cpp,sdl_widget.hpp} \
-        --replace-fail "<SDL_ttf.h>" "<SDL2/SDL_ttf.h>"
-    ''
-    + lib.optionalString (pcsclite != null) ''
-      substituteInPlace "winpr/libwinpr/smartcard/smartcard_pcsc.c" \
-        --replace-fail "libpcsclite.so" "${lib.getLib pcsclite}/lib/libpcsclite.so"
-    ''
-    + lib.optionalString nocaps ''
-      substituteInPlace "libfreerdp/locale/keyboard_xkbfile.c" \
-        --replace-fail "RDP_SCANCODE_CAPSLOCK" "RDP_SCANCODE_LCONTROL"
-    '';
-
-  nativeBuildInputs = [
-    cmake
-    libxslt
-    docbook-xsl-nons
-    pkg-config
-    wayland-scanner
-  ];
-
-  buildInputs =
-    [
-      cairo
-      cjson
-      cups
-      faad2
-      ffmpeg
-      glib
-      icu
-      libX11
-      libXcursor
-      libXdamage
-      libXdmcp
-      libXext
-      libXi
-      libXinerama
-      libXrandr
-      libXrender
-      libXtst
-      libXv
-      libjpeg_turbo
-      libkrb5
-      libopus
-      libpulseaudio
-      libunwind
-      libusb1
-      libxkbcommon
-      libxkbfile
-      openh264
-      openssl
-      orc
-      pcre2
-      pcsclite
-      pkcs11helper
-      SDL2
-      SDL2_ttf
-      SDL2_image
-      uriparser
-      zlib
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      alsa-lib
-      fuse3
-      systemd
-      wayland
-      wayland-scanner
-    ]
-    ++ lib.optionals withUnfree [
-      faac
-    ];
-
-  # https://github.com/FreeRDP/FreeRDP/issues/8526#issuecomment-1357134746
-  cmakeFlags =
-    [
-      "-Wno-dev"
-      (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
-      (lib.cmakeFeature "DOCBOOKXSL_DIR" "${docbook-xsl-nons}/xml/xsl/docbook")
-    ]
-    ++ lib.mapAttrsToList lib.cmakeBool {
-      BUILD_TESTING = false; # false is recommended by upstream
-      WITH_CAIRO = cairo != null;
-      WITH_CUPS = cups != null;
-      WITH_FAAC = withUnfree && faac != null;
-      WITH_FAAD2 = faad2 != null;
-      WITH_FUSE = stdenv.hostPlatform.isLinux && fuse3 != null;
-      WITH_JPEG = libjpeg_turbo != null;
-      WITH_KRB5 = libkrb5 != null;
-      WITH_OPENH264 = openh264 != null;
-      WITH_OPUS = libopus != null;
-      WITH_OSS = false;
-      WITH_MANPAGES = withManPages;
-      WITH_PCSC = pcsclite != null;
-      WITH_PULSE = libpulseaudio != null;
-      WITH_SERVER = buildServer;
-      WITH_WEBVIEW = false; # avoid introducing webkit2gtk-4.0
-      WITH_VAAPI = false; # false is recommended by upstream
-      WITH_X11 = true;
-    }
-    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-      (lib.cmakeBool "SDL_USE_COMPILED_RESOURCES" false)
-    ];
-
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals stdenv.hostPlatform.isDarwin [
-      "-include AudioToolbox/AudioToolbox.h"
-    ]
-    ++ lib.optionals stdenv.cc.isClang [
-      "-Wno-error=incompatible-function-pointer-types"
-    ]
-  );
-
-  passthru.tests = {
-    inherit remmina;
-    inherit gnome-remote-desktop;
-  };
-
-  meta = with lib; {
-    description = "Remote Desktop Protocol Client";
-    longDescription = ''
-      FreeRDP is a client-side implementation of the Remote Desktop Protocol (RDP)
-      following the Microsoft Open Specifications.
-    '';
-    homepage = "https://www.freerdp.com/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ peterhoeg ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/applications/networking/remote/freerdp/default.nix b/pkgs/applications/networking/remote/freerdp/default.nix
deleted file mode 100644
index 923aeea8db2f..000000000000
--- a/pkgs/applications/networking/remote/freerdp/default.nix
+++ /dev/null
@@ -1,243 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  docbook-xsl-nons,
-  libxslt,
-  pkg-config,
-  alsa-lib,
-  faac,
-  faad2,
-  fetchpatch,
-  ffmpeg,
-  glib,
-  openh264,
-  openssl,
-  pcre2,
-  zlib,
-  libX11,
-  libXcursor,
-  libXdamage,
-  libXdmcp,
-  libXext,
-  libXi,
-  libXinerama,
-  libXrandr,
-  libXrender,
-  libXtst,
-  libXv,
-  libxkbcommon,
-  libxkbfile,
-  wayland,
-  wayland-scanner,
-  gstreamer,
-  gst-plugins-base,
-  gst-plugins-good,
-  libunwind,
-  orc,
-  cairo,
-  libusb1,
-  libpulseaudio,
-  cups,
-  pcsclite,
-  systemd,
-  libjpeg_turbo,
-  buildServer ? true,
-  nocaps ? false,
-  AudioToolbox,
-  AVFoundation,
-  Carbon,
-  Cocoa,
-  CoreMedia,
-  withUnfree ? false,
-
-  # tries to compile and run generate_argument_docbook.c
-  withManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
-
-  buildPackages,
-}:
-
-let
-  cmFlag = flag: if flag then "ON" else "OFF";
-  disabledTests =
-    [
-      # this one is probably due to our sandbox
-      {
-        dir = "libfreerdp/crypto/test";
-        file = "Test_x509_cert_info.c";
-      }
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      {
-        dir = "winpr/libwinpr/sysinfo/test";
-        file = "TestGetComputerName.c";
-      }
-    ];
-
-  inherit (lib) optionals;
-
-in
-stdenv.mkDerivation rec {
-  pname = "freerdp";
-  version = "2.11.7";
-
-  src = fetchFromGitHub {
-    owner = "FreeRDP";
-    repo = "FreeRDP";
-    rev = version;
-    hash = "sha256-w+xyMNFmKylSheK0yAGl8J6MXly/HUjjAfR9Qq3s/kA=";
-  };
-
-  patches = [
-    # GCC 14 compatibility
-    (fetchpatch {
-      url = "https://github.com/FreeRDP/FreeRDP/commit/5b14b7cbdd36414f1838047f21502654bd32ebb1.patch";
-      hash = "sha256-EWLfmjGJGWA/sY2E2DnFKhPbzhOVbXZPCrV8i1XuSeY=";
-    })
-    (fetchpatch {
-      url = "https://github.com/FreeRDP/FreeRDP/commit/efa899d3deb8595a29fabb2a2251722f9d7e0d7f.patch";
-      hash = "sha256-hjqNexYq+3iO2L2L9wT2tWbHz0BEtl/y7jgQT4kpNIM=";
-    })
-    (fetchpatch {
-      url = "https://github.com/FreeRDP/FreeRDP/commit/0c20fac8f1deeeca3df93a6619542e5d9176f0f0.patch";
-      hash = "sha256-cEzNPteucoI5KoGEM3C6mg2kW9uWImPebZEV6nssexY=";
-    })
-  ];
-
-  postPatch =
-    ''
-      export HOME=$TMP
-
-      # skip NIB file generation on darwin
-      sed -z 's/NIB file generation.*//' -i client/Mac{,/cli}/CMakeLists.txt
-
-      # failing test(s)
-      ${lib.concatMapStringsSep "\n" (e: ''
-        substituteInPlace ${e.dir}/CMakeLists.txt \
-          --replace ${e.file} ""
-        rm ${e.dir}/${e.file}
-      '') disabledTests}
-
-      substituteInPlace "libfreerdp/freerdp.pc.in" \
-        --replace "Requires:" "Requires: @WINPR_PKG_CONFIG_FILENAME@"
-    ''
-    + lib.optionalString (pcsclite != null) ''
-      substituteInPlace "winpr/libwinpr/smartcard/smartcard_pcsc.c" \
-        --replace "libpcsclite.so" "${lib.getLib pcsclite}/lib/libpcsclite.so"
-    ''
-    + lib.optionalString nocaps ''
-      substituteInPlace "libfreerdp/locale/keyboard_xkbfile.c" \
-        --replace "RDP_SCANCODE_CAPSLOCK" "RDP_SCANCODE_LCONTROL"
-    '';
-
-  buildInputs =
-    [
-      cairo
-      cups
-      faad2
-      ffmpeg
-      glib
-      gst-plugins-base
-      gst-plugins-good
-      gstreamer
-      libX11
-      libXcursor
-      libXdamage
-      libXdmcp
-      libXext
-      libXi
-      libXinerama
-      libXrandr
-      libXrender
-      libXtst
-      libXv
-      libjpeg_turbo
-      libpulseaudio
-      libunwind
-      libusb1
-      libxkbcommon
-      libxkbfile
-      openh264
-      openssl
-      orc
-      pcre2
-      pcsclite
-      zlib
-    ]
-    ++ optionals stdenv.hostPlatform.isLinux [
-      alsa-lib
-      systemd
-      wayland
-    ]
-    ++ optionals stdenv.hostPlatform.isDarwin [
-      AudioToolbox
-      AVFoundation
-      Carbon
-      Cocoa
-      CoreMedia
-    ]
-    ++ optionals withUnfree [
-      faac
-    ];
-
-  nativeBuildInputs = [
-    cmake
-    libxslt
-    docbook-xsl-nons
-    pkg-config
-    wayland-scanner
-  ];
-
-  doCheck = true;
-
-  # https://github.com/FreeRDP/FreeRDP/issues/8526#issuecomment-1357134746
-  cmakeFlags =
-    [
-      "-Wno-dev"
-      "-DCMAKE_INSTALL_LIBDIR=lib"
-      "-DDOCBOOKXSL_DIR=${docbook-xsl-nons}/xml/xsl/docbook"
-    ]
-    ++ lib.mapAttrsToList (k: v: "-D${k}=${cmFlag v}") {
-      BUILD_TESTING = false; # false is recommended by upstream
-      WITH_CAIRO = (cairo != null);
-      WITH_CUPS = (cups != null);
-      WITH_FAAC = (withUnfree && faac != null);
-      WITH_FAAD2 = (faad2 != null);
-      WITH_JPEG = (libjpeg_turbo != null);
-      WITH_OPENH264 = (openh264 != null);
-      WITH_OSS = false;
-      WITH_MANPAGES = withManPages;
-      WITH_PCSC = (pcsclite != null);
-      WITH_PULSE = (libpulseaudio != null);
-      WITH_SERVER = buildServer;
-      WITH_VAAPI = false; # false is recommended by upstream
-      WITH_X11 = true;
-    };
-
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals stdenv.hostPlatform.isDarwin [
-      "-include AudioToolbox/AudioToolbox.h"
-    ]
-    ++ lib.optionals stdenv.cc.isClang [
-      "-Wno-error=incompatible-function-pointer-types"
-    ]
-  );
-
-  NIX_LDFLAGS = lib.optionals stdenv.hostPlatform.isDarwin [
-    "-framework AudioToolbox"
-  ];
-
-  meta = with lib; {
-    description = "Remote Desktop Protocol Client";
-    longDescription = ''
-      FreeRDP is a client-side implementation of the Remote Desktop Protocol (RDP)
-      following the Microsoft Open Specifications.
-    '';
-    homepage = "https://www.freerdp.com/";
-    changelog = "https://github.com/FreeRDP/FreeRDP/releases/tag/${src.rev}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ peterhoeg ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
new file mode 100644
index 000000000000..5c8de9b45f1c
--- /dev/null
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -0,0 +1,212 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  docbook-xsl-nons,
+  libxslt,
+  pkg-config,
+  alsa-lib,
+  faac,
+  faad2,
+  ffmpeg,
+  fuse3,
+  glib,
+  openh264,
+  openssl,
+  pcre2,
+  pkcs11helper,
+  uriparser,
+  zlib,
+  libX11,
+  libXcursor,
+  libXdamage,
+  libXdmcp,
+  libXext,
+  libXi,
+  libXinerama,
+  libXrandr,
+  libXrender,
+  libXtst,
+  libXv,
+  libxkbcommon,
+  libxkbfile,
+  wayland,
+  wayland-scanner,
+  icu,
+  libunwind,
+  orc,
+  cairo,
+  cjson,
+  libusb1,
+  libpulseaudio,
+  cups,
+  pcsclite,
+  SDL2,
+  SDL2_ttf,
+  SDL2_image,
+  systemd,
+  libjpeg_turbo,
+  libkrb5,
+  libopus,
+  buildServer ? true,
+  nocaps ? false,
+  withUnfree ? false,
+
+  # tries to compile and run generate_argument_docbook.c
+  withManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+
+  gnome-remote-desktop,
+  remmina,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "freerdp";
+  version = "3.14.0";
+
+  src = fetchFromGitHub {
+    owner = "FreeRDP";
+    repo = "FreeRDP";
+    rev = finalAttrs.version;
+    hash = "sha256-Dd7J0QpKNY0cbTldtKkXjBoAJUSCyDf9Pzoah+Ak9Vw=";
+  };
+
+  postPatch =
+    ''
+      export HOME=$TMP
+
+      # skip NIB file generation on darwin
+      substituteInPlace "client/Mac/CMakeLists.txt" "client/Mac/cli/CMakeLists.txt" \
+        --replace-fail "if(NOT IS_XCODE)" "if(FALSE)"
+
+      substituteInPlace "libfreerdp/freerdp.pc.in" \
+        --replace-fail "Requires:" "Requires: @WINPR_PKG_CONFIG_FILENAME@"
+
+      substituteInPlace client/SDL/SDL2/dialogs/{sdl_input.cpp,sdl_select.cpp,sdl_widget.cpp,sdl_widget.hpp} \
+        --replace-fail "<SDL_ttf.h>" "<SDL2/SDL_ttf.h>"
+    ''
+    + lib.optionalString (pcsclite != null) ''
+      substituteInPlace "winpr/libwinpr/smartcard/smartcard_pcsc.c" \
+        --replace-fail "libpcsclite.so" "${lib.getLib pcsclite}/lib/libpcsclite.so"
+    ''
+    + lib.optionalString nocaps ''
+      substituteInPlace "libfreerdp/locale/keyboard_xkbfile.c" \
+        --replace-fail "RDP_SCANCODE_CAPSLOCK" "RDP_SCANCODE_LCONTROL"
+    '';
+
+  nativeBuildInputs = [
+    cmake
+    libxslt
+    docbook-xsl-nons
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs =
+    [
+      cairo
+      cjson
+      cups
+      faad2
+      ffmpeg
+      glib
+      icu
+      libX11
+      libXcursor
+      libXdamage
+      libXdmcp
+      libXext
+      libXi
+      libXinerama
+      libXrandr
+      libXrender
+      libXtst
+      libXv
+      libjpeg_turbo
+      libkrb5
+      libopus
+      libpulseaudio
+      libunwind
+      libusb1
+      libxkbcommon
+      libxkbfile
+      openh264
+      openssl
+      orc
+      pcre2
+      pcsclite
+      pkcs11helper
+      SDL2
+      SDL2_ttf
+      SDL2_image
+      uriparser
+      zlib
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+      fuse3
+      systemd
+      wayland
+      wayland-scanner
+    ]
+    ++ lib.optionals withUnfree [
+      faac
+    ];
+
+  # https://github.com/FreeRDP/FreeRDP/issues/8526#issuecomment-1357134746
+  cmakeFlags =
+    [
+      "-Wno-dev"
+      (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+      (lib.cmakeFeature "DOCBOOKXSL_DIR" "${docbook-xsl-nons}/xml/xsl/docbook")
+    ]
+    ++ lib.mapAttrsToList lib.cmakeBool {
+      BUILD_TESTING = false; # false is recommended by upstream
+      WITH_CAIRO = cairo != null;
+      WITH_CUPS = cups != null;
+      WITH_FAAC = withUnfree && faac != null;
+      WITH_FAAD2 = faad2 != null;
+      WITH_FUSE = stdenv.hostPlatform.isLinux && fuse3 != null;
+      WITH_JPEG = libjpeg_turbo != null;
+      WITH_KRB5 = libkrb5 != null;
+      WITH_OPENH264 = openh264 != null;
+      WITH_OPUS = libopus != null;
+      WITH_OSS = false;
+      WITH_MANPAGES = withManPages;
+      WITH_PCSC = pcsclite != null;
+      WITH_PULSE = libpulseaudio != null;
+      WITH_SERVER = buildServer;
+      WITH_WEBVIEW = false; # avoid introducing webkit2gtk-4.0
+      WITH_VAAPI = false; # false is recommended by upstream
+      WITH_X11 = true;
+    }
+    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+      (lib.cmakeBool "SDL_USE_COMPILED_RESOURCES" false)
+    ];
+
+  env.NIX_CFLAGS_COMPILE = toString (
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      "-include AudioToolbox/AudioToolbox.h"
+    ]
+    ++ lib.optionals stdenv.cc.isClang [
+      "-Wno-error=incompatible-function-pointer-types"
+    ]
+  );
+
+  passthru.tests = {
+    inherit remmina;
+    inherit gnome-remote-desktop;
+  };
+
+  meta = with lib; {
+    description = "Remote Desktop Protocol Client";
+    longDescription = ''
+      FreeRDP is a client-side implementation of the Remote Desktop Protocol (RDP)
+      following the Microsoft Open Specifications.
+    '';
+    homepage = "https://www.freerdp.com/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ peterhoeg ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 993f441f0608..0c100dd9c451 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13179,18 +13179,7 @@ with pkgs;
 
   inherit (xorg) xlsfonts;
 
-  inherit
-    ({
-      freerdp = callPackage ../applications/networking/remote/freerdp {
-        inherit (darwin.apple_sdk.frameworks) AudioToolbox AVFoundation Carbon Cocoa CoreMedia;
-        inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-good;
-      };
-      freerdp3 = callPackage ../applications/networking/remote/freerdp/3.nix {};
-    })
-    freerdp
-    freerdp3
-    ;
-
+  freerdp3 = freerdp;
   freerdpUnstable = freerdp;
 
   gimp = callPackage ../applications/graphics/gimp {
