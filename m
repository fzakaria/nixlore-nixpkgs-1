From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] audacious-bare: init at 4.4.2
Date: Mon, 25 Nov 2024 17:31:15 +0000
Message-ID: <359063.patch.13020da8a870@nixpkgs.nixlore.dev>
In-Reply-To: <359063@nixpkgs.nixlore.dev>
References: <359063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359063/commits/13020da8a870fd0b898aa5e1039f643c854b3741
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/audacious/plugins.nix | 6 +++---
 pkgs/by-name/vg/vgmstream/package.nix         | 4 ++--
 pkgs/top-level/all-packages.nix               | 6 ++----
 3 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/audio/audacious/plugins.nix b/pkgs/applications/audio/audacious/plugins.nix
index 53026e3fa267..65286b33d593 100644
--- a/pkgs/applications/audio/audacious/plugins.nix
+++ b/pkgs/applications/audio/audacious/plugins.nix
@@ -1,7 +1,7 @@
 { stdenv
 , fetchFromGitHub
 , alsa-lib
-, audacious
+, audacious-bare
 , curl
 , faad2
 , ffmpeg
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    audacious
+    audacious-bare
     alsa-lib
     curl
     faad2
@@ -114,7 +114,7 @@ stdenv.mkDerivation rec {
     ln -s ${vgmstream.override { buildAudaciousPlugin = true; }}/lib/audacious/Input/* $out/lib/audacious/Input
   '';
 
-  meta = audacious.meta // {
+  meta = audacious-bare.meta // {
     description = "Plugins for Audacious music player";
     downloadPage = "https://github.com/audacious-media-player/audacious-plugins";
   };
diff --git a/pkgs/by-name/vg/vgmstream/package.nix b/pkgs/by-name/vg/vgmstream/package.nix
index 17ad8025789a..b8e470883ec4 100644
--- a/pkgs/by-name/vg/vgmstream/package.nix
+++ b/pkgs/by-name/vg/vgmstream/package.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchFromGitHub, cmake, pkg-config, gtk3
-, audacious, mpg123, ffmpeg, libvorbis, libao, jansson, speex
+, audacious-bare, mpg123, ffmpeg, libvorbis, libao, jansson, speex
 , nix-update-script
 , buildAudaciousPlugin ? false  # only build cli by default, pkgs.audacious-plugins sets this to enable plugin support
 }:
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     libao
     jansson
     speex
-  ] ++ lib.optional buildAudaciousPlugin (audacious.override { audacious-plugins = null; });
+  ] ++ lib.optional buildAudaciousPlugin audacious-bare;
 
   preConfigure = ''
     substituteInPlace cmake/dependencies/audacious.cmake \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 882196e53a13..9e924eb7f29c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13382,11 +13382,9 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
+  audacious-bare = audacious.override { audacious-plugins = null; };
   audacious = qt6Packages.callPackage ../applications/audio/audacious { };
-  audacious-plugins = qt6Packages.callPackage ../applications/audio/audacious/plugins.nix {
-    # Avoid circular dependency
-    audacious = audacious.override { audacious-plugins = null; };
-  };
+  audacious-plugins = qt6Packages.callPackage ../applications/audio/audacious/plugins.nix { };
 
   av-98 = callPackage ../applications/networking/browsers/av-98 { };
 
