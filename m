From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fmit: use callPackage
Date: Thu, 26 Jun 2025 18:35:28 +0000
Message-ID: <420308.patch.b85e45c6f9fb@nixpkgs.nixlore.dev>
In-Reply-To: <420308@nixpkgs.nixlore.dev>
References: <420308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420308/commits/b85e45c6f9fb30c2db3631a8642854284e618ad3
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/fmit/default.nix | 17 +++++++----------
 pkgs/top-level/all-packages.nix          |  2 +-
 2 files changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/audio/fmit/default.nix b/pkgs/applications/audio/fmit/default.nix
index 57bcd948c15d..16fca47c5506 100644
--- a/pkgs/applications/audio/fmit/default.nix
+++ b/pkgs/applications/audio/fmit/default.nix
@@ -1,13 +1,10 @@
 {
   lib,
-  mkDerivation,
+  stdenv,
   fetchFromGitHub,
+  libsForQt5,
   fftw,
-  qtbase,
-  qtmultimedia,
-  qmake,
   itstool,
-  wrapQtAppsHook,
   alsaSupport ? true,
   alsa-lib ? null,
   jackSupport ? false,
@@ -20,7 +17,7 @@ assert alsaSupport -> alsa-lib != null;
 assert jackSupport -> libjack2 != null;
 assert portaudioSupport -> portaudio != null;
 
-mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "fmit";
   version = "1.2.14";
 
@@ -32,15 +29,15 @@ mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    qmake
+    libsForQt5.qmake
     itstool
-    wrapQtAppsHook
+    libsForQt5.wrapQtAppsHook
   ];
   buildInputs =
     [
       fftw
-      qtbase
-      qtmultimedia
+      libsForQt5.qtbase
+      libsForQt5.qtmultimedia
     ]
     ++ lib.optionals alsaSupport [ alsa-lib ]
     ++ lib.optionals jackSupport [ libjack2 ]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09a5540fec3f..0e695389716a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12165,7 +12165,7 @@ with pkgs;
     hamlib = hamlib_4;
   };
 
-  fmit = libsForQt5.callPackage ../applications/audio/fmit { };
+  fmit = callPackage ../applications/audio/fmit { };
 
   focuswriter = qt6Packages.callPackage ../applications/editors/focuswriter { };
 
