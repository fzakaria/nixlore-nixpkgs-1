From: "Emil Thorsoe" <jekarlson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] k3b: nixfmt
Date: Fri, 25 Oct 2024 05:51:07 +0000
Message-ID: <351083.patch.a4fe854b43d5@nixpkgs.nixlore.dev>
In-Reply-To: <351083@nixpkgs.nixlore.dev>
References: <351083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351083/commits/a4fe854b43d5fce3a62c0ff2eae26cb139da9fda
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/k3b.nix | 91 +++++++++++++++++++++++++++++------
 1 file changed, 75 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/kde/k3b.nix b/pkgs/applications/kde/k3b.nix
index 643c5e80b10f..ba103101ab1a 100644
--- a/pkgs/applications/kde/k3b.nix
+++ b/pkgs/applications/kde/k3b.nix
@@ -1,10 +1,40 @@
-{ mkDerivation, lib
-, extra-cmake-modules, kdoctools, makeWrapper, shared-mime-info
-, libkcddb, karchive, kcmutils, kfilemetadata, knewstuff, knotifyconfig, solid, kxmlgui
-, flac, lame, libmad, libmpcdec, libvorbis
-, libsamplerate, libsndfile, taglib
-, cdparanoia, cdrdao, cdrtools, dvdplusrwtools, libburn, libdvdcss, libdvdread, vcdimager
-, ffmpeg, libmusicbrainz3, normalize, sox, transcode, kinit
+{
+  mkDerivation,
+  lib,
+  extra-cmake-modules,
+  kdoctools,
+  makeWrapper,
+  shared-mime-info,
+  libkcddb,
+  karchive,
+  kcmutils,
+  kfilemetadata,
+  knewstuff,
+  knotifyconfig,
+  solid,
+  kxmlgui,
+  flac,
+  lame,
+  libmad,
+  libmpcdec,
+  libvorbis,
+  libsamplerate,
+  libsndfile,
+  taglib,
+  cdparanoia,
+  cdrdao,
+  cdrtools,
+  dvdplusrwtools,
+  libburn,
+  libdvdcss,
+  libdvdread,
+  vcdimager,
+  ffmpeg,
+  libmusicbrainz3,
+  normalize,
+  sox,
+  transcode,
+  kinit,
 }:
 
 mkDerivation {
@@ -17,30 +47,59 @@ mkDerivation {
     maintainers = with maintainers; [ sander ];
     platforms = platforms.linux;
   };
-  nativeBuildInputs = [ extra-cmake-modules kdoctools makeWrapper ];
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdoctools
+    makeWrapper
+  ];
   buildInputs = [
     # kde
-    libkcddb karchive kcmutils kfilemetadata knewstuff knotifyconfig solid kxmlgui
+    libkcddb
+    karchive
+    kcmutils
+    kfilemetadata
+    knewstuff
+    knotifyconfig
+    solid
+    kxmlgui
     # formats
-    flac lame libmad libmpcdec libvorbis
+    flac
+    lame
+    libmad
+    libmpcdec
+    libvorbis
     # sound utilities
-    libsamplerate libsndfile taglib
+    libsamplerate
+    libsndfile
+    taglib
     # cd/dvd
-    cdparanoia libdvdcss libdvdread
+    cdparanoia
+    libdvdcss
+    libdvdread
     # others
-    ffmpeg libmusicbrainz3 shared-mime-info
+    ffmpeg
+    libmusicbrainz3
+    shared-mime-info
   ];
   propagatedUserEnvPkgs = [ (lib.getBin kinit) ];
   postFixup =
     let
       binPath = lib.makeBinPath [
-        cdrdao cdrtools dvdplusrwtools libburn normalize sox transcode
-        vcdimager flac
+        cdrdao
+        cdrtools
+        dvdplusrwtools
+        libburn
+        normalize
+        sox
+        transcode
+        vcdimager
+        flac
       ];
       libraryPath = lib.makeLibraryPath [
         cdparanoia
       ];
-    in ''
+    in
+    ''
       wrapProgram "$out/bin/k3b"     \
         --prefix PATH : "${binPath}" \
         --prefix LD_LIBRARY_PATH : ${libraryPath}
