From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tvheadend: 4.2.8 -> 4.3-unstable-2024-08-04
Date: Sun, 04 Aug 2024 14:48:09 +0000
Message-ID: <332259.patch.d070f93c023f@nixpkgs.nixlore.dev>
In-Reply-To: <332259@nixpkgs.nixlore.dev>
References: <332259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332259/commits/d070f93c023f6b7727c197f895561a06e0fb36cc
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes fixes for FFmpeg 7 and compiler warnings. Per their site:

> The latest 'stable' release (v4.2.8) was released in January 2019
> and is now showing its age. As there are no plans for another v4.2
> maintenance release and there is no direct upgrade path from v4.2
> to v4.3/v4.4 we recommend all new installs use the current v4.3
> 'development' releases. These have been in a reliable state for
> several years and will soon become the new v4.4 stable release (eta
> in Q1/2024).

It’s not Q1 2024 any more, but let’s take their word for it and
drop another FFmpeg 4 pin. RPM Fusion, Gentoo, and OpenWrt all ship
the v4.3 development release.
---
 pkgs/servers/tvheadend/default.nix | 43 ++++++++++++------------------
 1 file changed, 17 insertions(+), 26 deletions(-)

diff --git a/pkgs/servers/tvheadend/default.nix b/pkgs/servers/tvheadend/default.nix
index 499a046663ae..bdb2748f990a 100644
--- a/pkgs/servers/tvheadend/default.nix
+++ b/pkgs/servers/tvheadend/default.nix
@@ -14,7 +14,7 @@
 , bzip2
 , dbus
 , dtv-scan-tables
-, ffmpeg_4
+, ffmpeg_7
 , gettext
 , gnutar
 , gzip
@@ -22,10 +22,15 @@
 , openssl
 , uriparser
 , zlib
+, libdvbcsa
+, x264
+, x265
+, libvpx
+, libopus
 }:
 
 let
-  version = "4.2.8";
+  version = "4.3-unstable-2024-08-04";
 in stdenv.mkDerivation {
   pname = "tvheadend";
   inherit version;
@@ -33,8 +38,8 @@ in stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "tvheadend";
     repo = "tvheadend";
-    rev = "v${version}";
-    sha256 = "1xq059r2bplaa0nd0wkhw80jfwd962x0h5hgd7fz2yp6largw34m";
+    rev = "078a822cf548b37bc474475fa57e48e9604090ee";
+    hash = "sha256-3uCFPGBe5xCxsX7LU9HAwAtB51V2Iet1Uxin7cYhwoI=";
   };
 
   outputs = [
@@ -42,17 +47,6 @@ in stdenv.mkDerivation {
     "man"
   ];
 
-  patches = [
-    # Pull upstream fix for -fno-common toolchain
-    #   https://github.com/tvheadend/tvheadend/pull/1342
-    # TODO: can be removed with 4.3 release.
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/tvheadend/tvheadend/commit/bd92f1389f1aacdd08e913b0383a0ca9dc223153.patch";
-      sha256 = "17bsx6mnv4pjiayvx1d57dphva0kvlppvnmmaym06dh4524pnly1";
-    })
-  ];
-
   nativeBuildInputs = [
     makeWrapper
     pkg-config
@@ -64,25 +58,22 @@ in stdenv.mkDerivation {
     avahi
     bzip2
     dbus
-    ffmpeg_4 # depends on libav
+    ffmpeg_7
     gettext
     gzip
     libiconv
     openssl
     uriparser
     zlib
+    libdvbcsa
+    x264
+    x265
+    libvpx
+    libopus
   ];
 
   enableParallelBuilding = true;
 
-  env.NIX_CFLAGS_COMPILE = toString ([
-    "-Wno-error=format-truncation"
-    "-Wno-error=stringop-truncation"
-  ] ++ lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "12") [
-    # Needed with GCC 12 but unrecognized with GCC 9
-    "-Wno-error=use-after-free"
-  ]);
-
   configureFlags = [
     # disable dvbscan, as having it enabled causes a network download which
     # cannot happen during build.  We now include the dtv-scan-tables ourselves
@@ -103,10 +94,10 @@ in stdenv.mkDerivation {
 
   preConfigure = ''
     substituteInPlace src/config.c \
-      --replace /usr/bin/tar ${gnutar}/bin/tar
+      --replace-fail /usr/bin/tar ${gnutar}/bin/tar
 
     substituteInPlace src/input/mpegts/scanfile.c \
-      --replace /usr/share/dvb ${dtv-scan-tables}/share/dvbv5
+      --replace-fail /usr/share/dvb ${dtv-scan-tables}/share/dvbv5
 
     # the version detection script `support/version` reads this file if it
     # exists, so let's just use that
