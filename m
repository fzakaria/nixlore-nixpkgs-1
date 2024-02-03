From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] ffmpeg: add withRubberband option
Date: Sat, 03 Feb 2024 22:57:34 +0000
Message-ID: <286171.patch.d3e7a7a0020c@nixpkgs.nixlore.dev>
In-Reply-To: <286171@nixpkgs.nixlore.dev>
References: <286171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286171/commits/d3e7a7a0020cb426d63e525946015ecbb847fa67
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index d06fb667eb6f..ebb95b72557d 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -83,6 +83,7 @@
 , withRav1e ? withFullDeps # AV1 encoder (focused on speed and safety)
 , withRist ? withFullDeps # RIST support
 , withRtmp ? false # RTMP[E] support
+, withRubberband ? withFullDeps && withGPL # Rubberband filter
 , withSamba ? withFullDeps && !stdenv.isDarwin && withGPLv3 # Samba protocol
 , withSdl2 ? withSmallDeps
 , withShaderc ? withFullDeps && !stdenv.isDarwin && lib.versionAtLeast version "5.0"
@@ -275,6 +276,7 @@
 , rabbitmq-c
 , rav1e
 , rtmpdump
+, rubberband
 , samba
 , SDL2
 , shaderc
@@ -549,6 +551,7 @@ stdenv.mkDerivation (finalAttrs: {
     (enableFeature withRav1e "librav1e")
     (enableFeature withRist "librist")
     (enableFeature withRtmp "librtmp")
+    (enableFeature withRubberband "librubberband")
     (enableFeature withSamba "libsmbclient")
     (enableFeature withSdl2 "sdl2")
   ] ++ optionals (versionAtLeast finalAttrs.version "5.0") [
@@ -671,6 +674,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optionals withRav1e [ rav1e ]
   ++ optionals withRist [ librist ]
   ++ optionals withRtmp [ rtmpdump ]
+  ++ optionals withRubberband [ rubberband ]
   ++ optionals withSamba [ samba ]
   ++ optionals withSdl2 [ SDL2 ]
   ++ optionals withShaderc [ shaderc ]
