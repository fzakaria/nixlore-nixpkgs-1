From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vlc: pin FFmpeg 6 for now
Date: Sat, 21 Sep 2024 20:30:53 +0000
Message-ID: <343567.patch.c76706433823@nixpkgs.nixlore.dev>
In-Reply-To: <343567@nixpkgs.nixlore.dev>
References: <343567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343567/commits/c767064338232907c168a3ef3ec4ba508a724ab0
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are upstream patches to support FFmpeg 7, but it’s quite a few
patches and the current release seems to have branched off over a year
ago, so let’s just wait for the next upstream release to bump this.
---
 pkgs/by-name/vl/vlc/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 7ee00c3e30ec..427263200911 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -10,7 +10,8 @@
 , faad2
 , fetchpatch
 , fetchurl
-, ffmpeg
+# Please unpin FFmpeg on the next upstream release.
+, ffmpeg_6
 , flac
 , fluidsynth
 , freefont_ttf
@@ -135,7 +136,7 @@ stdenv.mkDerivation (finalAttrs: {
     avahi
     dbus
     faad2
-    ffmpeg
+    ffmpeg_6
     flac
     fluidsynth
     fribidi
