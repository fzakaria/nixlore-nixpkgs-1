From: "Kaindl Network" <82705244+kaindlnetwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Update earlyoom.nix
Date: Mon, 09 Dec 2024 14:47:58 +0000
Message-ID: <363597.patch.3d0f3bd981df@nixpkgs.nixlore.dev>
In-Reply-To: <363597@nixpkgs.nixlore.dev>
References: <363597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363597/commits/3d0f3bd981dfc122110c36df256df64c8a1c235f
X-GitHub-Login: kaindlnetwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed Trailing whitespace
---
 nixos/modules/services/system/earlyoom.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index 3248a45e880a..dc3765fb2b64 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -155,17 +155,17 @@ systemd.services.earlyoom = {
   path = optionals cfg.enableNotifications [ pkgs.dbus ];
   serviceConfig = {
     StandardError = "journal";
-    ExecStart = concatStringsSep " " ([ 
-      "${lib.getExe cfg.package}" 
-      ("-m ${toString cfg.freeMemThreshold}" 
+    ExecStart = concatStringsSep " " ([
+      "${lib.getExe cfg.package}"
+      ("-m ${toString cfg.freeMemThreshold}"
        + optionalString (cfg.freeMemKillThreshold != null) ",${toString cfg.freeMemKillThreshold}")
-      ("-s ${toString cfg.freeSwapThreshold}" 
+      ("-s ${toString cfg.freeSwapThreshold}"
        + optionalString (cfg.freeSwapKillThreshold != null) ",${toString cfg.freeSwapKillThreshold}")
       "-r ${toString cfg.reportInterval}"
-    ] 
-    ++ optionals cfg.enableDebugInfo [ "-d" ] 
-    ++ optionals cfg.enableNotifications [ "-n" ] 
-    ++ optionals (cfg.killHook != null) [ "-N ${escapeShellArg cfg.killHook}" ] 
+    ]
+    ++ optionals cfg.enableDebugInfo [ "-d" ]
+    ++ optionals cfg.enableNotifications [ "-n" ]
+    ++ optionals (cfg.killHook != null) [ "-N ${escapeShellArg cfg.killHook}" ]
     ++ cfg.extraArgs);
 
     AmbientCapabilities = "CAP_KILL CAP_IPC_LOCK";
