From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qmmp: move to pkgs/by-name
Date: Fri, 09 May 2025 15:19:37 +0000
Message-ID: <405617.patch.d3c39128dc98@nixpkgs.nixlore.dev>
In-Reply-To: <405617@nixpkgs.nixlore.dev>
References: <405617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405617/commits/d3c39128dc984e276a03dc805515f55791e2db91
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do the necessary adaptation to be compatible with pkgs/by-name, by
taking top-level qt6 as input instead of the individual qt modules
(qtbase, ...), which were previously explicitly taken from qt6Packages.

No rebuild.
---
 pkgs/applications/audio/qmmp/default.nix | 121 -----------------------
 pkgs/by-name/qm/qmmp/package.nix         | 118 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |   2 -
 3 files changed, 118 insertions(+), 123 deletions(-)
 delete mode 100644 pkgs/applications/audio/qmmp/default.nix
 create mode 100644 pkgs/by-name/qm/qmmp/package.nix

diff --git a/pkgs/applications/audio/qmmp/default.nix b/pkgs/applications/audio/qmmp/default.nix
deleted file mode 100644
index 609ed4837a8d..000000000000
--- a/pkgs/applications/audio/qmmp/default.nix
+++ /dev/null
@@ -1,121 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  pkg-config,
-  qtbase,
-  qttools,
-  qtmultimedia,
-  wrapQtAppsHook,
-  # transports
-  curl,
-  libmms,
-  # input plugins
-  libmad,
-  taglib,
-  libvorbis,
-  libogg,
-  flac,
-  libmpcdec,
-  libmodplug,
-  libsndfile,
-  libcdio,
-  cdparanoia,
-  libcddb,
-  faad2,
-  ffmpeg,
-  wildmidi,
-  libbs2b,
-  game-music-emu,
-  libarchive,
-  opusfile,
-  soxr,
-  wavpack,
-  libxmp,
-  libsidplayfp,
-  # output plugins
-  alsa-lib,
-  libpulseaudio,
-  pipewire,
-  libjack2,
-  # effect plugins
-  libsamplerate,
-}:
-
-# Additional plugins that can be added:
-#  ProjectM visualization plugin
-
-# To make MIDI work we must tell Qmmp what instrument configuration to use (and
-# this can unfortunately not be set at configure time):
-# Go to settings (ctrl-p), navigate to the WildMidi plugin and click on
-# Preferences. In the instrument configuration field, type the path to
-# /nix/store/*wildmidi*/etc/wildmidi.cfg (or your own custom cfg file).
-
-# Qmmp installs working .desktop file(s) all by itself, so we don't need to
-# handle that.
-
-stdenv.mkDerivation rec {
-  pname = "qmmp";
-  version = "2.2.5";
-
-  src = fetchurl {
-    url = "https://qmmp.ylsoftware.com/files/qmmp/2.2/${pname}-${version}.tar.bz2";
-    hash = "sha256-WCEfMnrDhau8fXXmpdjdZLzbXMDxEZMp8pJ9FjEJfhg=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    # basic requirements
-    qtbase
-    qttools
-    qtmultimedia
-    # transports
-    curl
-    libmms
-    # input plugins
-    libmad
-    taglib
-    libvorbis
-    libogg
-    flac
-    libmpcdec
-    libmodplug
-    libsndfile
-    libcdio
-    cdparanoia
-    libcddb
-    faad2
-    ffmpeg
-    wildmidi
-    libbs2b
-    game-music-emu
-    libarchive
-    opusfile
-    soxr
-    wavpack
-    libxmp
-    libsidplayfp
-    # output plugins
-    alsa-lib
-    libpulseaudio
-    pipewire
-    libjack2
-    # effect plugins
-    libsamplerate
-  ];
-
-  meta = with lib; {
-    description = "Qt-based audio player that looks like Winamp";
-    mainProgram = "qmmp";
-    homepage = "https://qmmp.ylsoftware.com/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.bjornfor ];
-  };
-}
diff --git a/pkgs/by-name/qm/qmmp/package.nix b/pkgs/by-name/qm/qmmp/package.nix
new file mode 100644
index 000000000000..afe7406a6a97
--- /dev/null
+++ b/pkgs/by-name/qm/qmmp/package.nix
@@ -0,0 +1,118 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  pkg-config,
+  qt6,
+  # transports
+  curl,
+  libmms,
+  # input plugins
+  libmad,
+  taglib,
+  libvorbis,
+  libogg,
+  flac,
+  libmpcdec,
+  libmodplug,
+  libsndfile,
+  libcdio,
+  cdparanoia,
+  libcddb,
+  faad2,
+  ffmpeg,
+  wildmidi,
+  libbs2b,
+  game-music-emu,
+  libarchive,
+  opusfile,
+  soxr,
+  wavpack,
+  libxmp,
+  libsidplayfp,
+  # output plugins
+  alsa-lib,
+  libpulseaudio,
+  pipewire,
+  libjack2,
+  # effect plugins
+  libsamplerate,
+}:
+
+# Additional plugins that can be added:
+#  ProjectM visualization plugin
+
+# To make MIDI work we must tell Qmmp what instrument configuration to use (and
+# this can unfortunately not be set at configure time):
+# Go to settings (ctrl-p), navigate to the WildMidi plugin and click on
+# Preferences. In the instrument configuration field, type the path to
+# /nix/store/*wildmidi*/etc/wildmidi.cfg (or your own custom cfg file).
+
+# Qmmp installs working .desktop file(s) all by itself, so we don't need to
+# handle that.
+
+stdenv.mkDerivation rec {
+  pname = "qmmp";
+  version = "2.2.5";
+
+  src = fetchurl {
+    url = "https://qmmp.ylsoftware.com/files/qmmp/2.2/${pname}-${version}.tar.bz2";
+    hash = "sha256-WCEfMnrDhau8fXXmpdjdZLzbXMDxEZMp8pJ9FjEJfhg=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    # basic requirements
+    qt6.qtbase
+    qt6.qttools
+    qt6.qtmultimedia
+    # transports
+    curl
+    libmms
+    # input plugins
+    libmad
+    taglib
+    libvorbis
+    libogg
+    flac
+    libmpcdec
+    libmodplug
+    libsndfile
+    libcdio
+    cdparanoia
+    libcddb
+    faad2
+    ffmpeg
+    wildmidi
+    libbs2b
+    game-music-emu
+    libarchive
+    opusfile
+    soxr
+    wavpack
+    libxmp
+    libsidplayfp
+    # output plugins
+    alsa-lib
+    libpulseaudio
+    pipewire
+    libjack2
+    # effect plugins
+    libsamplerate
+  ];
+
+  meta = with lib; {
+    description = "Qt-based audio player that looks like Winamp";
+    mainProgram = "qmmp";
+    homepage = "https://qmmp.ylsoftware.com/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.bjornfor ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 73cf4369dcba..20784cb476f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13818,8 +13818,6 @@ with pkgs;
 
   qmidinet = libsForQt5.callPackage ../applications/audio/qmidinet { };
 
-  qmmp = qt6Packages.callPackage ../applications/audio/qmmp { };
-
   qnotero = libsForQt5.callPackage ../applications/office/qnotero { };
 
   qpwgraph = qt6Packages.callPackage ../applications/audio/qpwgraph { };
