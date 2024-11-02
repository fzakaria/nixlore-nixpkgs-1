From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jellyfin-ffmpeg: fix build
Date: Sat, 02 Nov 2024 16:46:42 +0000
Message-ID: <353168.patch.c08c70353918@nixpkgs.nixlore.dev>
In-Reply-To: <353168@nixpkgs.nixlore.dev>
References: <353168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353168/commits/c08c70353918243d549f41c55c3e2b4265c91655
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/jellyfin-ffmpeg/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
index 147d5e8efe20..9d6445189ee3 100644
--- a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
+++ b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
@@ -1,7 +1,7 @@
 {
   ffmpeg_7-full,
   fetchFromGitHub,
-  fetchpatch,
+  fetchpatch2,
   lib,
 }:
 
@@ -26,6 +26,14 @@ in
       "--disable-ptx-compression" # https://github.com/jellyfin/jellyfin/issues/7944#issuecomment-1156880067
     ];
 
+    patches = [
+      # xeve got an update that broke builds of ffmpeg 7.0.2, is fixed upstream from 7.1 onwards.
+      (fetchpatch2 {
+        url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/3e6c7948626f19c46c1a630c788ea6bbd9e7fbcb";
+        hash = "sha256-HmijTDNqKaNpIMe3re4rIMKEo2udd7VFZdryV/+xiYM=";
+        excludes = [ "libavcodec/version.h" ];
+      })
+    ];
 
     postPatch = ''
       for file in $(cat debian/patches/series); do
