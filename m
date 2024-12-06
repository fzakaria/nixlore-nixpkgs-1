From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rosegarden: move to pkgs/by-name
Date: Fri, 06 Dec 2024 14:18:07 +0000
Message-ID: <362427.patch.91fe162f6998@nixpkgs.nixlore.dev>
In-Reply-To: <362427@nixpkgs.nixlore.dev>
References: <362427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362427/commits/91fe162f69988fa51263a6e9f76dfb9d1f21af09
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/rosegarden/default.nix | 101 ------------------
 pkgs/by-name/ro/rosegarden/package.nix        |  99 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 99 insertions(+), 103 deletions(-)
 delete mode 100644 pkgs/applications/audio/rosegarden/default.nix
 create mode 100644 pkgs/by-name/ro/rosegarden/package.nix

diff --git a/pkgs/applications/audio/rosegarden/default.nix b/pkgs/applications/audio/rosegarden/default.nix
deleted file mode 100644
index 7e936b5a7d43..000000000000
--- a/pkgs/applications/audio/rosegarden/default.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  makedepend,
-  perl,
-  pkg-config,
-  qttools,
-  wrapQtAppsHook,
-  alsa-lib,
-  dssi,
-  fftwSinglePrec,
-  flac,
-  glib,
-  ladspaH,
-  ladspaPlugins,
-  libjack2,
-  liblo,
-  libmpg123,
-  libopus,
-  libsamplerate,
-  libsndfile,
-  libsysprof-capture,
-  libvorbis,
-  lilv,
-  lv2,
-  lirc,
-  lrdf,
-  libogg,
-  qtbase,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "rosegarden";
-  version = "24.12";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/rosegarden/${pname}-${version}.tar.xz";
-    sha256 = "sha256-fz9mE2sJrxS9mZjkreTWIE1Fiv0WlHiP1tyzqW6/Fcw=";
-  };
-
-  postPhase = ''
-    substituteInPlace src/CMakeLists.txt --replace svnheader svnversion
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    makedepend
-    perl
-    pkg-config
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    alsa-lib
-    dssi
-    fftwSinglePrec
-    flac
-    glib
-    ladspaH
-    ladspaPlugins
-    libjack2
-    liblo
-    libmpg123
-    libogg
-    libopus
-    libsamplerate
-    libsndfile
-    libsysprof-capture
-    libvorbis
-    lilv
-    lv2
-    lirc
-    lrdf
-    qtbase
-  ];
-
-  cmakeFlags = [
-    "-DLILV_INCLUDE_DIR=${lilv.dev}/include/lilv-0"
-  ];
-
-  meta = with lib; {
-    homepage = "https://www.rosegardenmusic.com/";
-    description = "Music composition and editing environment";
-    mainProgram = "rosegarden";
-    longDescription = ''
-      Rosegarden is a music composition and editing environment based around
-      a MIDI sequencer that features a rich understanding of music notation
-      and includes basic support for digital audio.
-
-      Rosegarden is an easy-to-learn, attractive application that runs on Linux,
-      ideal for composers, musicians, music students, and small studio or home
-      recording environments.
-    '';
-    maintainers = with maintainers; [ lebastr ];
-    license = licenses.lgpl2Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/ro/rosegarden/package.nix b/pkgs/by-name/ro/rosegarden/package.nix
new file mode 100644
index 000000000000..9acf3eec527d
--- /dev/null
+++ b/pkgs/by-name/ro/rosegarden/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  makedepend,
+  perl,
+  pkg-config,
+  qt5,
+  alsa-lib,
+  dssi,
+  fftwSinglePrec,
+  flac,
+  glib,
+  ladspaH,
+  ladspaPlugins,
+  libjack2,
+  liblo,
+  libmpg123,
+  libopus,
+  libsamplerate,
+  libsndfile,
+  libsysprof-capture,
+  libvorbis,
+  lilv,
+  lv2,
+  lirc,
+  lrdf,
+  libogg,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rosegarden";
+  version = "24.12";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/rosegarden/${pname}-${version}.tar.xz";
+    sha256 = "sha256-fz9mE2sJrxS9mZjkreTWIE1Fiv0WlHiP1tyzqW6/Fcw=";
+  };
+
+  postPhase = ''
+    substituteInPlace src/CMakeLists.txt --replace svnheader svnversion
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    makedepend
+    perl
+    pkg-config
+    qt5.qttools
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    dssi
+    fftwSinglePrec
+    flac
+    glib
+    ladspaH
+    ladspaPlugins
+    libjack2
+    liblo
+    libmpg123
+    libogg
+    libopus
+    libsamplerate
+    libsndfile
+    libsysprof-capture
+    libvorbis
+    lilv
+    lv2
+    lirc
+    lrdf
+    qt5.qtbase
+  ];
+
+  cmakeFlags = [
+    "-DLILV_INCLUDE_DIR=${lilv.dev}/include/lilv-0"
+  ];
+
+  meta = with lib; {
+    homepage = "https://www.rosegardenmusic.com/";
+    description = "Music composition and editing environment";
+    mainProgram = "rosegarden";
+    longDescription = ''
+      Rosegarden is a music composition and editing environment based around
+      a MIDI sequencer that features a rich understanding of music notation
+      and includes basic support for digital audio.
+
+      Rosegarden is an easy-to-learn, attractive application that runs on Linux,
+      ideal for composers, musicians, music students, and small studio or home
+      recording environments.
+    '';
+    maintainers = with maintainers; [ lebastr ];
+    license = licenses.lgpl2Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb418e73c0b0..1ab2f3957255 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5107,8 +5107,6 @@ with pkgs;
     inherit (darwin.apple_sdk_11_0.libs) simd;
   };
 
-  rosegarden = libsForQt5.callPackage ../applications/audio/rosegarden { };
-
   rosenpass = callPackage ../tools/networking/rosenpass  { };
 
   rosenpass-tools = callPackage ../tools/networking/rosenpass/tools.nix  { };
