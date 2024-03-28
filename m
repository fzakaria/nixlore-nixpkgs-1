From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/archisteamfarm: fix empty check for bots
Date: Thu, 28 Mar 2024 06:06:10 +0000
Message-ID: <299656.patch.c79bb39f813b@nixpkgs.nixlore.dev>
In-Reply-To: <299656@nixpkgs.nixlore.dev>
References: <299656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299656/commits/c79bb39f813b0668bc5e79ecfd6278166f49f552
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/archisteamfarm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/games/archisteamfarm.nix b/nixos/modules/services/games/archisteamfarm.nix
index 4bb7234f430f..be3f72829239 100644
--- a/nixos/modules/services/games/archisteamfarm.nix
+++ b/nixos/modules/services/games/archisteamfarm.nix
@@ -255,7 +255,7 @@ in
               ln -fs ${ipc-config} config/IPC.config
             ''}
 
-            ${lib.optionalString (cfg.ipcSettings != {}) ''
+            ${lib.optionalString (cfg.bots != {}) ''
               ln -fs ${createBotsScript}/* config/
             ''}
 
