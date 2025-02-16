From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] droidcam-obs: 2.0.2 -> 2.3.4
Date: Sun, 16 Feb 2025 13:26:20 +0000
Message-ID: <382559.patch.aa31678d29ed@nixpkgs.nixlore.dev>
In-Reply-To: <382559@nixpkgs.nixlore.dev>
References: <382559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382559/commits/aa31678d29ed5b184c0bed6de7669b685265c1e5
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio/plugins/droidcam-obs/default.nix     | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
index 172832cc16f0..6374ead07ec0 100644
--- a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
@@ -12,22 +12,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "droidcam-obs";
-  version = "2.0.2";
+  version = "2.3.4";
 
   src = fetchFromGitHub {
     owner = "dev47apps";
     repo = "droidcam-obs-plugin";
     tag = finalAttrs.version;
-    sha256 = "sha256-YtfWwgBhyQYx6QfrKld7p6qUf8BEV/kkQX4QcdHuaYU=";
+    sha256 = "sha256-KWMLhddK561xA+EjvoG4tXRW4xoLil31JcTTfppblmA=";
   };
 
-  postPatch = ''
-    substituteInPlace ./linux/linux.mk \
-      --replace-fail "-limobiledevice" "-limobiledevice-1.0" \
-      --replace-fail "-I/usr/include/obs" "-I${obs-studio}/include/obs" \
-      --replace-fail "-I/usr/include/ffmpeg" "-I${ffmpeg}/include"
-  '';
-
   preBuild = ''
     mkdir ./build
   '';
@@ -46,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
     "JPEG_DIR=${lib.getDev libjpeg}"
     "JPEG_LIB=${lib.getLib libjpeg}/lib"
     "IMOBILEDEV_DIR=${libimobiledevice}"
+    "LIBOBS_INCLUDES=${obs-studio}/include/obs"
+    "FFMPEG_INCLUDES=${lib.getLib ffmpeg}"
   ];
 
   installPhase = ''
