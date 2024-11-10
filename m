From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] jellyfin-ffmpeg: use barebones variant
Date: Sun, 10 Nov 2024 07:27:57 +0000
Message-ID: <354936.patch.af22cf7fcbd2@nixpkgs.nixlore.dev>
In-Reply-To: <354936@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936/commits/af22cf7fcbd282cabe1b35c60e7176485ac93920
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-ffmpeg/package.nix | 29 ++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
index a92af1e6e11d..31da515be815 100644
--- a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
+++ b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
@@ -1,4 +1,4 @@
-{ ffmpeg_7-headless
+{ ffmpeg
 , fetchFromGitHub
 , fetchpatch
 , lib
@@ -8,7 +8,7 @@ let
   version = "7.0.2-5";
 in
 
-(ffmpeg_7-headless.override {
+(ffmpeg.override {
   inherit version; # Important! This sets the ABI.
   source = fetchFromGitHub {
     owner = "jellyfin";
@@ -17,9 +17,19 @@ in
     hash = "sha256-cqyXQNx65eLEumOoSCucNpAqShMhiPqzsKc/GjKKQOA=";
   };
 
+  ffmpegVariant = "barebones";
+
   # https://github.com/NixOS/nixpkgs/pull/354936#issuecomment-2466628369
   # https://github.com/jellyfin/jellyfin-ffmpeg/blob/jellyfin/debian/rules
   # --enable-gmp # not supported by our ffmpeg drv
+  withDoc = false;
+  buildFfplay = false;
+  withXcb = false;
+  withSdl2 = false;
+  withXlib = false;
+  withGPL = true;
+  withVersion3 = true;
+  withShared = true;
   withGnutls = true;
   withChromaprint = true;
   withOpencl = true;
@@ -44,6 +54,7 @@ in
   withX265 = true;
   withZvbi = true;
   withZimg = true;
+  withFdkAac = true;
 
   withShaderc = true;
   withPlacebo = true;
@@ -51,13 +62,25 @@ in
   withVaapi = true;
   withAmf = true;
   withVpl = true;
-  withMfx = false;
   withNvcodec = true;
   withCuda = true;
   withCudaLLVM = true;
   withCuvid = true;
   withNvdec = true;
   withNvenc = true;
+
+  # Unlike upstream, these aren't enabled in the barebones variant by default
+  # but we do need them to do anything useful.
+  buildFfmpeg = true;
+  # TODO are all of these actually required?
+  buildAvcodec = true;
+  buildAvdevice = true;
+  buildAvfilter = true;
+  buildAvformat = true;
+  buildAvutil = true;
+  buildPostproc = true;
+  buildSwresample = true;
+  buildSwscale = true;
 }).overrideAttrs (old: {
   pname = "jellyfin-ffmpeg";
 
