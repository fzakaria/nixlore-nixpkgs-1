From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mpvScripts.mpv-playlistmanager: Update `postPatch`
Date: Wed, 01 May 2024 14:11:40 +0000
Message-ID: <308292.patch.48eb357d3573@nixpkgs.nixlore.dev>
In-Reply-To: <308292@nixpkgs.nixlore.dev>
References: <308292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308292/commits/48eb357d3573f2281bf23460a02dac966e2aef2c
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue found by `--replace-fail` on `substituteInPlace`.
---
 pkgs/applications/video/mpv/scripts/mpv-playlistmanager.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/scripts/mpv-playlistmanager.nix b/pkgs/applications/video/mpv/scripts/mpv-playlistmanager.nix
index ae943eabaaec..ffc1e81eed5d 100644
--- a/pkgs/applications/video/mpv/scripts/mpv-playlistmanager.nix
+++ b/pkgs/applications/video/mpv/scripts/mpv-playlistmanager.nix
@@ -14,7 +14,7 @@ buildLua rec {
 
   postPatch = ''
     substituteInPlace playlistmanager.lua \
-      --replace-fail 'youtube_dl_executable = "youtube-dl",' \
+      --replace-fail 'youtube_dl_executable = "yt-dlp",' \
       'youtube_dl_executable = "${lib.getExe yt-dlp}"',
   '';
 
