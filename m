From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] ffmpeg: add withSndio option
Date: Sat, 03 Feb 2024 22:57:37 +0000
Message-ID: <286171.patch.43df408c7075@nixpkgs.nixlore.dev>
In-Reply-To: <286171@nixpkgs.nixlore.dev>
References: <286171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286171/commits/43df408c7075f291adb0447f244c4b3d046f3024
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 2552eb5211e2..a6a8042cfde7 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -89,6 +89,7 @@
 , withShaderc ? withFullDeps && !stdenv.isDarwin && lib.versionAtLeast version "5.0"
 , withShine ? withFullDeps # Fixed-point MP3 encoding
 , withSnappy ? withFullDeps # Snappy compression, needed for hap encoding
+, withSndio ? withFullDeps # MIDI framework
 , withSoxr ? withHeadlessDeps # Resampling via soxr
 , withSpeex ? withHeadlessDeps # Speex de/encoder
 , withSrt ? withHeadlessDeps # Secure Reliable Transport (SRT) protocol
@@ -284,6 +285,7 @@
 , shaderc
 , shine
 , snappy
+, sndio
 , soxr
 , speex
 , srt
@@ -563,6 +565,7 @@ stdenv.mkDerivation (finalAttrs: {
   ] ++ [
     (enableFeature withShine "libshine")
     (enableFeature withSnappy "libsnappy")
+    (enableFeature withSndio "sndio")
     (enableFeature withSoxr "libsoxr")
     (enableFeature withSpeex "libspeex")
     (enableFeature withSrt "libsrt")
@@ -686,6 +689,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optionals withShaderc [ shaderc ]
   ++ optionals withShine [ shine ]
   ++ optionals withSnappy [ snappy ]
+  ++ optionals withSndio [ sndio ]
   ++ optionals withSoxr [ soxr ]
   ++ optionals withSpeex [ speex ]
   ++ optionals withSrt [ srt ]
