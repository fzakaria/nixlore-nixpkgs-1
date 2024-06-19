From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] qmplay2: migrate to by-name
Date: Wed, 19 Jun 2024 15:47:17 +0000
Message-ID: <321056.patch.8d69d7724413@nixpkgs.nixlore.dev>
In-Reply-To: <321056@nixpkgs.nixlore.dev>
References: <321056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321056/commits/8d69d772441358c0dcab782f241996dd8849107f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/qmplay2/default.nix | 90 ---------------------
 pkgs/by-name/qm/qmplay2/package.nix         | 90 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 90 insertions(+), 92 deletions(-)
 delete mode 100644 pkgs/applications/video/qmplay2/default.nix
 create mode 100644 pkgs/by-name/qm/qmplay2/package.nix

diff --git a/pkgs/applications/video/qmplay2/default.nix b/pkgs/applications/video/qmplay2/default.nix
deleted file mode 100644
index 5832ac7bf92e..000000000000
--- a/pkgs/applications/video/qmplay2/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  lib,
-  alsa-lib,
-  cmake,
-  fetchFromGitHub,
-  ffmpeg,
-  fribidi,
-  game-music-emu,
-  libXdmcp,
-  libXv,
-  libass,
-  libcddb,
-  libcdio,
-  libpulseaudio,
-  libsidplayfp,
-  libva,
-  libxcb,
-  pkg-config,
-  qt5,
-  stdenv,
-  taglib,
-  vulkan-headers,
-  vulkan-tools,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "qmplay2";
-  version = "24.04.07";
-
-  src = fetchFromGitHub {
-    owner = "zaps166";
-    repo = "QMPlay2";
-    rev = finalAttrs.version;
-    fetchSubmodules = true;
-    hash = "sha256-WIDGApvl+aaB3Vdv0sHY+FHWqzreWWd3/xOLV11YfxM=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ]
-  ++ [
-    qt5.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    alsa-lib
-    ffmpeg
-    fribidi
-    game-music-emu
-    libXdmcp
-    libXv
-    libass
-    libcddb
-    libcdio
-    libpulseaudio
-    libsidplayfp
-    libva
-    libxcb
-    taglib
-    vulkan-headers
-    vulkan-tools
-  ]
-  ++ [
-    qt5.qtbase
-    qt5.qttools
-  ];
-
-  # Because we think it is better to use only lowercase letters!
-  # But sometimes we come across case-insensitive filesystems...
-  postFixup = ''
-    [ -e $out/bin/qmplay2 ] || ln -s $out/bin/QMPlay2 $out/bin/qmplay2
-  '';
-
-  meta = {
-    homepage = "https://github.com/zaps166/QMPlay2/";
-    description = "Qt-based Multimedia player";
-    longDescription = ''
-      QMPlay2 is a video and audio player. It can play all formats supported by
-      FFmpeg, libmodplug (including J2B and SFX). It also supports Audio CD, raw
-      files, Rayman 2 music and chiptunes. It contains YouTube and MyFreeMP3
-      browser.
-    '';
-    changelog = "https://github.com/zaps166/QMPlay2/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.lgpl3Plus;
-    mainProgram = "qmplay2";
-    maintainers = with lib.maintainers; [ AndersonTorres kashw2 ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/qm/qmplay2/package.nix b/pkgs/by-name/qm/qmplay2/package.nix
new file mode 100644
index 000000000000..5832ac7bf92e
--- /dev/null
+++ b/pkgs/by-name/qm/qmplay2/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  alsa-lib,
+  cmake,
+  fetchFromGitHub,
+  ffmpeg,
+  fribidi,
+  game-music-emu,
+  libXdmcp,
+  libXv,
+  libass,
+  libcddb,
+  libcdio,
+  libpulseaudio,
+  libsidplayfp,
+  libva,
+  libxcb,
+  pkg-config,
+  qt5,
+  stdenv,
+  taglib,
+  vulkan-headers,
+  vulkan-tools,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qmplay2";
+  version = "24.04.07";
+
+  src = fetchFromGitHub {
+    owner = "zaps166";
+    repo = "QMPlay2";
+    rev = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-WIDGApvl+aaB3Vdv0sHY+FHWqzreWWd3/xOLV11YfxM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ]
+  ++ [
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    ffmpeg
+    fribidi
+    game-music-emu
+    libXdmcp
+    libXv
+    libass
+    libcddb
+    libcdio
+    libpulseaudio
+    libsidplayfp
+    libva
+    libxcb
+    taglib
+    vulkan-headers
+    vulkan-tools
+  ]
+  ++ [
+    qt5.qtbase
+    qt5.qttools
+  ];
+
+  # Because we think it is better to use only lowercase letters!
+  # But sometimes we come across case-insensitive filesystems...
+  postFixup = ''
+    [ -e $out/bin/qmplay2 ] || ln -s $out/bin/QMPlay2 $out/bin/qmplay2
+  '';
+
+  meta = {
+    homepage = "https://github.com/zaps166/QMPlay2/";
+    description = "Qt-based Multimedia player";
+    longDescription = ''
+      QMPlay2 is a video and audio player. It can play all formats supported by
+      FFmpeg, libmodplug (including J2B and SFX). It also supports Audio CD, raw
+      files, Rayman 2 music and chiptunes. It contains YouTube and MyFreeMP3
+      browser.
+    '';
+    changelog = "https://github.com/zaps166/QMPlay2/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.lgpl3Plus;
+    mainProgram = "qmplay2";
+    maintainers = with lib.maintainers; [ AndersonTorres kashw2 ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3e2a3bc2536..6f6a027b1077 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33407,8 +33407,6 @@ with pkgs;
 
   qmediathekview = libsForQt5.callPackage ../applications/video/qmediathekview { };
 
-  qmplay2 = callPackage ../applications/video/qmplay2 { };
-
   qmidiarp = callPackage ../applications/audio/qmidiarp { };
 
   qmidinet = libsForQt5.callPackage ../applications/audio/qmidinet { };
