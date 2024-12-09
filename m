From: "Kaindl Network" <82705244+kaindlnetwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] Update earlyoom.nix
Date: Mon, 09 Dec 2024 14:48:04 +0000
Message-ID: <363597.patch.76d00686374f@nixpkgs.nixlore.dev>
In-Reply-To: <363597@nixpkgs.nixlore.dev>
References: <363597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363597/commits/76d00686374f3e6443924c9dc78f6707a0681206
X-GitHub-Login: kaindlnetwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The indentation from a previous commit has been corrected.
---
 nixos/modules/services/system/earlyoom.nix | 102 ++++++++++-----------
 1 file changed, 51 insertions(+), 51 deletions(-)

diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index f932cc4be211..debc0b7972fd 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -149,58 +149,58 @@ in
   config = mkIf cfg.enable {
     services.systembus-notify.enable = mkDefault cfg.enableNotifications;
 
-systemd.services.earlyoom = {
-  description = "Early OOM Daemon for Linux";
-  wantedBy = [ "multi-user.target" ];
-  path = optionals cfg.enableNotifications [ pkgs.dbus ];
-  serviceConfig = {
-    StandardError = "journal";
-    ExecStart = concatStringsSep " " ([
-      "${lib.getExe cfg.package}"
-      ("-m ${toString cfg.freeMemThreshold}"
-       + optionalString (cfg.freeMemKillThreshold != null) ",${toString cfg.freeMemKillThreshold}")
-      ("-s ${toString cfg.freeSwapThreshold}"
-       + optionalString (cfg.freeSwapKillThreshold != null) ",${toString cfg.freeSwapKillThreshold}")
-      "-r ${toString cfg.reportInterval}"
-    ]
-    ++ optionals cfg.enableDebugInfo [ "-d" ]
-    ++ optionals cfg.enableNotifications [ "-n" ]
-    ++ optionals (cfg.killHook != null) [ "-N ${escapeShellArg cfg.killHook}" ]
-    ++ cfg.extraArgs);
-
-    AmbientCapabilities =  [
-      "CAP_KILL"
-      "CAP_IPC_LOCK"
-    ];
-    CapabilityBoundingSet = [
-      "CAP_KILL"
-      "CAP_IPC_LOCK"
-    ];
-    Nice = -20;
-    OOMScoreAdjust = -100;
-    Restart = "always";
-    TasksMax = 10;
-    MemoryMax = "50M";
-    DynamicUser = true;
-    ProtectSystem = "strict";
-    ProtectHome = true;
-    PrivateDevices = true;
-    ProtectClock = true;
-    ProtectHostname = true;
-    ProtectKernelLogs = true;
-    ProtectKernelModules = true;
-    ProtectKernelTunables = true;
-    ProtectControlGroups = true;
-    RestrictNamespaces = true;
-    RestrictRealtime = true;
-    LockPersonality = true;
-    PrivateNetwork = true;
-    IPAddressDeny = true;
-    RestrictAddressFamilies = "AF_UNIX";
-    SystemCallArchitectures = "native";
-    SystemCallFilter = ["@system-service" "~@resources @privileged"];
+  systemd.services.earlyoom = {
+    description = "Early OOM Daemon for Linux";
+    wantedBy = [ "multi-user.target" ];
+    path = optionals cfg.enableNotifications [ pkgs.dbus ];
+    serviceConfig = {
+      StandardError = "journal";
+      ExecStart = concatStringsSep " " ([
+        "${lib.getExe cfg.package}"
+        ("-m ${toString cfg.freeMemThreshold}"
+         + optionalString (cfg.freeMemKillThreshold != null) ",${toString cfg.freeMemKillThreshold}")
+        ("-s ${toString cfg.freeSwapThreshold}"
+         + optionalString (cfg.freeSwapKillThreshold != null) ",${toString cfg.freeSwapKillThreshold}")
+        "-r ${toString cfg.reportInterval}"
+      ]
+      ++ optionals cfg.enableDebugInfo [ "-d" ]
+      ++ optionals cfg.enableNotifications [ "-n" ]
+      ++ optionals (cfg.killHook != null) [ "-N ${escapeShellArg cfg.killHook}" ]
+      ++ cfg.extraArgs);
+  
+      AmbientCapabilities =  [
+        "CAP_KILL"
+        "CAP_IPC_LOCK"
+      ];
+      CapabilityBoundingSet = [
+        "CAP_KILL"
+        "CAP_IPC_LOCK"
+      ];
+      Nice = -20;
+      OOMScoreAdjust = -100;
+      Restart = "always";
+      TasksMax = 10;
+      MemoryMax = "50M";
+      DynamicUser = true;
+      ProtectSystem = "strict";
+      ProtectHome = true;
+      PrivateDevices = true;
+      ProtectClock = true;
+      ProtectHostname = true;
+      ProtectKernelLogs = true;
+      ProtectKernelModules = true;
+      ProtectKernelTunables = true;
+      ProtectControlGroups = true;
+      RestrictNamespaces = true;
+      RestrictRealtime = true;
+      LockPersonality = true;
+      PrivateNetwork = true;
+      IPAddressDeny = true;
+      RestrictAddressFamilies = "AF_UNIX";
+      SystemCallArchitectures = "native";
+      SystemCallFilter = ["@system-service" "~@resources @privileged"];
+    };
   };
-};
 
   };
 }
