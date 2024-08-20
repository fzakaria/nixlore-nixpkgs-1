From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_mediastreamer:_add_Debian_patch_for_FFmpeg_?= =?utf-8?q?=E2=89=A5_5?=
Date: Tue, 20 Aug 2024 22:04:28 +0000
Message-ID: <336177.patch.76ea10b4a20e@nixpkgs.nixlore.dev>
In-Reply-To: <336177@nixpkgs.nixlore.dev>
References: <336177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336177/commits/76ea10b4a20e7ef68197b3fc302af460067dce95
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mediastreamer/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mediastreamer/default.nix b/pkgs/development/libraries/mediastreamer/default.nix
index f7549376d0bd..cdd1eb3bdbf7 100644
--- a/pkgs/development/libraries/mediastreamer/default.nix
+++ b/pkgs/development/libraries/mediastreamer/default.nix
@@ -2,7 +2,8 @@
 , bzrtp
 , cmake
 , fetchFromGitLab
-, ffmpeg_4
+, fetchpatch2
+, ffmpeg_7
 , glew
 , gsm
 , lib
@@ -43,6 +44,12 @@ stdenv.mkDerivation rec {
     # plugin directory with desired plugins and wrap executables so that the
     # environment variable points to that directory.
     ./plugins_dir.patch
+
+    # Port to ffmpeg 5.0 API
+    (fetchpatch2 {
+      url = "https://salsa.debian.org/pkg-voip-team/linphone-stack/mediastreamer2/-/raw/4e7784802d2eac57dffe210c8c23e696f40ac6ec/debian/patches/ffmpeg_5_0_fixes.patch";
+      hash = "sha256-5ay4iVbx8IOX952HEFaKLBGKLRYUWRntufciApUVhh0=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -58,7 +65,7 @@ stdenv.mkDerivation rec {
     bzrtp
     ortp
 
-    ffmpeg_4
+    ffmpeg_7
     glew
     libX11
     libXext
