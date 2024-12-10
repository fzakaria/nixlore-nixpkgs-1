From: "Kaindl Network" <82705244+kaindlnetwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] earlyoom: Apply security recommendations from package maintainer
Date: Tue, 10 Dec 2024 13:28:24 +0000
Message-ID: <363918.patch.3a0b6a925bb6@nixpkgs.nixlore.dev>
In-Reply-To: <363918@nixpkgs.nixlore.dev>
References: <363918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363918/commits/3a0b6a925bb65fc3636a8504ca7f2da6bc670385
X-GitHub-Login: kaindlnetwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/earlyoom.nix | 71 ++++++++++++++++------
 1 file changed, 52 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index 7e012dee02cb..45f1074b0031 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -149,25 +149,58 @@ in
   config = mkIf cfg.enable {
     services.systembus-notify.enable = mkDefault cfg.enableNotifications;
 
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
     };
   };
+
+  };
 }
