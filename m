From: "lschuetze" <lschuetze@mpi-sws.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] sabnzbd: (prep) move module to subdir
Date: Thu, 12 Jun 2025 14:41:53 +0000
Message-ID: <416165.patch.67c80a41b2f1@nixpkgs.nixlore.dev>
In-Reply-To: <416165@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165/commits/67c80a41b2f1dd989b57783a101adc56bae06a7b
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  2 +-
 nixos/modules/services/networking/sabnzbd.nix | 88 -------------------
 .../services/networking/sabnzbd/default.nix   | 88 +++++++++++++++++++
 3 files changed, 89 insertions(+), 89 deletions(-)
 delete mode 100644 nixos/modules/services/networking/sabnzbd.nix
 create mode 100644 nixos/modules/services/networking/sabnzbd/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8754c3a0ad2c..ec75a92c9f1b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1316,7 +1316,7 @@
   ./services/networking/routinator.nix
   ./services/networking/rpcbind.nix
   ./services/networking/rxe.nix
-  ./services/networking/sabnzbd.nix
+  ./services/networking/sabnzbd
   ./services/networking/scion/scion-control.nix
   ./services/networking/scion/scion-daemon.nix
   ./services/networking/scion/scion-dispatcher.nix
diff --git a/nixos/modules/services/networking/sabnzbd.nix b/nixos/modules/services/networking/sabnzbd.nix
deleted file mode 100644
index 346dc95bc254..000000000000
--- a/nixos/modules/services/networking/sabnzbd.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-with lib;
-
-let
-
-  cfg = config.services.sabnzbd;
-  inherit (pkgs) sabnzbd;
-
-in
-
-{
-
-  ###### interface
-
-  options = {
-    services.sabnzbd = {
-      enable = mkEnableOption "the sabnzbd server";
-
-      package = mkPackageOption pkgs "sabnzbd" { };
-
-      configFile = mkOption {
-        type = types.path;
-        default = "/var/lib/sabnzbd/sabnzbd.ini";
-        description = "Path to config file.";
-      };
-
-      user = mkOption {
-        default = "sabnzbd";
-        type = types.str;
-        description = "User to run the service as";
-      };
-
-      group = mkOption {
-        type = types.str;
-        default = "sabnzbd";
-        description = "Group to run the service as";
-      };
-
-      openFirewall = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Open ports in the firewall for the sabnzbd web interface
-        '';
-      };
-    };
-  };
-
-  ###### implementation
-
-  config = mkIf cfg.enable {
-    users.users = mkIf (cfg.user == "sabnzbd") {
-      sabnzbd = {
-        uid = config.ids.uids.sabnzbd;
-        group = cfg.group;
-        description = "sabnzbd user";
-      };
-    };
-
-    users.groups = mkIf (cfg.group == "sabnzbd") {
-      sabnzbd.gid = config.ids.gids.sabnzbd;
-    };
-
-    systemd.services.sabnzbd = {
-      description = "sabnzbd server";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-      serviceConfig = {
-        Type = "forking";
-        GuessMainPID = "no";
-        User = cfg.user;
-        Group = cfg.group;
-        StateDirectory = "sabnzbd";
-        ExecStart = "${lib.getBin cfg.package}/bin/sabnzbd -d -f ${cfg.configFile}";
-      };
-    };
-
-    networking.firewall = mkIf cfg.openFirewall {
-      allowedTCPPorts = [ 8080 ];
-    };
-  };
-}
diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
new file mode 100644
index 000000000000..346dc95bc254
--- /dev/null
+++ b/nixos/modules/services/networking/sabnzbd/default.nix
@@ -0,0 +1,88 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+with lib;
+
+let
+
+  cfg = config.services.sabnzbd;
+  inherit (pkgs) sabnzbd;
+
+in
+
+{
+
+  ###### interface
+
+  options = {
+    services.sabnzbd = {
+      enable = mkEnableOption "the sabnzbd server";
+
+      package = mkPackageOption pkgs "sabnzbd" { };
+
+      configFile = mkOption {
+        type = types.path;
+        default = "/var/lib/sabnzbd/sabnzbd.ini";
+        description = "Path to config file.";
+      };
+
+      user = mkOption {
+        default = "sabnzbd";
+        type = types.str;
+        description = "User to run the service as";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "sabnzbd";
+        description = "Group to run the service as";
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Open ports in the firewall for the sabnzbd web interface
+        '';
+      };
+    };
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+    users.users = mkIf (cfg.user == "sabnzbd") {
+      sabnzbd = {
+        uid = config.ids.uids.sabnzbd;
+        group = cfg.group;
+        description = "sabnzbd user";
+      };
+    };
+
+    users.groups = mkIf (cfg.group == "sabnzbd") {
+      sabnzbd.gid = config.ids.gids.sabnzbd;
+    };
+
+    systemd.services.sabnzbd = {
+      description = "sabnzbd server";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      serviceConfig = {
+        Type = "forking";
+        GuessMainPID = "no";
+        User = cfg.user;
+        Group = cfg.group;
+        StateDirectory = "sabnzbd";
+        ExecStart = "${lib.getBin cfg.package}/bin/sabnzbd -d -f ${cfg.configFile}";
+      };
+    };
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ 8080 ];
+    };
+  };
+}
