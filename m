From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdrangel: migrate to by-name and self-contain callpackage.
Date: Sat, 12 Jul 2025 16:24:51 +0000
Message-ID: <424633.patch.05878506d124@nixpkgs.nixlore.dev>
In-Reply-To: <424633@nixpkgs.nixlore.dev>
References: <424633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424633/commits/05878506d1246c5eab83168f21c00e0ce004323e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/sdrangel/default.nix | 151 -------------------
 pkgs/by-name/sd/sdrangel/package.nix         | 140 +++++++++++++++++
 pkgs/top-level/all-packages.nix              |   2 -
 3 files changed, 140 insertions(+), 153 deletions(-)
 delete mode 100644 pkgs/applications/radio/sdrangel/default.nix
 create mode 100644 pkgs/by-name/sd/sdrangel/package.nix

diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
deleted file mode 100644
index aad4b36ed8ad..000000000000
--- a/pkgs/applications/radio/sdrangel/default.nix
+++ /dev/null
@@ -1,151 +0,0 @@
-{
-  lib,
-  stdenv,
-  airspy,
-  airspyhf,
-  apple-sdk_12,
-  aptdec,
-  boost,
-  cm256cc,
-  cmake,
-  codec2,
-  dab_lib,
-  dsdcc,
-  faad2,
-  fetchFromGitHub,
-  fetchpatch,
-  fftwFloat,
-  flac,
-  glew,
-  hackrf,
-  hidapi,
-  ffmpeg,
-  libiio,
-  libopus,
-  libpulseaudio,
-  libusb1,
-  limesuite,
-  libbladeRF,
-  mbelib,
-  ninja,
-  opencv4,
-  pkg-config,
-  qt5compat,
-  qtcharts,
-  qtdeclarative,
-  qtlocation,
-  qtmultimedia,
-  qtscxml,
-  qtserialport,
-  qtspeech,
-  qttools,
-  qtwayland,
-  qtwebsockets,
-  qtwebengine,
-  rtl-sdr,
-  serialdv,
-  sdrplay,
-  sgp4,
-  soapysdr-with-plugins,
-  uhd,
-  wrapQtAppsHook,
-  zlib,
-  withSDRplay ? false,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sdrangel";
-  version = "7.22.6";
-
-  src = fetchFromGitHub {
-    owner = "f4exb";
-    repo = "sdrangel";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-ymDKHGJNoCOMa1zzFvjTzFa34wP1+iKSfJZZi7Sk/GM=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs =
-    [
-      airspy
-      airspyhf
-      aptdec
-      boost
-      cm256cc
-      codec2
-      dab_lib
-      dsdcc
-      faad2
-      ffmpeg
-      fftwFloat
-      flac
-      glew
-      hackrf
-      hidapi
-      libbladeRF
-      libiio
-      libopus
-      libpulseaudio
-      libusb1
-      limesuite
-      mbelib
-      opencv4
-      qt5compat
-      qtcharts
-      qtdeclarative
-      qtlocation
-      qtmultimedia
-      qtscxml
-      qtserialport
-      qtspeech
-      qttools
-      qtwebsockets
-      qtwebengine
-      rtl-sdr
-      serialdv
-      sgp4
-      soapysdr-with-plugins
-      uhd
-      zlib
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ qtwayland ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_12 ]
-    ++ lib.optionals withSDRplay [ sdrplay ];
-
-  patches = [
-    # https://github.com/f4exb/sdrangel/pull/2439
-    (fetchpatch {
-      url = "https://github.com/f4exb/sdrangel/commit/60869b74f96b26e8a173f3f215c2badeaef9a136.patch";
-      hash = "sha256-Lq9pyissNmLYavLCISga0EWbRwisGnKiz6UYhzxJatc=";
-    })
-  ];
-
-  cmakeFlags = [
-    "-DAPT_DIR=${aptdec}"
-    "-DDAB_DIR=${dab_lib}"
-    "-DSGP4_DIR=${sgp4}"
-    "-DSOAPYSDR_DIR=${soapysdr-with-plugins}"
-    "-Wno-dev"
-    "-DENABLE_QT6=ON"
-  ];
-
-  meta = {
-    description = "Software defined radio (SDR) software";
-    homepage = "https://github.com/f4exb/sdrangel";
-    license = lib.licenses.gpl3Plus;
-    longDescription = ''
-      SDRangel is an Open Source Qt6 / OpenGL 3.0+ SDR and signal analyzer frontend to various hardware.
-    '';
-    maintainers = with lib.maintainers; [
-      alkeryn
-      Tungsten842
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/sd/sdrangel/package.nix b/pkgs/by-name/sd/sdrangel/package.nix
new file mode 100644
index 000000000000..5e157e279093
--- /dev/null
+++ b/pkgs/by-name/sd/sdrangel/package.nix
@@ -0,0 +1,140 @@
+{
+  lib,
+  stdenv,
+  airspy,
+  airspyhf,
+  apple-sdk_12,
+  aptdec,
+  boost,
+  cm256cc,
+  cmake,
+  codec2,
+  dab_lib,
+  dsdcc,
+  faad2,
+  fetchFromGitHub,
+  fetchpatch,
+  fftwFloat,
+  flac,
+  glew,
+  hackrf,
+  hidapi,
+  ffmpeg,
+  libiio,
+  libopus,
+  libpulseaudio,
+  libusb1,
+  limesuite,
+  libbladeRF,
+  mbelib,
+  ninja,
+  opencv4,
+  pkg-config,
+  qt6,
+  qt6Packages,
+  rtl-sdr,
+  serialdv,
+  sdrplay,
+  sgp4,
+  soapysdr-with-plugins,
+  uhd,
+  zlib,
+  withSDRplay ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sdrangel";
+  version = "7.22.6";
+
+  src = fetchFromGitHub {
+    owner = "f4exb";
+    repo = "sdrangel";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ymDKHGJNoCOMa1zzFvjTzFa34wP1+iKSfJZZi7Sk/GM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs =
+    [
+      airspy
+      airspyhf
+      aptdec
+      boost
+      cm256cc
+      codec2
+      dab_lib
+      dsdcc
+      faad2
+      ffmpeg
+      fftwFloat
+      flac
+      glew
+      hackrf
+      hidapi
+      libbladeRF
+      libiio
+      libopus
+      libpulseaudio
+      libusb1
+      limesuite
+      mbelib
+      opencv4
+      qt6Packages.qt5compat
+      qt6Packages.qtcharts
+      qt6Packages.qtdeclarative
+      qt6Packages.qtlocation
+      qt6Packages.qtmultimedia
+      qt6Packages.qtscxml
+      qt6Packages.qtserialport
+      qt6Packages.qtspeech
+      qt6Packages.qttools
+      qt6Packages.qtwebsockets
+      qt6Packages.qtwebengine
+      rtl-sdr
+      serialdv
+      sgp4
+      soapysdr-with-plugins
+      uhd
+      zlib
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ qt6Packages.qtwayland ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_12 ]
+    ++ lib.optionals withSDRplay [ sdrplay ];
+
+  patches = [
+    # https://github.com/f4exb/sdrangel/pull/2439
+    (fetchpatch {
+      url = "https://github.com/f4exb/sdrangel/commit/60869b74f96b26e8a173f3f215c2badeaef9a136.patch";
+      hash = "sha256-Lq9pyissNmLYavLCISga0EWbRwisGnKiz6UYhzxJatc=";
+    })
+  ];
+
+  cmakeFlags = [
+    "-DAPT_DIR=${aptdec}"
+    "-DDAB_DIR=${dab_lib}"
+    "-DSGP4_DIR=${sgp4}"
+    "-DSOAPYSDR_DIR=${soapysdr-with-plugins}"
+    "-Wno-dev"
+    "-DENABLE_QT6=ON"
+  ];
+
+  meta = {
+    description = "Software defined radio (SDR) software";
+    homepage = "https://github.com/f4exb/sdrangel";
+    license = lib.licenses.gpl3Plus;
+    longDescription = ''
+      SDRangel is an Open Source Qt6 / OpenGL 3.0+ SDR and signal analyzer frontend to various hardware.
+    '';
+    maintainers = with lib.maintainers; [
+      alkeryn
+      Tungsten842
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1cc2650e9c0..dc4c939e486e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11238,8 +11238,6 @@ with pkgs;
 
   sddm-sugar-dark = libsForQt5.callPackage ../data/themes/sddm-sugar-dark { };
 
-  sdrangel = qt6Packages.callPackage ../applications/radio/sdrangel { };
-
   sgx-sdk = callPackage ../os-specific/linux/sgx/sdk { };
 
   sgx-psw = callPackage ../os-specific/linux/sgx/psw {
