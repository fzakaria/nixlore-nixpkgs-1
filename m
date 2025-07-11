From: "@norpol" <2230917+norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/netdata: make package more aligned with upstream
Date: Fri, 11 Jul 2025 20:23:59 +0000
Message-ID: <424414.patch.3a5544302eac@nixpkgs.nixlore.dev>
In-Reply-To: <424414@nixpkgs.nixlore.dev>
References: <424414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424414/commits/3a5544302eacf5beeddaf390c4a1c5af0d50c8ef
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/netdata.nix | 24 +++++++++++++++----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 237ee3ea68b5..0dc7081aaf2b 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -292,6 +292,7 @@ in
       };
     };
 
+    # nix repackaged variant of https://github.com/netdata/netdata/blob/826d60df4287c0e3b2798c456c103f024d8c46c3/system/systemd/netdata.service.in
     systemd.services.netdata = {
       description = "Real time performance monitoring";
       after = [
@@ -342,21 +343,20 @@ in
           NETDATA_CLAIM_TOKEN="$(cat "$CREDENTIALS_DIRECTORY/token")"
           echo "Loaded NETDATA_CLAIM_TOKEN into env"
         '')
-        "exec netdata -P /run/netdata/netdata.pid -D -c /etc/netdata/netdata.conf"
+        "exec netdata -D"
       ];
       serviceConfig = {
+        LogNamespace = lib.optionalAttrs (cfg.package.withSystemdJournal) "netdata";
         ExecReload = "${pkgs.util-linux}/bin/kill -s HUP -s USR1 -s USR2 $MAINPID";
-        ExecStartPost = pkgs.writeShellScript "wait-for-netdata-up" ''
-          while [ "$(${cfg.package}/bin/netdatacli ping)" != pong ]; do sleep 0.5; done
-        '';
-
         TimeoutStopSec = cfg.deadlineBeforeStopSec;
+        CPUSchedulingPolicy = "batch";
         Restart = "on-failure";
         # User and group
         User = cfg.user;
         Group = cfg.group;
         # Performance
         LimitNOFILE = "30000";
+        Nice = 0;
         # Runtime directory and mode
         RuntimeDirectory = "netdata";
         RuntimeDirectoryMode = "0750";
@@ -399,6 +399,20 @@ in
         PrivateTmp = true;
         ProtectControlGroups = true;
         PrivateMounts = true;
+        ReadWriteDirectories = lib.optional config.services.postfix.enable [
+          "-/var/spool/postfix/maildrop"
+        ];
+        # https://github.com/netdata/netdata/issues/14238
+        BindReadOnlyPaths = map (p: "-/proc/" + p) [
+          "cpuinfo"
+          "diskstats"
+          "loadavg"
+          "meminfo"
+          "slabinfo"
+          "stat"
+          "swapsstat"
+          "uptime"
+        ];
       }
       // (lib.optionalAttrs (cfg.claimTokenFile != null) {
         LoadCredential = [ "token:${cfg.claimTokenFile}" ];
