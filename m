From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gonic: don't use substituteStream --replace
Date: Mon, 30 Sep 2024 21:49:38 +0000
Message-ID: <345600.patch.8d6134b231ec@nixpkgs.nixlore.dev>
In-Reply-To: <345600@nixpkgs.nixlore.dev>
References: <345600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345600/commits/8d6134b231ec3507aba9c0e50101b15a77bbeacd
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gonic/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/gonic/default.nix b/pkgs/servers/gonic/default.nix
index a0ec78a5b36a..c09c58f0b269 100644
--- a/pkgs/servers/gonic/default.nix
+++ b/pkgs/servers/gonic/default.nix
@@ -30,18 +30,18 @@ buildGoModule rec {
   postPatch = lib.optionalString transcodingSupport ''
     substituteInPlace \
       transcode/transcode.go \
-      --replace \
+      --replace-fail \
         '`ffmpeg' \
         '`${lib.getBin ffmpeg}/bin/ffmpeg'
   '' + ''
     substituteInPlace \
       jukebox/jukebox.go \
-      --replace \
+      --replace-fail \
         '"mpv"' \
         '"${lib.getBin mpv}/bin/mpv"'
   '' + ''
     substituteInPlace server/ctrlsubsonic/testdata/test* \
-      --replace \
+      --replace-quiet \
         '"audio/flac"' \
         '"audio/x-flac"'
   '';
