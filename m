From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vlc: ffmpeg_4 -> ffmpeg_6
Date: Tue, 18 Feb 2025 18:18:49 +0000
Message-ID: <383161.patch.f7dda0a89387@nixpkgs.nixlore.dev>
In-Reply-To: <383161@nixpkgs.nixlore.dev>
References: <383161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383161/commits/f7dda0a89387b9c2b0c8a482386183995e5cea87
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream VLC 3 branch now support hardware video decoding using VAAPI with
newer FFmpeg versions too. Cherry-pick the relevant patch and bump to FFmpeg 6.
Support for version 7 would require several more cherry-picks, so it is not
done here.
---
 pkgs/by-name/vl/vlc/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 4b9269bf4b90..5f94bf6516df 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -12,11 +12,7 @@
   fetchpatch,
   fetchurl,
   # Please unpin FFmpeg on the next upstream release.
-  # Currently FFmpeg is pinned to 4.x because VAAPI acceleration is broken when
-  # building with newer versions:
-  # https://code.videolan.org/videolan/vlc/-/issues/26772
-  # This is intentional by upstream but VLC 4.0 will support newer FFmpeg.
-  ffmpeg_4,
+  ffmpeg_6,
   flac,
   fluidsynth,
   freefont_ttf,
@@ -143,7 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
       avahi
       dbus
       faad2
-      ffmpeg_4
+      ffmpeg_6
       flac
       fluidsynth
       fribidi
@@ -247,6 +243,12 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://code.videolan.org/videolan/vlc/uploads/eb1c313d2d499b8a777314f789794f9d/0001-Add-lssl-and-lcrypto-to-liblive555_plugin_la_LIBADD.patch";
       hash = "sha256-qs3gY1ksCZlf931TSZyMuT2JD0sqrmcRCZwL+wVG0U8=";
     })
+    # support VAAPI hardware video decoding with newer ffmpeg
+    # upstream merge request: https://code.videolan.org/videolan/vlc/-/merge_requests/6606 (will be included in the next release)
+    (fetchpatch {
+      url = "https://code.videolan.org/videolan/vlc/-/commit/ba5dc03aecc1d96f81b76838f845ebde7348cf62.diff";
+      hash = "sha256-s6AI9O0V3AKOyw9LbQ9CgjaCi5m5+nLacKNLl5ZLC6Q=";
+    })
   ];
 
   postPatch =
