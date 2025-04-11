From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qmmp: move to by-name
Date: Fri, 11 Apr 2025 01:58:49 +0000
Message-ID: <397854.patch.9fdbfc71a8d6@nixpkgs.nixlore.dev>
In-Reply-To: <397854@nixpkgs.nixlore.dev>
References: <397854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397854/commits/9fdbfc71a8d6586cdcc4041d0bc45b12197292a7
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/qmmp/default.nix | 121 -----------------------
 pkgs/by-name/qm/qmmp/package.nix         | 121 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |   2 -
 3 files changed, 121 insertions(+), 123 deletions(-)
 delete mode 100644 pkgs/applications/audio/qmmp/default.nix
 create mode 100644 pkgs/by-name/qm/qmmp/package.nix

diff --git a/pkgs/applications/audio/qmmp/default.nix b/pkgs/applications/audio/qmmp/default.nix
deleted file mode 100644
index 407d44c785da..000000000000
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
-  version = "2.1.8";
-
-  src = fetchurl {
-    url = "https://qmmp.ylsoftware.com/files/qmmp/2.1/${pname}-${version}.tar.bz2";
-    hash = "sha256-hGphQ8epqym47C9doiSOQd3yc28XwV2UsNc7ivhaae4=";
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
index 000000000000..407d44c785da
--- /dev/null
+++ b/pkgs/by-name/qm/qmmp/package.nix
@@ -0,0 +1,121 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  pkg-config,
+  qtbase,
+  qttools,
+  qtmultimedia,
+  wrapQtAppsHook,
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
+  version = "2.1.8";
+
+  src = fetchurl {
+    url = "https://qmmp.ylsoftware.com/files/qmmp/2.1/${pname}-${version}.tar.bz2";
+    hash = "sha256-hGphQ8epqym47C9doiSOQd3yc28XwV2UsNc7ivhaae4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    # basic requirements
+    qtbase
+    qttools
+    qtmultimedia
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
index 8d35d3f0b7e8..622be90ecf29 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14500,8 +14500,6 @@ with pkgs;
 
   qmidinet = libsForQt5.callPackage ../applications/audio/qmidinet { };
 
-  qmmp = qt6Packages.callPackage ../applications/audio/qmmp { };
-
   qnotero = libsForQt5.callPackage ../applications/office/qnotero { };
 
   qpwgraph = qt6Packages.callPackage ../applications/audio/qpwgraph { };
