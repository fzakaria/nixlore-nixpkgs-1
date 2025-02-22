From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] giada: 1.0.0 -> 1.1.1
Date: Sat, 22 Feb 2025 21:10:47 +0000
Message-ID: <384346.patch.96f5dbef8a6d@nixpkgs.nixlore.dev>
In-Reply-To: <384346@nixpkgs.nixlore.dev>
References: <384346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384346/commits/96f5dbef8a6d654a6d0fa4bd80f1beac47460c87
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/giada/package.nix | 38 +++++++++++++++++++------------
 1 file changed, 24 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/gi/giada/package.nix b/pkgs/by-name/gi/giada/package.nix
index fc875f7685dc..5607f69ba173 100644
--- a/pkgs/by-name/gi/giada/package.nix
+++ b/pkgs/by-name/gi/giada/package.nix
@@ -21,17 +21,22 @@
   libvorbis,
   libopus,
   nlohmann_json,
+  expat,
+  libGL,
+  curl,
+  webkitgtk_4_1,
+  gtk3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "giada";
-  version = "1.0.0";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "monocasual";
     repo = "giada";
-    rev = finalAttrs.version;
-    hash = "sha256-vTOUS9mI4B3yRNnM2dNCH7jgMuD3ztdhe1FMgXUIt58=";
+    tag = finalAttrs.version;
+    hash = "sha256-t24S8tmx9VFcpEwe5EzoMQ7xhX8dj92Mq43gaWc+C50=";
     fetchSubmodules = true;
   };
 
@@ -51,22 +56,27 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs =
     [
-      rtmidi
+      alsa-lib
+      curl
+      expat
+      flac
       fltk
       fmt
-      libmpg123
-      libsndfile
-      libsamplerate
-      nlohmann_json
-      alsa-lib
-      libXpm
-      libpulseaudio
+      gtk3
       jack2
-      flac
+      libGL
+      libXpm
+      libXrandr
       libogg
-      libvorbis
       libopus
-      libXrandr
+      libpulseaudio
+      libsamplerate
+      libsndfile
+      libvorbis
+      libmpg123
+      nlohmann_json
+      rtmidi
+      webkitgtk_4_1
     ]
     ++ lib.optionals (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isFreeBSD) [
       fontconfig
