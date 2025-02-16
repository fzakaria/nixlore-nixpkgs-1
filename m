From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] droidcam-obs: modernize package
Date: Sun, 16 Feb 2025 13:26:19 +0000
Message-ID: <382559.patch.f3e1b53fbe3b@nixpkgs.nixlore.dev>
In-Reply-To: <382559@nixpkgs.nixlore.dev>
References: <382559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382559/commits/f3e1b53fbe3b594426561524e23fb324e1862cd2
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gets rid of `rec` and nested `with lib`. Also replaces `rev` with `tag`.
---
 .../plugins/droidcam-obs/default.nix          | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
index 9497f8451854..172832cc16f0 100644
--- a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
@@ -10,22 +10,22 @@
   libplist,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "droidcam-obs";
   version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "dev47apps";
     repo = "droidcam-obs-plugin";
-    rev = version;
+    tag = finalAttrs.version;
     sha256 = "sha256-YtfWwgBhyQYx6QfrKld7p6qUf8BEV/kkQX4QcdHuaYU=";
   };
 
   postPatch = ''
     substituteInPlace ./linux/linux.mk \
-      --replace "-limobiledevice" "-limobiledevice-1.0" \
-      --replace "-I/usr/include/obs" "-I${obs-studio}/include/obs" \
-      --replace "-I/usr/include/ffmpeg" "-I${ffmpeg}/include"
+      --replace-fail "-limobiledevice" "-limobiledevice-1.0" \
+      --replace-fail "-I/usr/include/obs" "-I${obs-studio}/include/obs" \
+      --replace-fail "-I/usr/include/ffmpeg" "-I${ffmpeg}/include"
   '';
 
   preBuild = ''
@@ -61,12 +61,11 @@ stdenv.mkDerivation rec {
 
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "DroidCam OBS";
     homepage = "https://github.com/dev47apps/droidcam-obs-plugin";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ ulrikstrid ];
-    platforms = platforms.linux;
-    broken = true;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ulrikstrid ];
+    platforms = lib.platforms.linux;
   };
-}
+})
