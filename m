From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mpvScripts.youtube-chat: refactor using buildLua's `runtime-dependencies`
Date: Sun, 09 Mar 2025 17:09:02 +0000
Message-ID: <388473.patch.8d3d2826fdcd@nixpkgs.nixlore.dev>
In-Reply-To: <388473@nixpkgs.nixlore.dev>
References: <388473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388473/commits/8d3d2826fdcdaa3fc4b62d5c09f91c2359d84a9d
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/youtube-chat.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/youtube-chat.nix b/pkgs/applications/video/mpv/scripts/youtube-chat.nix
index d621b92989da..e1230dd45249 100644
--- a/pkgs/applications/video/mpv/scripts/youtube-chat.nix
+++ b/pkgs/applications/video/mpv/scripts/youtube-chat.nix
@@ -24,12 +24,7 @@ buildLua {
     runHook postInstall
   '';
 
-  passthru.extraWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [ yt-dlp ])
-  ];
+  runtime-dependencies = [ yt-dlp ];
 
   meta = {
     description = "MPV script to overlay youtube chat on top of a video using yt-dlp";
