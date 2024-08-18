From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] nixos/services.kubo: remove `with lib;`
Date: Sun, 18 Aug 2024 15:34:57 +0000
Message-ID: <335631.patch.8f72002794e3@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/8f72002794e3949f58dc1a667fba027dac2fe821
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/kubo.nix     | 171 +++++++++---------
 1 file changed, 85 insertions(+), 86 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/kubo.nix b/nixos/modules/services/network-filesystems/kubo.nix
index d4ffda7c374e..35efd2ba0a57 100644
--- a/nixos/modules/services/network-filesystems/kubo.nix
+++ b/nixos/modules/services/network-filesystems/kubo.nix
@@ -1,5 +1,4 @@
 { config, lib, pkgs, utils, ... }:
-with lib;
 let
   cfg = config.services.kubo;
 
@@ -35,11 +34,11 @@ let
   '';
 
   kuboFlags = utils.escapeSystemdExecArgs (
-    optional cfg.autoMount "--mount" ++
-    optional cfg.enableGC "--enable-gc" ++
-    optional (cfg.serviceFdlimit != null) "--manage-fdlimit=false" ++
-    optional (cfg.defaultMode == "offline") "--offline" ++
-    optional (cfg.defaultMode == "norouting") "--routing=none" ++
+    lib.optional cfg.autoMount "--mount" ++
+    lib.optional cfg.enableGC "--enable-gc" ++
+    lib.optional (cfg.serviceFdlimit != null) "--manage-fdlimit=false" ++
+    lib.optional (cfg.defaultMode == "offline") "--offline" ++
+    lib.optional (cfg.defaultMode == "norouting") "--routing=none" ++
     cfg.extraFlags
   );
 
@@ -99,78 +98,78 @@ in
 
     services.kubo = {
 
-      enable = mkEnableOption ''
+      enable = lib.mkEnableOption ''
         the Interplanetary File System (WARNING: may cause severe network degradation).
         NOTE: after enabling this option and rebuilding your system, you need to log out
         and back in for the `IPFS_PATH` environment variable to be present in your shell.
         Until you do that, the CLI tools won't be able to talk to the daemon by default
       '';
 
-      package = mkPackageOption pkgs "kubo" { };
+      package = lib.mkPackageOption pkgs "kubo" { };
 
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "ipfs";
         description = "User under which the Kubo daemon runs";
       };
 
