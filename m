From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kid3: migrate to by-name
Date: Sun, 13 Oct 2024 13:37:24 +0000
Message-ID: <348264.patch.9cdf75404de6@nixpkgs.nixlore.dev>
In-Reply-To: <348264@nixpkgs.nixlore.dev>
References: <348264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348264/commits/9cdf75404de6f498fe5ecb84a71f01647d2a700b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/kid3/default.nix | 142 -----------------------
 pkgs/by-name/ki/kid3/package.nix         | 142 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |   7 +-
 3 files changed, 145 insertions(+), 146 deletions(-)
 delete mode 100644 pkgs/applications/audio/kid3/default.nix
 create mode 100644 pkgs/by-name/ki/kid3/package.nix

diff --git a/pkgs/applications/audio/kid3/default.nix b/pkgs/applications/audio/kid3/default.nix
deleted file mode 100644
index 8403db5c9f3f..000000000000
--- a/pkgs/applications/audio/kid3/default.nix
+++ /dev/null
@@ -1,142 +0,0 @@
-{
-  lib,
-  chromaprint,
-  cmake,
-  docbook_xml_dtd_45,
-  docbook_xsl,
-  fetchurl,
-  ffmpeg,
-  flac,
-  id3lib,
-  kdePackages,
-  libogg,
-  libvorbis,
-  libxslt,
-  mp4v2,
-  pkg-config,
-  python3,
-  qt6,
-  readline,
-  stdenv,
-  taglib,
-  zlib,
-  # Boolean flags
-  withCLI ? true,
-  withKDE ? true,
-  withQt ? false,
-}:
-
-let
-  inherit (qt6)
-    qtbase
-    qtdeclarative
-    qtmultimedia
-    qttools
-    wrapQtAppsHook
-    ;
-
-  apps = lib.concatStringsSep ";" (
-    lib.optionals withCLI [ "CLI" ] ++ lib.optionals withKDE [ "KDE" ] ++ lib.optionals withQt [ "Qt" ]
-  );
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "kid3";
-  version = "3.9.5";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/kid3/${finalAttrs.version}/kid3-${finalAttrs.version}.tar.xz";
-    hash = "sha256-pCT+3eNcF247RDNEIqrUOEhBh3LaAgdR0A0IdOXOgUU=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    docbook_xml_dtd_45
-    docbook_xsl
-    pkg-config
-    python3
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs =
-    [
-      chromaprint
-      ffmpeg
-      flac
-      id3lib
-      libogg
-      libvorbis
-      libxslt
-      mp4v2
-      qtbase
-      qtdeclarative
-      qtmultimedia
-      readline
-      taglib
-      zlib
-    ]
-    ++ lib.optionals withKDE (
-      with kdePackages;
-      [
-        kconfig
-        kconfigwidgets
-        kcoreaddons
-        kio
-        kxmlgui
-        phonon
-      ]
-    );
-
-  cmakeFlags = [ (lib.cmakeFeature "WITH_APPS" apps) ];
-
-  env = {
-    DOCBOOKDIR = "${docbook_xsl}/xml/xsl/docbook/";
-    LANG = "C.UTF-8";
-    NIX_LDFLAGS = "-lm -lpthread";
-  };
-
-  meta = {
-    homepage = "https://kid3.kde.org/";
-    description = "Simple and powerful audio tag editor";
-    longDescription = ''
-      If you want to easily tag multiple MP3, Ogg/Vorbis, FLAC, MPC, MP4/AAC,
-      MP2, Opus, Speex, TrueAudio, WavPack, WMA, WAV and AIFF files (e.g. full
-      albums) without typing the same information again and again and have
-      control over both ID3v1 and ID3v2 tags, then Kid3 is the program you are
-      looking for.
-
-      With Kid3 you can:
-      - Edit ID3v1.1 tags;
-      - Edit all ID3v2.3 and ID3v2.4 frames;
-      - Convert between ID3v1.1, ID3v2.3 and ID3v2.4 tags
-      - Edit tags in MP3, Ogg/Vorbis, FLAC, MPC, MP4/AAC, MP2, Opus, Speex,
-        TrueAudio, WavPack, WMA, WAV, AIFF files and tracker modules (MOD, S3M,
-        IT, XM);
-      - Edit tags of multiple files, e.g. the artist, album, year and genre of
-        all files of an album typically have the same values and can be set
-        together;
-      - Generate tags from filenames;
-      - Generate tags from the contents of tag fields;
-      - Generate filenames from tags;
-      - Rename and create directories from tags;
-      - Generate playlist files;
-      - Automatically convert upper and lower case and replace strings;
-      - Import from gnudb.org, TrackType.org, MusicBrainz, Discogs, Amazon and
-        other sources of album data;
-      - Export tags as CSV, HTML, playlists, Kover XML and in other formats;
-      - Edit synchronized lyrics and event timing codes, import and export
-        LRC files.
-    '';
-    license = lib.licenses.lgpl2Plus;
-    mainProgram =
-      if withQt then
-        "kid3-qt"
-      else if withKDE then
-        "kid3"
-      else
-        "kid3-cli";
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/ki/kid3/package.nix b/pkgs/by-name/ki/kid3/package.nix
new file mode 100644
index 000000000000..8403db5c9f3f
--- /dev/null
+++ b/pkgs/by-name/ki/kid3/package.nix
@@ -0,0 +1,142 @@
+{
+  lib,
+  chromaprint,
+  cmake,
+  docbook_xml_dtd_45,
+  docbook_xsl,
+  fetchurl,
+  ffmpeg,
+  flac,
+  id3lib,
+  kdePackages,
+  libogg,
+  libvorbis,
+  libxslt,
+  mp4v2,
+  pkg-config,
+  python3,
+  qt6,
+  readline,
+  stdenv,
+  taglib,
+  zlib,
+  # Boolean flags
+  withCLI ? true,
+  withKDE ? true,
+  withQt ? false,
+}:
+
+let
+  inherit (qt6)
+    qtbase
+    qtdeclarative
+    qtmultimedia
+    qttools
+    wrapQtAppsHook
+    ;
+
+  apps = lib.concatStringsSep ";" (
+    lib.optionals withCLI [ "CLI" ] ++ lib.optionals withKDE [ "KDE" ] ++ lib.optionals withQt [ "Qt" ]
+  );
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kid3";
+  version = "3.9.5";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/kid3/${finalAttrs.version}/kid3-${finalAttrs.version}.tar.xz";
+    hash = "sha256-pCT+3eNcF247RDNEIqrUOEhBh3LaAgdR0A0IdOXOgUU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    docbook_xml_dtd_45
+    docbook_xsl
+    pkg-config
+    python3
+    qttools
+    wrapQtAppsHook
+  ];
+
+  buildInputs =
+    [
+      chromaprint
+      ffmpeg
+      flac
+      id3lib
+      libogg
+      libvorbis
+      libxslt
+      mp4v2
+      qtbase
+      qtdeclarative
+      qtmultimedia
+      readline
+      taglib
+      zlib
+    ]
+    ++ lib.optionals withKDE (
+      with kdePackages;
+      [
+        kconfig
+        kconfigwidgets
+        kcoreaddons
+        kio
+        kxmlgui
+        phonon
+      ]
+    );
+
+  cmakeFlags = [ (lib.cmakeFeature "WITH_APPS" apps) ];
+
+  env = {
+    DOCBOOKDIR = "${docbook_xsl}/xml/xsl/docbook/";
+    LANG = "C.UTF-8";
+    NIX_LDFLAGS = "-lm -lpthread";
+  };
+
+  meta = {
+    homepage = "https://kid3.kde.org/";
+    description = "Simple and powerful audio tag editor";
+    longDescription = ''
+      If you want to easily tag multiple MP3, Ogg/Vorbis, FLAC, MPC, MP4/AAC,
+      MP2, Opus, Speex, TrueAudio, WavPack, WMA, WAV and AIFF files (e.g. full
+      albums) without typing the same information again and again and have
+      control over both ID3v1 and ID3v2 tags, then Kid3 is the program you are
+      looking for.
+
+      With Kid3 you can:
+      - Edit ID3v1.1 tags;
+      - Edit all ID3v2.3 and ID3v2.4 frames;
+      - Convert between ID3v1.1, ID3v2.3 and ID3v2.4 tags
+      - Edit tags in MP3, Ogg/Vorbis, FLAC, MPC, MP4/AAC, MP2, Opus, Speex,
+        TrueAudio, WavPack, WMA, WAV, AIFF files and tracker modules (MOD, S3M,
+        IT, XM);
+      - Edit tags of multiple files, e.g. the artist, album, year and genre of
+        all files of an album typically have the same values and can be set
+        together;
+      - Generate tags from filenames;
+      - Generate tags from the contents of tag fields;
+      - Generate filenames from tags;
+      - Rename and create directories from tags;
+      - Generate playlist files;
+      - Automatically convert upper and lower case and replace strings;
+      - Import from gnudb.org, TrackType.org, MusicBrainz, Discogs, Amazon and
+        other sources of album data;
+      - Export tags as CSV, HTML, playlists, Kover XML and in other formats;
+      - Edit synchronized lyrics and event timing codes, import and export
+        LRC files.
+    '';
+    license = lib.licenses.lgpl2Plus;
+    mainProgram =
+      if withQt then
+        "kid3-qt"
+      else if withKDE then
+        "kid3"
+      else
+        "kid3-cli";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d139905f989..b9951f819511 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30397,10 +30397,9 @@ with pkgs;
 
   khard = callPackage ../applications/misc/khard { };
 
-  kid3-cli = callPackage ../applications/audio/kid3 { withCLI = true; withKDE = false; withQt = false; };
-  kid3-kde = callPackage ../applications/audio/kid3 { withCLI = true; withKDE = true; withQt = false; };
-  kid3-qt = callPackage ../applications/audio/kid3 { withCLI = true; withKDE = false; withQt = true; };
-  kid3 = kid3-kde;
+  kid3-cli = kid3.override { withCLI = true; withKDE = false; withQt = false; };
+  kid3-kde = kid3.override { withCLI = true; withKDE = true; withQt = false; };
+  kid3-qt = kid3.override { withCLI = true; withKDE = false; withQt = true; };
 
   kile = callPackage ../applications/editors/kile { };
 
