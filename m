From: "mrtnvgr" <root@unixis.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] littlegptracker: 0-unstable-2020-11-26 -> 1.4.2
Date: Thu, 31 Oct 2024 14:27:06 +0000
Message-ID: <352617.patch.f043602b93f8@nixpkgs.nixlore.dev>
In-Reply-To: <352617@nixpkgs.nixlore.dev>
References: <352617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352617/commits/f043602b93f891234e299b212294933a75746558
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit makes a switch to djdiskmachine's fork[1].

[1]: https://github.com/djdiskmachine/littlegptracker
---
 .../0001-Remove-coherency-checks.patch        |  52 --------
 .../audio/littlegptracker/default.nix         | 119 +++++++++---------
 2 files changed, 61 insertions(+), 110 deletions(-)
 delete mode 100644 pkgs/applications/audio/littlegptracker/0001-Remove-coherency-checks.patch

diff --git a/pkgs/applications/audio/littlegptracker/0001-Remove-coherency-checks.patch b/pkgs/applications/audio/littlegptracker/0001-Remove-coherency-checks.patch
deleted file mode 100644
index 3cabd2a2c56c..000000000000
--- a/pkgs/applications/audio/littlegptracker/0001-Remove-coherency-checks.patch
+++ /dev/null
@@ -1,52 +0,0 @@
-From 2e1e9b3ffce9d1069fca0b27b8011f85c7547c3b Mon Sep 17 00:00:00 2001
-From: Francesco Gazzetta <fgaz@fgaz.me>
-Date: Wed, 19 Aug 2020 15:06:19 +0200
-Subject: [PATCH 1/2] Remove coherency checks >:)
-
-As far as I can see, they are just to make sure that the types can fit
-in the word length, but this check was written when 64 bits weren't a
-possibility and didn't take that into account,
-so although the types do fit, the checks fail.
-Indeed, the program seems to work well on 64 bits.
-More info here:
-https://github.com/Mdashdotdashn/LittleGPTracker/issues/4
----
- sources/Externals/Soundfont/DATATYPE.H | 22 ----------------------
- 1 file changed, 22 deletions(-)
-
-diff --git a/sources/Externals/Soundfont/DATATYPE.H b/sources/Externals/Soundfont/DATATYPE.H
-index 762a724..f6b031f 100644
---- a/sources/Externals/Soundfont/DATATYPE.H
-+++ b/sources/Externals/Soundfont/DATATYPE.H
-@@ -123,28 +123,6 @@ typedef short               SHORT;     /* 16 bit signed value was: INT */
- ********************************************************************/
- typedef unsigned short        EMUSTAT;
- 
--/********************************************************************
--* Compare <limits.h> values with SoundFont Enabler limits.  Fail compile
--* if discrepency. If compile fails due to one of these errors, then
--* the SoundFont enabler will not work with your system or the state of your
--* development environment.
--********************************************************************/
--#if (SCHAR_MAX != CHAR_MAXVAL) || (UCHAR_MAX != BYTE_MAXVAL)
--  #error <datatype.h>: char is out of range!
--#endif
--
--#if (SHRT_MAX != SHRT_MAXVAL)
--  #error <datatype.h>: short is out of range!
--#endif
--
--#if (LONG_MAX != LONG_MAXVAL)
--  #error <datatype.h>: long is out of range!
--#endif
--
--#if (ULONG_MAX != DWORD_MAXVAL)
--  #error <datatype.h>: unsigned long is out of range!
--#endif
--
- #ifdef __BYTE_COHERENT
- 
- /********************************************************************
--- 
-2.25.4
-
diff --git a/pkgs/applications/audio/littlegptracker/default.nix b/pkgs/applications/audio/littlegptracker/default.nix
index 754bf7865f77..6340678de13c 100644
--- a/pkgs/applications/audio/littlegptracker/default.nix
+++ b/pkgs/applications/audio/littlegptracker/default.nix
@@ -1,75 +1,78 @@
-{ lib, stdenv
-, fetchFromGitHub
-, unstableGitUpdater
-, SDL
-, jack2
-, Foundation
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  SDL2,
+  python3,
+  jack2,
+  Foundation,
+  alsa-lib,
+  pkg-config,
 }:
-
-stdenv.mkDerivation {
+let
+  python = python3.withPackages (ps: with ps; [ pillow ]);
+  platform = if stdenv.hostPlatform.isDarwin then "OSX" else "X64";
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "littlegptracker";
-  version = "0-unstable-2020-11-26";
+  version = "1.4.2";
 
   src = fetchFromGitHub {
-    owner = "Mdashdotdashn";
+    owner = "djdiskmachine";
     repo = "littlegptracker";
-    rev = "4aca8cd765e1ad586da62decd019e66cb64b45b8";
-    sha256 = "0f2ip8z5wxk8fvlw47mczsbcrzh4nh1hgw1fwf5gjrqnzm8v111x";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-1uXC5nJ63YguQuNIkuK0yx9lmrMBqw0WdlmCV8o11cE=";
   };
 
-  buildInputs = [
-    SDL
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin Foundation
-  ++ lib.optional stdenv.hostPlatform.isLinux jack2;
-
-  patches = [
-    # Remove outdated (pre-64bit) checks that would fail on modern platforms
-    # (see description in patch file)
-    ./0001-Remove-coherency-checks.patch
+  nativeBuildInputs = [
+    pkg-config
+    python
   ];
+  buildInputs =
+    [ SDL2 ]
+    ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform alsa-lib) alsa-lib
+    ++ lib.optional stdenv.hostPlatform.isDarwin Foundation
+    ++ lib.optional stdenv.hostPlatform.isLinux jack2;
 
-  preBuild = "cd projects";
-
-  makeFlags = [ "CXX=${stdenv.cc.targetPrefix}c++" ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux  [ "PLATFORM=DEB" ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ "PLATFORM=OSX" ];
+  preBuild = ''
+    cd projects
+  '';
 
-  env.NIX_CFLAGS_COMPILE = toString ([ "-fpermissive" ] ++
-    lib.optional stdenv.hostPlatform.isAarch64 "-Wno-error=narrowing");
-
-  NIX_LDFLAGS = lib.optional stdenv.hostPlatform.isDarwin "-framework Foundation";
+  makeFlags = [
+    "CXX=${stdenv.cc.targetPrefix}c++"
+    "PLATFORM=${platform}"
+  ];
 
-  installPhase = let extension = if stdenv.hostPlatform.isDarwin then "app" else "deb-exe";
-    in "install -Dm555 lgpt.${extension} $out/bin/lgpt";
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-framework Foundation";
 
-  passthru.updateScript = unstableGitUpdater {
-    url = "https://github.com/Mdashdotdashn/littlegptracker.git";
-  };
+  installPhase =
+    let
+      extension = if stdenv.hostPlatform.isDarwin then "app" else "x64";
+    in
+    ''
+      runHook preInstall
+      install -Dm555 lgpt.${extension} $out/lib/lgpt/lgpt
+      install -Dm444 resources/${platform}/{config,mapping}.xml $out/lib/lgpt/
+      mkdir -p $out/bin
+      ln -s $out/lib/lgpt/lgpt $out/bin/
+      runHook postInstall
+    '';
 
-  meta = with lib; {
-    description = "Music tracker similar to lsdj optimised to run on portable game consoles";
+  meta = {
+    description = "Music tracker optimised to run on portable game consoles";
     longDescription = ''
-      LittleGPTracker (a.k.a 'The piggy', 'lgpt') is a music tracker optimised
-      to run on portable game consoles. It is currently running on Game Park's
-      GP2x & Caanoo, PSP, Dingoo, Windows, Mac OSX (intel/ppc) & Linux (Debian).
-
-      It implements the user interface of littlesounddj, a very famous tracker
-      for the Gameboy platform that has been tried and tested by many users over
-      the years, leading to a little complex but yet extremely efficent way of
-      working.
-
-      Piggy currently supports 8 monophonic 16Bit/44.1Khz stereo sample playback
-      channels. Additionally, the program can drive MIDI instruments (with the
-      gp32 and gp2x a custom MIDI interface is required).
+      Little Piggy Tracker (f.k.a 'LittleGPTracker') is a music tracker optimised to run on portable game consoles.
+      It is currently running on Windows, MacOS (intel/arm) & Linux, PSP, Miyoo Mini, and a collection of other retro gaming handhelds.
+      It implements the user interface of littlesounddj and precedes M8 tracker, two popular trackers greatly loved in the tracker community.
     '';
-    homepage = "https://www.littlegptracker.com/";
-    downloadPage = "https://www.littlegptracker.com/download.php";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ fgaz ];
-    platforms = platforms.all;
-    # https://github.com/NixOS/nixpkgs/pull/91766#issuecomment-688751821
-    broken = stdenv.hostPlatform.isDarwin;
+    homepage = "https://github.com/djdiskmachine/LittleGPTracker";
+    downloadPage = "https://github.com/djdiskmachine/LittleGPTracker/releases";
     mainProgram = "lgpt";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.all;
+
+    # https://github.com/NixOS/nixpkgs/pull/352617#issuecomment-2495663097
+    broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