-      group = mkOption {
-        type = types.str;
+      group = lib.mkOption {
+        type = lib.types.str;
         default = "ipfs";
         description = "Group under which the Kubo daemon runs";
       };
 
-      dataDir = mkOption {
-        type = types.str;
+      dataDir = lib.mkOption {
+        type = lib.types.str;
         default =
-          if versionAtLeast config.system.stateVersion "17.09"
+          if lib.versionAtLeast config.system.stateVersion "17.09"
           then "/var/lib/ipfs"
           else "/var/lib/ipfs/.ipfs";
-        defaultText = literalExpression ''
-          if versionAtLeast config.system.stateVersion "17.09"
+        defaultText = lib.literalExpression ''
+          if lib.versionAtLeast config.system.stateVersion "17.09"
           then "/var/lib/ipfs"
           else "/var/lib/ipfs/.ipfs"
         '';
         description = "The data dir for Kubo";
       };
 
-      defaultMode = mkOption {
-        type = types.enum [ "online" "offline" "norouting" ];
+      defaultMode = lib.mkOption {
+        type = lib.types.enum [ "online" "offline" "norouting" ];
         default = "online";
         description = "systemd service that is enabled by default";
       };
 
-      autoMount = mkOption {
-        type = types.bool;
+      autoMount = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Whether Kubo should try to mount /ipfs and /ipns at startup.";
       };
 
-      autoMigrate = mkOption {
-        type = types.bool;
+      autoMigrate = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = "Whether Kubo should try to run the fs-repo-migration at startup.";
       };
 
-      enableGC = mkOption {
-        type = types.bool;
+      enableGC = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Whether to enable automatic garbage collection";
       };
 
-      emptyRepo = mkOption {
-        type = types.bool;
+      emptyRepo = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = "If set to false, the repo will be initialized with help files";
       };
 
-      settings = mkOption {
+      settings = lib.mkOption {
         type = lib.types.submodule {
           freeformType = settingsFormat.type;
 
           options = {
-            Addresses.API = mkOption {
-              type = types.oneOf [ types.str (types.listOf types.str) ];
+            Addresses.API = lib.mkOption {
+              type = lib.types.oneOf [ lib.types.str (lib.types.listOf lib.types.str) ];
               default = [ ];
               description = ''
                 Multiaddr or array of multiaddrs describing the address to serve the local HTTP API on.
@@ -180,14 +179,14 @@ in
               '';
             };
 
-            Addresses.Gateway = mkOption {
-              type = types.oneOf [ types.str (types.listOf types.str) ];
+            Addresses.Gateway = lib.mkOption {
+              type = lib.types.oneOf [ lib.types.str (lib.types.listOf lib.types.str) ];
               default = "/ip4/127.0.0.1/tcp/8080";
               description = "Where the IPFS Gateway can be reached";
             };
 
-            Addresses.Swarm = mkOption {
-              type = types.listOf types.str;
+            Addresses.Swarm = lib.mkOption {
+              type = lib.types.listOf lib.types.str;
               default = [
                 "/ip4/0.0.0.0/tcp/4001"
                 "/ip6/::/tcp/4001"
@@ -199,14 +198,14 @@ in
               description = "Where Kubo listens for incoming p2p connections";
             };
 
-            Mounts.IPFS = mkOption {
-              type = types.str;
+            Mounts.IPFS = lib.mkOption {
+              type = lib.types.str;
               default = "/ipfs";
               description = "Where to mount the IPFS namespace to";
             };
 
-            Mounts.IPNS = mkOption {
-              type = types.str;
+            Mounts.IPNS = lib.mkOption {
+              type = lib.types.str;
               default = "/ipns";
               description = "Where to mount the IPNS namespace to";
             };
@@ -230,29 +229,29 @@ in
 
       };
 
-      extraFlags = mkOption {
-        type = types.listOf types.str;
+      extraFlags = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         description = "Extra flags passed to the Kubo daemon";
         default = [ ];
       };
 
-      localDiscovery = mkOption {
-        type = types.bool;
+      localDiscovery = lib.mkOption {
+        type = lib.types.bool;
         description = ''Whether to enable local discovery for the Kubo daemon.
           This will allow Kubo to scan ports on your local network. Some hosting services will ban you if you do this.
         '';
         default = false;
       };
 
-      serviceFdlimit = mkOption {
-        type = types.nullOr types.int;
+      serviceFdlimit = lib.mkOption {
+        type = lib.types.nullOr lib.types.int;
         default = null;
         description = "The fdlimit for the Kubo systemd unit or `null` to have the daemon attempt to manage it";
         example = 64 * 1024;
       };
 
-      startWhenNeeded = mkOption {
-        type = types.bool;
+      startWhenNeeded = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Whether to use socket activation to start Kubo when needed.";
       };
@@ -262,7 +261,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     assertions = [
       {
         assertion = !builtins.hasAttr "Identity" cfg.settings;
@@ -288,14 +287,14 @@ in
     environment.variables.IPFS_PATH = fakeKuboRepo;
 
     # https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes
-    boot.kernel.sysctl."net.core.rmem_max" = mkDefault 2500000;
-    boot.kernel.sysctl."net.core.wmem_max" = mkDefault 2500000;
+    boot.kernel.sysctl."net.core.rmem_max" = lib.mkDefault 2500000;
+    boot.kernel.sysctl."net.core.wmem_max" = lib.mkDefault 2500000;
 
-    programs.fuse = mkIf cfg.autoMount {
+    programs.fuse = lib.mkIf cfg.autoMount {
       userAllowOther = true;
     };
 
-    users.users = mkIf (cfg.user == "ipfs") {
+    users.users = lib.mkIf (cfg.user == "ipfs") {
       ipfs = {
         group = cfg.group;
         home = cfg.dataDir;
@@ -308,7 +307,7 @@ in
       };
     };
 
-    users.groups = mkIf (cfg.group == "ipfs") {
+    users.groups = lib.mkIf (cfg.group == "ipfs") {
       ipfs.gid = config.ids.gids.ipfs;
     };
 
@@ -316,8 +315,8 @@ in
       defaultConfig = { inherit (cfg) user group; };
     in {
       ${cfg.dataDir}.d = defaultConfig;
-      ${cfg.settings.Mounts.IPFS}.d = mkIf (cfg.autoMount) defaultConfig;
-      ${cfg.settings.Mounts.IPNS}.d = mkIf (cfg.autoMount) defaultConfig;
+      ${cfg.settings.Mounts.IPFS}.d = lib.mkIf (cfg.autoMount) defaultConfig;
+      ${cfg.settings.Mounts.IPNS}.d = lib.mkIf (cfg.autoMount) defaultConfig;
     };
 
     # The hardened systemd unit breaks the fuse-mount function according to documentation in the unit file itself
@@ -325,7 +324,7 @@ in
       then [ cfg.package.systemd_unit ]
       else [ cfg.package.systemd_unit_hardened ];
 
-    services.kubo.settings = mkIf cfg.autoMount {
+    services.kubo.settings = lib.mkIf cfg.autoMount {
       Mounts.FuseAllowOther = lib.mkDefault true;
     };
 
@@ -339,7 +338,7 @@ in
         else
           # After an unclean shutdown this file may exist which will cause the config command to attempt to talk to the daemon. This will hang forever if systemd is holding our sockets open.
           rm -vf "$IPFS_PATH/api"
-      '' + optionalString cfg.autoMigrate ''
+      '' + lib.optionalString cfg.autoMigrate ''
         ${pkgs.kubo-migrator}/bin/fs-repo-migrations -to '${cfg.package.repoVersion}' -y
       '' + ''
         fi
@@ -356,7 +355,7 @@ in
           # change when the changes are applied. Whyyyyyy.....
           ipfs --offline config replace -
       '';
-      postStop = mkIf cfg.autoMount ''
+      postStop = lib.mkIf cfg.autoMount ''
         # After an unclean shutdown the fuse mounts at cfg.settings.Mounts.IPFS and cfg.settings.Mounts.IPNS are locked
         umount --quiet '${cfg.settings.Mounts.IPFS}' '${cfg.settings.Mounts.IPNS}' || true
       '';
@@ -365,11 +364,11 @@ in
         User = cfg.user;
         Group = cfg.group;
         StateDirectory = "";
-        ReadWritePaths = optionals (!cfg.autoMount) [ "" cfg.dataDir ];
+        ReadWritePaths = lib.optionals (!cfg.autoMount) [ "" cfg.dataDir ];
         # Make sure the socket units are started before ipfs.service
         Sockets = [ "ipfs-gateway.socket" "ipfs-api.socket" ];
-      } // optionalAttrs (cfg.serviceFdlimit != null) { LimitNOFILE = cfg.serviceFdlimit; };
-    } // optionalAttrs (!cfg.startWhenNeeded) {
+      } // lib.optionalAttrs (cfg.serviceFdlimit != null) { LimitNOFILE = cfg.serviceFdlimit; };
+    } // lib.optionalAttrs (!cfg.startWhenNeeded) {
       wantedBy = [ "default.target" ];
     };
 
@@ -402,31 +401,31 @@ in
   };
 
   imports = [
-    (mkRenamedOptionModule [ "services" "ipfs" "enable" ] [ "services" "kubo" "enable" ])
-    (mkRenamedOptionModule [ "services" "ipfs" "package" ] [ "services" "kubo" "package" ])
-    (mkRenamedOptionModule [ "services" "ipfs" "user" ] [ "services" "kubo" "user" ])
-    (mkRenamedOptionModule [ "services" "ipfs" "group" ] [ "services" "kubo" "group" ])
-    (mkRenamedOptionModule [ "services" "ipfs" "dataDir" ] [ "services" "kubo" "dataDir" ])
-    (mkRenamedOptionModule [ "services" "ipfs" "defaultMode" ] [ "services" "kubo" "defaultMode" ])
-    (mkRenamedOptionModule [ "services" "ipfs" "autoMount" ] [ "services" "kubo" "autoMount" ])
-    (mkRenamedOptionModule [ "services" "ipfs" "autoMigrate" ] [ "services" "kubo" "autoMigrate" ])
-    (mkRenamedOptionModule [ "services" "ipfs" "ipfsMountDir" ] [ "services" "kubo" "settings" "Mounts" "IPFS" ])
-    (mkRenamedOptionModule [ "services" "ipfs" "ipnsMountDir" ] [ "services" "kubo" "settings" "Mounts" "IPNS" ])
-    (mkRenamedOptionModule [ "services" "ipfs" "gatewayAddress" ] [ "services" "kubo" "settings" "Addresses" "Gateway" ])
-    (mkRenamedOptionModule [ "services" "ipfs" "apiAddress" ] [ "services" "kubo" "settings" "Addresses" "API" ])
-    (mkRenamedOptionModule [ "services" "ipfs" "swarmAddress" ] [ "services" "kubo" "settings" "Addresses" "Swarm" ])
-    (mkRenamedOptionModule [ "services" "ipfs" "enableGC" ] [ "services" "kubo" "enableGC" ])
-    (mkRenamedOptionModule [ "services" "ipfs" "emptyRepo" ] [ "services" "kubo" "emptyRepo" ])
-    (mkRenamedOptionModule [ "services" "ipfs" "extraConfig" ] [ "services" "kubo" "settings" ])
-    (mkRenamedOptionModule [ "services" "ipfs" "extraFlags" ] [ "services" "kubo" "extraFlags" ])
-    (mkRenamedOptionModule [ "services" "ipfs" "localDiscovery" ] [ "services" "kubo" "localDiscovery" ])
-    (mkRenamedOptionModule [ "services" "ipfs" "serviceFdlimit" ] [ "services" "kubo" "serviceFdlimit" ])
-    (mkRenamedOptionModule [ "services" "ipfs" "startWhenNeeded" ] [ "services" "kubo" "startWhenNeeded" ])
-    (mkRenamedOptionModule [ "services" "kubo" "extraConfig" ] [ "services" "kubo" "settings" ])
-    (mkRenamedOptionModule [ "services" "kubo" "gatewayAddress" ] [ "services" "kubo" "settings" "Addresses" "Gateway" ])
-    (mkRenamedOptionModule [ "services" "kubo" "apiAddress" ] [ "services" "kubo" "settings" "Addresses" "API" ])
-    (mkRenamedOptionModule [ "services" "kubo" "swarmAddress" ] [ "services" "kubo" "settings" "Addresses" "Swarm" ])
-    (mkRenamedOptionModule [ "services" "kubo" "ipfsMountDir" ] [ "services" "kubo" "settings" "Mounts" "IPFS" ])
-    (mkRenamedOptionModule [ "services" "kubo" "ipnsMountDir" ] [ "services" "kubo" "settings" "Mounts" "IPNS" ])
+    (lib.mkRenamedOptionModule [ "services" "ipfs" "enable" ] [ "services" "kubo" "enable" ])
+    (lib.mkRenamedOptionModule [ "services" "ipfs" "package" ] [ "services" "kubo" "package" ])
+    (lib.mkRenamedOptionModule [ "services" "ipfs" "user" ] [ "services" "kubo" "user" ])
+    (lib.mkRenamedOptionModule [ "services" "ipfs" "group" ] [ "services" "kubo" "group" ])
+    (lib.mkRenamedOptionModule [ "services" "ipfs" "dataDir" ] [ "services" "kubo" "dataDir" ])
+    (lib.mkRenamedOptionModule [ "services" "ipfs" "defaultMode" ] [ "services" "kubo" "defaultMode" ])
+    (lib.mkRenamedOptionModule [ "services" "ipfs" "autoMount" ] [ "services" "kubo" "autoMount" ])
+    (lib.mkRenamedOptionModule [ "services" "ipfs" "autoMigrate" ] [ "services" "kubo" "autoMigrate" ])
+    (lib.mkRenamedOptionModule [ "services" "ipfs" "ipfsMountDir" ] [ "services" "kubo" "settings" "Mounts" "IPFS" ])
+    (lib.mkRenamedOptionModule [ "services" "ipfs" "ipnsMountDir" ] [ "services" "kubo" "settings" "Mounts" "IPNS" ])
+    (lib.mkRenamedOptionModule [ "services" "ipfs" "gatewayAddress" ] [ "services" "kubo" "settings" "Addresses" "Gateway" ])
+    (lib.mkRenamedOptionModule [ "services" "ipfs" "apiAddress" ] [ "services" "kubo" "settings" "Addresses" "API" ])
+    (lib.mkRenamedOptionModule [ "services" "ipfs" "swarmAddress" ] [ "services" "kubo" "settings" "Addresses" "Swarm" ])
+    (lib.mkRenamedOptionModule [ "services" "ipfs" "enableGC" ] [ "services" "kubo" "enableGC" ])
+    (lib.mkRenamedOptionModule [ "services" "ipfs" "emptyRepo" ] [ "services" "kubo" "emptyRepo" ])
+    (lib.mkRenamedOptionModule [ "services" "ipfs" "extraConfig" ] [ "services" "kubo" "settings" ])
+    (lib.mkRenamedOptionModule [ "services" "ipfs" "extraFlags" ] [ "services" "kubo" "extraFlags" ])
+    (lib.mkRenamedOptionModule [ "services" "ipfs" "localDiscovery" ] [ "services" "kubo" "localDiscovery" ])
+    (lib.mkRenamedOptionModule [ "services" "ipfs" "serviceFdlimit" ] [ "services" "kubo" "serviceFdlimit" ])
+    (lib.mkRenamedOptionModule [ "services" "ipfs" "startWhenNeeded" ] [ "services" "kubo" "startWhenNeeded" ])
+    (lib.mkRenamedOptionModule [ "services" "kubo" "extraConfig" ] [ "services" "kubo" "settings" ])
+    (lib.mkRenamedOptionModule [ "services" "kubo" "gatewayAddress" ] [ "services" "kubo" "settings" "Addresses" "Gateway" ])
+    (lib.mkRenamedOptionModule [ "services" "kubo" "apiAddress" ] [ "services" "kubo" "settings" "Addresses" "API" ])
+    (lib.mkRenamedOptionModule [ "services" "kubo" "swarmAddress" ] [ "services" "kubo" "settings" "Addresses" "Swarm" ])
+    (lib.mkRenamedOptionModule [ "services" "kubo" "ipfsMountDir" ] [ "services" "kubo" "settings" "Mounts" "IPFS" ])
+    (lib.mkRenamedOptionModule [ "services" "kubo" "ipnsMountDir" ] [ "services" "kubo" "settings" "Mounts" "IPNS" ])
   ];
 }
