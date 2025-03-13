From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] mpvScripts.twitch-chat: refactor using buildLua's `runtime-dependencies`
Date: Thu, 13 Mar 2025 03:19:09 +0000
Message-ID: <389421.patch.2dbe1334c88b@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/2dbe1334c88b0c9597f7d41b2526f533d50b87f0
X-GitHub-Login: sandptel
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
