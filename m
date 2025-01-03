From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] termusic: use new apple sdk pattern
Date: Fri, 03 Jan 2025 21:15:39 +0000
Message-ID: <370723.patch.3aefa6206f31@nixpkgs.nixlore.dev>
In-Reply-To: <370723@nixpkgs.nixlore.dev>
References: <370723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370723/commits/3aefa6206f31e34eff5daba2e3caa074f46e7c55
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termusic/package.nix | 16 ----------------
 pkgs/top-level/all-packages.nix      |  4 ----
 2 files changed, 20 deletions(-)

diff --git a/pkgs/by-name/te/termusic/package.nix b/pkgs/by-name/te/termusic/package.nix
index afc767749a3d..a1f7c3beddcd 100644
--- a/pkgs/by-name/te/termusic/package.nix
+++ b/pkgs/by-name/te/termusic/package.nix
@@ -1,23 +1,16 @@
 {
   alsa-lib,
-  AppKit,
-  CoreAudio,
-  CoreGraphics,
   dbus,
-  Foundation,
   fetchFromGitHub,
   fetchpatch,
   glib,
   gst_all_1,
-  IOKit,
   lib,
-  MediaPlayer,
   mpv-unwrapped,
   openssl,
   pkg-config,
   protobuf,
   rustPlatform,
-  Security,
   sqlite,
   stdenv,
 }:
@@ -76,15 +69,6 @@ rustPlatform.buildRustPackage rec {
       openssl
       sqlite
     ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      AppKit
-      CoreAudio
-      CoreGraphics
-      Foundation
-      IOKit
-      MediaPlayer
-      Security
-    ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       alsa-lib
     ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b4b711cb15d..56847ec77853 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1089,10 +1089,6 @@ with pkgs;
 
   tailwindcss = callPackage ../development/tools/tailwindcss { };
 
-  termusic = darwin.apple_sdk_11_0.callPackage ../by-name/te/termusic/package.nix {
-    inherit (darwin.apple_sdk_11_0.frameworks) AppKit CoreAudio CoreGraphics Foundation IOKit MediaPlayer Security;
-  };
-
   ufolint = with python3Packages; toPythonApplication ufolint;
 
   valeronoi = qt6Packages.callPackage ../tools/misc/valeronoi { };
