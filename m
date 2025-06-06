From: "Rick Yang" <rick68@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] softether: fix bugs for NixOS 25.05
Date: Fri, 06 Jun 2025 10:05:37 +0000
Message-ID: <414481.patch.b3c094959cd8@nixpkgs.nixlore.dev>
In-Reply-To: <414481@nixpkgs.nixlore.dev>
References: <414481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414481/commits/b3c094959cd8ac09dc3a5fed29159f5ec87c1bdf
X-GitHub-Login: rick68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/softether.nix | 100 ++++++++++++------
 1 file changed, 70 insertions(+), 30 deletions(-)

diff --git a/nixos/modules/services/networking/softether.nix b/nixos/modules/services/networking/softether.nix
index 2e3de3c26d48..30510c95467d 100644
--- a/nixos/modules/services/networking/softether.nix
+++ b/nixos/modules/services/networking/softether.nix
@@ -67,36 +67,47 @@ in
       {
         environment.systemPackages = [ package ];
 
-        systemd.services.softether-init = {
-          description = "SoftEther VPN services initial task";
-          wantedBy = [ "network.target" ];
-          serviceConfig = {
-            Type = "oneshot";
-            RemainAfterExit = false;
-          };
-          script = ''
-            for d in vpnserver vpnbridge vpnclient vpncmd; do
-                if ! test -e ${cfg.dataDir}/$d; then
-                    ${pkgs.coreutils}/bin/mkdir -m0700 -p ${cfg.dataDir}/$d
-                    install -m0600 ${package}${cfg.dataDir}/$d/hamcore.se2 ${cfg.dataDir}/$d/hamcore.se2
-                fi
-            done
-            rm -rf ${cfg.dataDir}/vpncmd/vpncmd
-            ln -s ${package}${cfg.dataDir}/vpncmd/vpncmd ${cfg.dataDir}/vpncmd/vpncmd
-          '';
-        };
+        systemd.tmpfiles.rules = [
+          "d  ${cfg.dataDir}/vpnserver             700 root root"
+          "L+ ${cfg.dataDir}/vpnserver/hamcore.se2 -   -    -     - ${package}${cfg.dataDir}/vpnserver/hamcore.se2"
+          "L+ ${cfg.dataDir}/vpnserver/vpnserver   -   -    -     - ${package}${cfg.dataDir}/vpnserver/vpnserver"
+          "d  ${cfg.dataDir}/vpnbridge             700 root root"
+          "L+ ${cfg.dataDir}/vpnbridge/hamcore.se2 -   -    -     - ${package}${cfg.dataDir}/vpnbridge/hamcore.se2"
+          "L+ ${cfg.dataDir}/vpnbridge/vpnbridge   -   -    -     - ${package}${cfg.dataDir}/vpnbridge/vpnbridge"
+          "d  ${cfg.dataDir}/vpnclient             700 root root"
+          "L+ ${cfg.dataDir}/vpnclient/hamcore.se2 -   -    -     - ${package}${cfg.dataDir}/vpnclient/hamcore.se2"
+          "L+ ${cfg.dataDir}/vpnclient/vpnclient   -   -    -     - ${package}${cfg.dataDir}/vpnclient/vpnclient"
+          "d  ${cfg.dataDir}/vpncmd                700 root root"
+          "L+ ${cfg.dataDir}/vpncmd/hamcore.se2    -   -    -     - ${package}${cfg.dataDir}/vpncmd/hamcore.se2"
+          "L+ ${cfg.dataDir}/vpncmd/vpncmd         -   -    -     - ${package}${cfg.dataDir}/vpncmd/vpncmd"
+        ];
       }
 
       (mkIf cfg.vpnserver.enable {
         systemd.services.vpnserver = {
           description = "SoftEther VPN Server";
-          after = [ "softether-init.service" ];
-          requires = [ "softether-init.service" ];
           wantedBy = [ "network.target" ];
           serviceConfig = {
             Type = "forking";
-            ExecStart = "${package}/bin/vpnserver start";
-            ExecStop = "${package}/bin/vpnserver stop";
+            ExecStart = "${cfg.dataDir}/vpnserver/vpnserver start";
+            ExecStop = "${cfg.dataDir}/vpnserver/vpnserver stop";
+            Restart = "on-failure";
+
+            # Hardening
+            PrivateTmp = true;
+            ProtectHome = true;
+            ProtectSystem = "full";
+            ReadOnlyPaths = "/";
+            ReadWritePaths = "${cfg.dataDir}/vpnserver";
+            CapabilityBoundingSet = [
+              "CAP_NET_ADMIN"
+              "CAP_NET_BIND_SERVICE"
+              "CAP_NET_BROADCAST"
+              "CAP_NET_RAW"
+              "CAP_SYS_NICE"
+              "CAP_SYSLOG"
+              "CAP_SETUID"
+            ];
           };
           preStart = ''
             rm -rf ${cfg.dataDir}/vpnserver/vpnserver
@@ -111,13 +122,28 @@ in
       (mkIf cfg.vpnbridge.enable {
         systemd.services.vpnbridge = {
           description = "SoftEther VPN Bridge";
-          after = [ "softether-init.service" ];
-          requires = [ "softether-init.service" ];
           wantedBy = [ "network.target" ];
           serviceConfig = {
             Type = "forking";
-            ExecStart = "${package}/bin/vpnbridge start";
-            ExecStop = "${package}/bin/vpnbridge stop";
+            ExecStart = "${cfg.dataDir}/vpnbridge/vpnbridge start";
+            ExecStop = "${cfg.dataDir}/vpnbridge/vpnbridge stop";
+            Restart = "on-failure";
+
+            # Hardening
+            PrivateTmp = true;
+            ProtectHome = true;
+            ProtectSystem = "full";
+            ReadOnlyPaths = "/";
+            ReadWritePaths = "${cfg.dataDir}/vpnbridge";
+            CapabilityBoundingSet = [
+              "CAP_NET_ADMIN"
+              "CAP_NET_BIND_SERVICE"
+              "CAP_NET_BROADCAST"
+              "CAP_NET_RAW"
+              "CAP_SYS_NICE"
+              "CAP_SYSLOG"
+              "CAP_SETUID"
+            ];
           };
           preStart = ''
             rm -rf ${cfg.dataDir}/vpnbridge/vpnbridge
@@ -132,13 +158,27 @@ in
       (mkIf cfg.vpnclient.enable {
         systemd.services.vpnclient = {
           description = "SoftEther VPN Client";
-          after = [ "softether-init.service" ];
-          requires = [ "softether-init.service" ];
           wantedBy = [ "network.target" ];
           serviceConfig = {
             Type = "forking";
-            ExecStart = "${package}/bin/vpnclient start";
-            ExecStop = "${package}/bin/vpnclient stop";
+            ExecStart = "${cfg.dataDir}/vpnclient/vpnclient start";
+            ExecStop = "${cfg.dataDir}/vpnclient/vpnclient stop";
+            Restart = "on-failure";
+
+            # Hardening
+            PrivateTmp = true;
+            ProtectHome = true;
+            ProtectSystem = "full";
+            ReadWritePaths = "${cfg.dataDir}/vpnclient";
+            CapabilityBoundingSet = [
+              "CAP_NET_ADMIN"
+              "CAP_NET_BIND_SERVICE"
+              "CAP_NET_BROADCAST"
+              "CAP_NET_RAW"
+              "CAP_SYS_NICE"
+              "CAP_SYSLOG"
+              "CAP_SETUID"
+            ];
           };
           preStart = ''
             rm -rf ${cfg.dataDir}/vpnclient/vpnclient
