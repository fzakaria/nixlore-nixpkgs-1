From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtractor: 0.9.25 -> 0.9.38
Date: Wed, 24 Jan 2024 00:09:06 +0000
Message-ID: <283350.patch.fbad97cf0c22@nixpkgs.nixlore.dev>
In-Reply-To: <283350@nixpkgs.nixlore.dev>
References: <283350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283350/commits/fbad97cf0c220a9429e6fadab97f041bcde851b7
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/qtractor/default.nix | 79 -------------------
 pkgs/by-name/qt/qtractor/package.nix         | 81 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 81 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/applications/audio/qtractor/default.nix
 create mode 100644 pkgs/by-name/qt/qtractor/package.nix

diff --git a/pkgs/applications/audio/qtractor/default.nix b/pkgs/applications/audio/qtractor/default.nix
deleted file mode 100644
index 71d628d322e4..000000000000
--- a/pkgs/applications/audio/qtractor/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{ alsa-lib
-, aubio
-, cmake
-, dssi
-, fetchurl
-, flac
-, libjack2
-, ladspaH
-, ladspaPlugins
-, liblo
-, libmad
-, libsamplerate
-, libsndfile
-, libtool
-, libvorbis
-, lilv
-, lv2
-, mkDerivation
-, opusfile
-, pkg-config
-, qttools
-, qtbase
-, rubberband
-, serd
-, sord
-, sratom
-, lib
-, suil
-}:
-
-mkDerivation rec {
-  pname = "qtractor";
-  version = "0.9.25";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-cKXHH7rugTJ5D7MDJmr/fX6p209wyGMQvSLbv5T0KXU=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    libtool
-    pkg-config
-    qttools
-  ];
-
-  buildInputs = [
-    alsa-lib
-    aubio
-    dssi
-    flac
-    libjack2
-    ladspaH
-    ladspaPlugins
-    liblo
-    libmad
-    libsamplerate
-    libsndfile
-    libtool
-    libvorbis
-    lilv
-    lv2
-    opusfile
-    qtbase
-    rubberband
-    serd
-    sord
-    sratom
-    suil
-  ];
-
-  meta = with lib; {
-    description = "Audio/MIDI multi-track sequencer";
-    homepage = "https://qtractor.sourceforge.io";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ goibhniu ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/qt/qtractor/package.nix b/pkgs/by-name/qt/qtractor/package.nix
new file mode 100644
index 000000000000..a19e84467f8d
--- /dev/null
+++ b/pkgs/by-name/qt/qtractor/package.nix
@@ -0,0 +1,81 @@
+{ lib
+, alsa-lib
+, aubio
+, cmake
+, dssi
+, fetchurl
+, flac
+, libjack2
+, ladspaH
+, ladspaPlugins
+, liblo
+, libmad
+, libsamplerate
+, libsndfile
+, libtool
+, libvorbis
+, lilv
+, lv2
+, opusfile
+, pkg-config
+, qt6
+, rubberband
+, serd
+, stdenv
+, sord
+, sratom
+, suil
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qtractor";
+  version = "0.9.38";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/qtractor/qtractor-${version}.tar.gz";
+    hash = "sha256-aAUOz9gztk9ynQYRq+mniUk++rM6Rdne9U1QM7jKPcU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    libtool
+    pkg-config
+    qt6.qttools
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    aubio
+    dssi
+    flac
+    libjack2
+    ladspaH
+    ladspaPlugins
+    liblo
+    libmad
+    libsamplerate
+    libsndfile
+    libtool
+    libvorbis
+    lilv
+    lv2
+    opusfile
+    qt6.qtbase
+    qt6.qtsvg
+    rubberband
+    serd
+    sord
+    sratom
+    suil
+  ];
+
+  meta = with lib; {
+    description = "Audio/MIDI multi-track sequencer";
+    homepage = "https://qtractor.sourceforge.io";
+    license = licenses.gpl2Plus;
+    mainProgram = "qtractor";
+    maintainers = with maintainers; [ goibhniu ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79239e00c3e1..37ddfdf154b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34875,8 +34875,6 @@ with pkgs;
 
   qtpass = libsForQt5.callPackage ../applications/misc/qtpass { };
 
-  qtractor = libsForQt5.callPackage ../applications/audio/qtractor { };
-
   quantomatic = callPackage ../applications/science/physics/quantomatic { };
 
   quassel = libsForQt5.callPackage ../applications/networking/irc/quassel {
