From: "Kaindl Network" <82705244+kaindlnetwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] Update earlyoom.nix
Date: Mon, 09 Dec 2024 14:47:56 +0000
Message-ID: <363597.patch.9b9562a50a13@nixpkgs.nixlore.dev>
In-Reply-To: <363597@nixpkgs.nixlore.dev>
References: <363597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363597/commits/9b9562a50a13a68c63c27849a8c1f2cd35ab4303
X-GitHub-Login: kaindlnetwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My pull request may not be the most elegant, but it implements the security restrictions recommended by the package maintainer.
---
 nixos/modules/services/system/earlyoom.nix | 26 ++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index 7e012dee02cb..0d9fa1f73f48 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -149,6 +149,32 @@ in
   config = mkIf cfg.enable {
     services.systembus-notify.enable = mkDefault cfg.enableNotifications;
 
+    systemd.services.earlyoom.serviceConfig.AmbientCapabilities = "CAP_KILL CAP_IPC_LOCK";
+    systemd.services.earlyoom.serviceConfig.CapabilityBoundingSet = "CAP_KILL CAP_IPC_LOCK";
+    systemd.services.earlyoom.serviceConfig.Nice = "-20";
+    systemd.services.earlyoom.serviceConfig.OOMScoreAdjust="-100";
+    systemd.services.earlyoom.serviceConfig.Restart="always";
+    systemd.services.earlyoom.serviceConfig.TasksMax = "10";
+    systemd.services.earlyoom.serviceConfig.MemoryMax = "50M";
+    systemd.services.earlyoom.serviceConfig.DynamicUser = "true";
+    systemd.services.earlyoom.serviceConfig.ProtectSystem = "strict";
+    systemd.services.earlyoom.serviceConfig.ProtectHome = "true";
+    systemd.services.earlyoom.serviceConfig.PrivateDevices = "true";
+    systemd.services.earlyoom.serviceConfig.ProtectClock = "true";
+    systemd.services.earlyoom.serviceConfig.ProtectHostname = "true";
+    systemd.services.earlyoom.serviceConfig.ProtectKernelLogs = "true";
+    systemd.services.earlyoom.serviceConfig.ProtectKernelModules = "true";
+    systemd.services.earlyoom.serviceConfig.ProtectKernelTunables = "true";
+    systemd.services.earlyoom.serviceConfig.ProtectControlGroups = "true";
+    systemd.services.earlyoom.serviceConfig.RestrictNamespaces = "true";
+    systemd.services.earlyoom.serviceConfig.RestrictRealtime = "true";
+    systemd.services.earlyoom.serviceConfig.LockPersonality = "true";
+    systemd.services.earlyoom.serviceConfig.PrivateNetwork = "true";
+    systemd.services.earlyoom.serviceConfig.IPAddressDeny = "true";
+    systemd.services.earlyoom.serviceConfig.RestrictAddressFamilies = "AF_UNIX";
+    systemd.services.earlyoom.serviceConfig.SystemCallArchitectures = "native";
+    systemd.services.earlyoom.serviceConfig.SystemCallFilter = ["@system-service" "~@resources @privileged" ];
+
     systemd.services.earlyoom = {
       description = "Early OOM Daemon for Linux";
       wantedBy = [ "multi-user.target" ];
