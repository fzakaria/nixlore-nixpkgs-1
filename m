From: "Bot_wxt1221" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rustdesk: add headless mode support
Date: Sun, 21 Jul 2024 08:38:20 +0000
Message-ID: <328862.patch.9198477a8c26@nixpkgs.nixlore.dev>
In-Reply-To: <328862@nixpkgs.nixlore.dev>
References: <328862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328862/commits/9198477a8c267280143a52c33724b6ef6a2c8012
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                    |  3 +-
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/monitoring/rustdesk.nix  | 62 +++++++++++++++++++
 3 files changed, 65 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/monitoring/rustdesk.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 36a1a054fea9..ca783c50c037 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -356,7 +356,7 @@ in
       rstudio-server = 324;
       localtimed = 325;
       automatic-timezoned = 326;
-
+      rustdesk = 327;
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
       nixbld = 30000; # start of range of uids
@@ -666,6 +666,7 @@ in
       rstudio-server = 324;
       localtimed = 325;
       automatic-timezoned = 326;
+      rustdesk = 327;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 30a11980b7b6..b1c03f8c0309 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -903,6 +903,7 @@
   ./services/monitoring/riemann-dash.nix
   ./services/monitoring/riemann-tools.nix
   ./services/monitoring/riemann.nix
+  ./services/monitoring/rustdesk.nix
   ./services/monitoring/rustdesk-server.nix
   ./services/monitoring/scollector.nix
   ./services/monitoring/scrutiny.nix
diff --git a/nixos/modules/services/monitoring/rustdesk.nix b/nixos/modules/services/monitoring/rustdesk.nix
new file mode 100644
index 000000000000..4591bb4dabea
--- /dev/null
+++ b/nixos/modules/services/monitoring/rustdesk.nix
@@ -0,0 +1,62 @@
+{ config, lib, pkgs, ... }:
+
+let
+
+  cfg = config.services.rustdesk;
+
+in {
+
+  options = {
+
+    services.rustdesk.enable = lib.mkEnableOption "Rustdesk daemon";
+    services.rustdesk.package = lib.mkPackageOption pkgs "rustdesk" { };
+    services.rustdesk = {
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "rustdesk";
+        description = ''
+          rustdesk User.
+        '';
+      };
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "rustdesk";
+        description = ''
+          rustdesk group. Users who want to use `rustdesk` need to be part of this group.
+        '';
+      };
+    };
+  };
+  config = lib.mkIf cfg.enable {
+    users.groups.${cfg.group} = { gid = config.ids.gids.rustdesk; };
+    users.users.${cfg.user} = {
+      description = "Rustdesk user";
+      uid = config.ids.uids.rustdesk;
+      group = cfg.group;
+    };
+    systemd.services.rustdesk = {
+      enable = true;
+      description = "rustdesk";
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} --service";
+        ExecStop = "{pkgs.coreutils}/bin/kill -9 $(cat /run/rustdesk.pid)";
+        PIDFile = "/run/rustdesk.pid";
+        KillMode = "mixed";
+        TimeoutStopSec = "30";
+        LimitNOFILE = "100000";
+        User = cfg.user;
+        Group = cfg.group;
+        WorkingDirectory = "";
+        StateDirectory = "";
+        StateDirectoryMode = "0770";
+        ProtectSystem = "strict";
+        ProtectHome = "read-only";
+        PrivateTmp = "yes";
+        RemoveIPC = "yes";
+      };
+      wantedBy = [ "multi-user.target" ];
+      requires = [ "network-online.target" ];
+      after = [ "display-manager.service" ];
+    };
+  };
+}
