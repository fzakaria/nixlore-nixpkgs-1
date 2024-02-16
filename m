From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ffmpeg: simplify package generation
Date: Fri, 16 Feb 2024 12:06:16 +0000
Message-ID: <289260.patch.5a0771f5f6fb@nixpkgs.nixlore.dev>
In-Reply-To: <289260@nixpkgs.nixlore.dev>
References: <289260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289260/commits/5a0771f5f6fbfeaeb7a40a71b7ec2936f825147e
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/default.nix | 48 +++++++++++--------
 1 file changed, 27 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/default.nix b/pkgs/development/libraries/ffmpeg/default.nix
index 225c84d575d8..8962efb6e878 100644
--- a/pkgs/development/libraries/ffmpeg/default.nix
+++ b/pkgs/development/libraries/ffmpeg/default.nix
@@ -1,43 +1,49 @@
 { callPackage, darwin }:
 
 let
-  mkFFmpeg = args: callPackage (import ./generic.nix args) {
-    inherit (darwin.apple_sdk.frameworks)
-      Cocoa CoreServices CoreAudio CoreMedia AVFoundation MediaToolbox
-      VideoDecodeAcceleration VideoToolbox;
-  };
-
-  mkFFmpeg_4 = variant: mkFFmpeg {
+  mkFFmpeg =
+    initArgs: variant:
+    callPackage (import ./generic.nix (initArgs // { inherit variant; })) {
+      inherit (darwin.apple_sdk.frameworks)
+        Cocoa
+        CoreServices
+        CoreAudio
+        CoreMedia
+        AVFoundation
+        MediaToolbox
+        VideoDecodeAcceleration
+        VideoToolbox
+        ;
+    };
+
+  v4 = {
     version = "4.4.4";
     hash = "sha256-Q8bkuF/1uJfqttJJoObnnLX3BEduv+qxsvOrVhMvRjA=";
-    inherit variant;
   };
 
-  mkFFmpeg_5 = variant: mkFFmpeg {
+  v5 = {
     version = "5.1.3";
     hash = "sha256-twfJvANLQGO7TiyHPMPqApfHLFUlOGZTTIIGEnjyvuE=";
-    inherit variant;
   };
 
-  mkFFmpeg_6 = variant: mkFFmpeg {
+  v6 = {
     version = "6.1";
     hash = "sha256-NzhD2D16bCVCyCXo0TRwZYp3Ta5eFSfoQPa+iRkeNZg=";
-    inherit variant;
   };
 in
 
 rec {
-  ffmpeg_4 = mkFFmpeg_4 "small";
-  ffmpeg_4-headless = mkFFmpeg_4 "headless";
-  ffmpeg_4-full = mkFFmpeg_4 "full";
+  ffmpeg_4 = mkFFmpeg v4 "small";
+  ffmpeg_4-headless = mkFFmpeg v4 "headless";
+  ffmpeg_4-full = mkFFmpeg v4 "full";
 
-  ffmpeg_5 = mkFFmpeg_5 "small";
-  ffmpeg_5-headless = mkFFmpeg_5 "headless";
-  ffmpeg_5-full = mkFFmpeg_5 "full";
+  ffmpeg_5 = mkFFmpeg v5 "small";
+  ffmpeg_5-headless = mkFFmpeg v5 "headless";
+  ffmpeg_5-full = mkFFmpeg v5 "full";
 
-  ffmpeg_6 = mkFFmpeg_6 "small";
-  ffmpeg_6-headless = mkFFmpeg_6 "headless";
-  ffmpeg_6-full = mkFFmpeg_6 "full";
+  ffmpeg_6 = mkFFmpeg v6 "small";
+  ffmpeg_6-headless = mkFFmpeg v6 "headless";
+  ffmpeg_6-full = mkFFmpeg v6 "full";
 
   # Please make sure this is updated to the latest version on the next major
   # update to ffmpeg
