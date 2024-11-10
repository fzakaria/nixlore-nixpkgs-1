From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Sun, 10 Nov 2024 07:27:54 +0000
Message-ID: <354936.patch.236cafcd816e@nixpkgs.nixlore.dev>
In-Reply-To: <354936@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936/commits/236cafcd816e1e4de95cca6c6ce2af55a02b7c93
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/271863

jellyfin-ffmpeg is a rebuild anyways, so we can simply cherry-pick the features
that we actually need rather than smashing ffmpeg-full into it.

These should be all the "special" features jellyfin expects of it.

nvcodec and amf support are already enabled by default in regular ffmpeg.
---
 pkgs/by-name/je/jellyfin-ffmpeg/package.nix | 46 ++++++++++++++++++++-
 1 file changed, 44 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
index 16cd0663345d..a92af1e6e11d 100644
--- a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
+++ b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
@@ -1,4 +1,4 @@
-{ ffmpeg_7-full
+{ ffmpeg_7-headless
 , fetchFromGitHub
 , fetchpatch
 , lib
@@ -8,7 +8,7 @@ let
   version = "7.0.2-5";
 in
 
-(ffmpeg_7-full.override {
+(ffmpeg_7-headless.override {
   inherit version; # Important! This sets the ABI.
   source = fetchFromGitHub {
     owner = "jellyfin";
@@ -16,6 +16,48 @@ in
     rev = "v${version}";
     hash = "sha256-cqyXQNx65eLEumOoSCucNpAqShMhiPqzsKc/GjKKQOA=";
   };
+
+  # https://github.com/NixOS/nixpkgs/pull/354936#issuecomment-2466628369
+  # https://github.com/jellyfin/jellyfin-ffmpeg/blob/jellyfin/debian/rules
+  # --enable-gmp # not supported by our ffmpeg drv
+  withGnutls = true;
+  withChromaprint = true;
+  withOpencl = true;
+  withDrm = true;
+  withXml2 = true;
+  withAss = true;
+  withFreetype = true;
+  withFribidi = true;
+  withFontconfig = true;
+  withHarfbuzz = true;
+  withBluray = true;
+  withMp3lame = true;
+  withOpus = true;
+  withTheora = true;
+  withVorbis = true;
+  withOpenmpt = true;
+  withDav1d = true;
+  withSvtav1 = true;
+  withWebp = true;
+  withVpx = true;
+  withX264 = true;
+  withX265 = true;
+  withZvbi = true;
+  withZimg = true;
+
+  withShaderc = true;
+  withPlacebo = true;
+  withVulkan = true;
+  withVaapi = true;
+  withAmf = true;
+  withVpl = true;
+  withMfx = false;
+  withNvcodec = true;
+  withCuda = true;
+  withCudaLLVM = true;
+  withCuvid = true;
+  withNvdec = true;
+  withNvenc = true;
 }).overrideAttrs (old: {
   pname = "jellyfin-ffmpeg";
 
