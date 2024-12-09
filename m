From: "Kaindl Network" <82705244+kaindlnetwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Update nixos/modules/services/system/earlyoom.nix
Date: Mon, 09 Dec 2024 14:47:59 +0000
Message-ID: <363597.patch.41d1c50bee4e@nixpkgs.nixlore.dev>
In-Reply-To: <363597@nixpkgs.nixlore.dev>
References: <363597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363597/commits/41d1c50bee4ea195496c11b32346c47db9539ed1
X-GitHub-Login: kaindlnetwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: j-k <dev@j-k.io>
---
 nixos/modules/services/system/earlyoom.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index dc3765fb2b64..c0117bc846d3 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -168,8 +168,14 @@ systemd.services.earlyoom = {
     ++ optionals (cfg.killHook != null) [ "-N ${escapeShellArg cfg.killHook}" ]
     ++ cfg.extraArgs);
 
-    AmbientCapabilities = "CAP_KILL CAP_IPC_LOCK";
-    CapabilityBoundingSet = "CAP_KILL CAP_IPC_LOCK";
+    AmbientCapabilities =  [
+      "CAP_KILL"
+      "CAP_IPC_LOCK"
+    ];
+    CapabilityBoundingSet = [
+      "CAP_KILL"
+      "CAP_IPC_LOCK"
+    ];
     Nice = "-20";
     OOMScoreAdjust = "-100";
     Restart = "always";
