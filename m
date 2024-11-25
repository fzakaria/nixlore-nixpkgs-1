From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] bitwig-studio: Switch to fetchdeb
Date: Mon, 25 Nov 2024 23:30:12 +0000
Message-ID: <359152.patch.ffb719682072@nixpkgs.nixlore.dev>
In-Reply-To: <359152@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152/commits/ffb719682072512e35ef025a0585869e7bd36e14
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/bitwig-studio/bitwig-studio3.nix            | 11 +++--------
 .../audio/bitwig-studio/bitwig-studio4.nix            | 11 +++--------
 .../audio/bitwig-studio/bitwig-studio5.nix            | 11 +++--------
 3 files changed, 9 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
index e1bb11e8eabe..3443e1fde3a7 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, alsa-lib, cairo, dpkg, freetype
+{ stdenv, fetchdeb, alsa-lib, cairo, dpkg, freetype
 , gdk-pixbuf, glib, gtk3, lib, xorg
 , libglvnd, libjack2, ffmpeg
 , libxkbcommon, xdg-utils, zlib, pulseaudio
@@ -8,18 +8,13 @@ stdenv.mkDerivation rec {
   pname = "bitwig-studio";
   version = "3.3.11";
 
-  src = fetchurl {
+  src = fetchdeb {
     url = "https://downloads.bitwig.com/stable/${version}/${pname}-${version}.deb";
-    sha256 = "sha256-cF8gVPjM0KUcKOW09uFccp4/lzbUmZcBkVOwr/A/8Yw=";
+    hash = "sha256-MilqXb3v/bKbjUamv1TfPT+2qwQyP3xLekz0vQTIb+s=";
   };
 
   nativeBuildInputs = [ dpkg makeWrapper wrapGAppsHook3 ];
 
-  unpackCmd = ''
-    mkdir -p root
-    dpkg-deb -x $curSrc root
-  '';
-
   dontBuild = true;
   dontWrapGApps = true; # we only want $gappsWrapperArgs here
 
diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
index 1c94371b2b48..09d523bc4ec8 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
@@ -1,5 +1,5 @@
 { stdenv
-, fetchurl
+, fetchdeb
 , alsa-lib
 , cairo
 , dpkg
@@ -26,18 +26,13 @@ stdenv.mkDerivation rec {
   pname = "bitwig-studio";
   version = "4.4.10";
 
-  src = fetchurl {
+  src = fetchdeb {
     url = "https://downloads.bitwig.com/stable/${version}/${pname}-${version}.deb";
-    sha256 = "sha256-gtQ1mhXk0AqGidZk5TCzSR58pD1JJoELMBmELtqyb4U=";
+    hash = "sha256-TF9Cdn85mMlp7rwQrWx/BwEi1F0+4keNCZoHahZCXwk=";
   };
 
   nativeBuildInputs = [ dpkg makeWrapper wrapGAppsHook3 ];
 
-  unpackCmd = ''
-    mkdir -p root
-    dpkg-deb -x $curSrc root
-  '';
-
   dontBuild = true;
   dontWrapGApps = true; # we only want $gappsWrapperArgs here
 
diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
index eeb2fffe8f38..98fb0b75243d 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
@@ -1,5 +1,5 @@
 { stdenv
-, fetchurl
+, fetchdeb
 , alsa-lib
 , atk
 , cairo
@@ -31,18 +31,13 @@ stdenv.mkDerivation rec {
   pname = "bitwig-studio";
   version = "5.2.5";
 
-  src = fetchurl {
+  src = fetchdeb {
     url = "https://www.bitwig.com/dl/Bitwig%20Studio/${version}/installer_linux/";
-    hash = "sha256-x6Uw6o+a3nArMm1Ev5ytGtLDGQ3r872WqlC022zT8Hk=";
+    hash = "sha256-zdQydw4TjlYV0XhiVIImU89UUzsy/62nAzg8whs1RkU=";
   };
 
   nativeBuildInputs = [ dpkg makeWrapper wrapGAppsHook3 ];
 
-  unpackCmd = ''
-    mkdir -p root
-    dpkg-deb -x $curSrc root
-  '';
-
   dontBuild = true;
   dontWrapGApps = true; # we only want $gappsWrapperArgs here
 
