From: "Kaindl Network" <82705244+kaindlnetwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] Update earlyoom.nix
Date: Mon, 09 Dec 2024 14:47:57 +0000
Message-ID: <363597.patch.4393c2b21c38@nixpkgs.nixlore.dev>
In-Reply-To: <363597@nixpkgs.nixlore.dev>
References: <363597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363597/commits/4393c2b21c38663bdb4e54606fc23a827c3926a4
X-GitHub-Login: kaindlnetwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged both systemd blocks to one single
---
 nixos/modules/services/system/earlyoom.nix | 93 +++++++++++-----------
 1 file changed, 47 insertions(+), 46 deletions(-)

diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index 0d9fa1f73f48..3248a45e880a 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -149,51 +149,52 @@ in
   config = mkIf cfg.enable {
     services.systembus-notify.enable = mkDefault cfg.enableNotifications;
 
-    systemd.services.earlyoom.serviceConfig.AmbientCapabilities = "CAP_KILL CAP_IPC_LOCK";
-    systemd.services.earlyoom.serviceConfig.CapabilityBoundingSet = "CAP_KILL CAP_IPC_LOCK";
-    systemd.services.earlyoom.serviceConfig.Nice = "-20";
-    systemd.services.earlyoom.serviceConfig.OOMScoreAdjust="-100";
-    systemd.services.earlyoom.serviceConfig.Restart="always";
-    systemd.services.earlyoom.serviceConfig.TasksMax = "10";
-    systemd.services.earlyoom.serviceConfig.MemoryMax = "50M";
-    systemd.services.earlyoom.serviceConfig.DynamicUser = "true";
-    systemd.services.earlyoom.serviceConfig.ProtectSystem = "strict";
-    systemd.services.earlyoom.serviceConfig.ProtectHome = "true";
-    systemd.services.earlyoom.serviceConfig.PrivateDevices = "true";
-    systemd.services.earlyoom.serviceConfig.ProtectClock = "true";
-    systemd.services.earlyoom.serviceConfig.ProtectHostname = "true";
-    systemd.services.earlyoom.serviceConfig.ProtectKernelLogs = "true";
-    systemd.services.earlyoom.serviceConfig.ProtectKernelModules = "true";
-    systemd.services.earlyoom.serviceConfig.ProtectKernelTunables = "true";
-    systemd.services.earlyoom.serviceConfig.ProtectControlGroups = "true";
-    systemd.services.earlyoom.serviceConfig.RestrictNamespaces = "true";
-    systemd.services.earlyoom.serviceConfig.RestrictRealtime = "true";
-    systemd.services.earlyoom.serviceConfig.LockPersonality = "true";
-    systemd.services.earlyoom.serviceConfig.PrivateNetwork = "true";
-    systemd.services.earlyoom.serviceConfig.IPAddressDeny = "true";
-    systemd.services.earlyoom.serviceConfig.RestrictAddressFamilies = "AF_UNIX";
-    systemd.services.earlyoom.serviceConfig.SystemCallArchitectures = "native";
-    systemd.services.earlyoom.serviceConfig.SystemCallFilter = ["@system-service" "~@resources @privileged" ];
-
-    systemd.services.earlyoom = {
-      description = "Early OOM Daemon for Linux";
-      wantedBy = [ "multi-user.target" ];
-      path = optionals cfg.enableNotifications [ pkgs.dbus ];
-      serviceConfig = {
-        StandardError = "journal";
-        ExecStart = concatStringsSep " " ([
-          "${lib.getExe cfg.package}"
-          ("-m ${toString cfg.freeMemThreshold}"
-           + optionalString (cfg.freeMemKillThreshold != null) ",${toString cfg.freeMemKillThreshold}")
-          ("-s ${toString cfg.freeSwapThreshold}"
-           + optionalString (cfg.freeSwapKillThreshold != null) ",${toString cfg.freeSwapKillThreshold}")
-          "-r ${toString cfg.reportInterval}"
-        ]
-        ++ optionals cfg.enableDebugInfo [ "-d" ]
-        ++ optionals cfg.enableNotifications [ "-n" ]
-        ++ optionals (cfg.killHook != null) [ "-N ${escapeShellArg cfg.killHook}" ]
-        ++ cfg.extraArgs);
-      };
-    };
+systemd.services.earlyoom = {
+  description = "Early OOM Daemon for Linux";
+  wantedBy = [ "multi-user.target" ];
+  path = optionals cfg.enableNotifications [ pkgs.dbus ];
+  serviceConfig = {
+    StandardError = "journal";
+    ExecStart = concatStringsSep " " ([ 
+      "${lib.getExe cfg.package}" 
+      ("-m ${toString cfg.freeMemThreshold}" 
+       + optionalString (cfg.freeMemKillThreshold != null) ",${toString cfg.freeMemKillThreshold}")
+      ("-s ${toString cfg.freeSwapThreshold}" 
+       + optionalString (cfg.freeSwapKillThreshold != null) ",${toString cfg.freeSwapKillThreshold}")
+      "-r ${toString cfg.reportInterval}"
+    ] 
+    ++ optionals cfg.enableDebugInfo [ "-d" ] 
+    ++ optionals cfg.enableNotifications [ "-n" ] 
+    ++ optionals (cfg.killHook != null) [ "-N ${escapeShellArg cfg.killHook}" ] 
+    ++ cfg.extraArgs);
+
+    AmbientCapabilities = "CAP_KILL CAP_IPC_LOCK";
+    CapabilityBoundingSet = "CAP_KILL CAP_IPC_LOCK";
+    Nice = "-20";
+    OOMScoreAdjust = "-100";
+    Restart = "always";
+    TasksMax = "10";
+    MemoryMax = "50M";
+    DynamicUser = "true";
+    ProtectSystem = "strict";
+    ProtectHome = "true";
+    PrivateDevices = "true";
+    ProtectClock = "true";
+    ProtectHostname = "true";
+    ProtectKernelLogs = "true";
+    ProtectKernelModules = "true";
+    ProtectKernelTunables = "true";
+    ProtectControlGroups = "true";
+    RestrictNamespaces = "true";
+    RestrictRealtime = "true";
+    LockPersonality = "true";
+    PrivateNetwork = "true";
+    IPAddressDeny = "true";
+    RestrictAddressFamilies = "AF_UNIX";
+    SystemCallArchitectures = "native";
+    SystemCallFilter = ["@system-service" "~@resources @privileged"];
+  };
+};
+
   };
 }
