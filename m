From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mpvScripts.youtube-chat: fix improper use of `scriptPath`
Date: Sun, 09 Mar 2025 17:09:03 +0000
Message-ID: <388473.patch.5f3f7bd9a34a@nixpkgs.nixlore.dev>
In-Reply-To: <388473@nixpkgs.nixlore.dev>
References: <388473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388473/commits/5f3f7bd9a34ae16301da5450052dddb679cd75b3
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/youtube-chat.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/youtube-chat.nix b/pkgs/applications/video/mpv/scripts/youtube-chat.nix
index e1230dd45249..f9688efcd978 100644
--- a/pkgs/applications/video/mpv/scripts/youtube-chat.nix
+++ b/pkgs/applications/video/mpv/scripts/youtube-chat.nix
@@ -16,13 +16,8 @@ buildLua {
     hash = "sha256-uZC7iDYqLUuXnqSLke4j6rLoufc/vFTE6Ehnpu//dxY=";
   };
 
-  scriptPath = "youtube-chat";
-
-  installPhase = ''
-    runHook preInstall
-    install -D -t $out/share/mpv/scripts/youtube-chat main.lua
-    runHook postInstall
-  '';
+  scriptPath = ".";
+  passthru.scriptName = "youtube-chat";
 
   runtime-dependencies = [ yt-dlp ];
 
