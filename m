From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mpvScripts.twitch-chat: refactor using buildLua's `runtime-dependencies`
Date: Sun, 09 Mar 2025 15:51:35 +0000
Message-ID: <388458.patch.e67cceafda6d@nixpkgs.nixlore.dev>
In-Reply-To: <388458@nixpkgs.nixlore.dev>
References: <388458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388458/commits/e67cceafda6d130a82c11bbaad09bd857352ded0
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/twitch-chat.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/twitch-chat.nix b/pkgs/applications/video/mpv/scripts/twitch-chat.nix
index 2bce83b95bcf..35f369cf54a2 100644
--- a/pkgs/applications/video/mpv/scripts/twitch-chat.nix
+++ b/pkgs/applications/video/mpv/scripts/twitch-chat.nix
@@ -22,12 +22,7 @@ buildLua (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.extraWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [ curl ])
-  ];
+  runtime-dependencies = [ curl ];
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version=branch" ];
