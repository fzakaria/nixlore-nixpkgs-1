From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] nixos/services.slurm: remove `with lib;`
Date: Sun, 18 Aug 2024 15:34:45 +0000
Message-ID: <335631.patch.7108ded8fe32@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/7108ded8fe32bd284e156667ef879348f8050bd3
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/computing/slurm/slurm.nix        | 135 +++++++++---------
 1 file changed, 66 insertions(+), 69 deletions(-)

diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
index 360a72677ce0..f4944d3ce318 100644
--- a/nixos/modules/services/computing/slurm/slurm.nix
+++ b/nixos/modules/services/computing/slurm/slurm.nix
@@ -1,7 +1,4 @@
 { config, lib, options, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.slurm;
@@ -15,8 +12,8 @@ let
       ClusterName=${cfg.clusterName}
       StateSaveLocation=${cfg.stateSaveLocation}
       SlurmUser=${cfg.user}
-      ${optionalString (cfg.controlMachine != null) "controlMachine=${cfg.controlMachine}"}
-      ${optionalString (cfg.controlAddr != null) "controlAddr=${cfg.controlAddr}"}
+      ${lib.optionalString (cfg.controlMachine != null) "controlMachine=${cfg.controlMachine}"}
+      ${lib.optionalString (cfg.controlAddr != null) "controlAddr=${cfg.controlAddr}"}
       ${toString (map (x: "NodeName=${x}\n") cfg.nodeName)}
       ${toString (map (x: "PartitionName=${x}\n") cfg.partitionName)}
       PlugStackConfig=${plugStackConfig}/plugstack.conf
@@ -26,7 +23,7 @@ let
 
   plugStackConfig = pkgs.writeTextDir "plugstack.conf"
     ''
-      ${optionalString cfg.enableSrunX11 "optional ${pkgs.slurm-spank-x11}/lib/x11.so"}
+      ${lib.optionalString cfg.enableSrunX11 "optional ${pkgs.slurm-spank-x11}/lib/x11.so"}
       ${cfg.extraPlugstackConfig}
     '';
 
@@ -56,15 +53,15 @@ in
 
   ###### interface
 
-  meta.maintainers = [ maintainers.markuskowa ];
+  meta.maintainers = [ lib.maintainers.markuskowa ];
 
   options = {
 
     services.slurm = {
 
       server = {
-        enable = mkOption {
-          type = types.bool;
+        enable = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Whether to enable the slurm control daemon.
@@ -76,29 +73,29 @@ in
       };
 
       dbdserver = {
-        enable = mkEnableOption "SlurmDBD service";
+        enable = lib.mkEnableOption "SlurmDBD service";
 
-        dbdHost = mkOption {
-          type = types.str;
+        dbdHost = lib.mkOption {
+          type = lib.types.str;
           default = config.networking.hostName;
-          defaultText = literalExpression "config.networking.hostName";
+          defaultText = lib.literalExpression "config.networking.hostName";
           description = ''
             Hostname of the machine where `slurmdbd`
             is running (i.e. name returned by `hostname -s`).
           '';
         };
 
-        storageUser = mkOption {
-          type = types.str;
+        storageUser = lib.mkOption {
+          type = lib.types.str;
           default = cfg.user;
-          defaultText = literalExpression "config.${opt.user}";
+          defaultText = lib.literalExpression "config.${opt.user}";
           description = ''
             Database user name.
           '';
         };
 
-        storagePassFile = mkOption {
-          type = with types; nullOr str;
+        storagePassFile = lib.mkOption {
+          type = with lib.types; nullOr str;
           default = null;
           description = ''
             Path to file with database password. The content of this will be used to
@@ -106,8 +103,8 @@ in
           '';
         };
 
-        extraConfig = mkOption {
-          type = types.lines;
+        extraConfig = lib.mkOption {
+          type = lib.types.lines;
           default = "";
           description = ''
             Extra configuration for `slurmdbd.conf` See also:
@@ -117,11 +114,11 @@ in
       };
 
       client = {
-        enable = mkEnableOption "slurm client daemon";
+        enable = lib.mkEnableOption "slurm client daemon";
       };
 
-      enableStools = mkOption {
-        type = types.bool;
+      enableStools = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to provide a slurm.conf file.
@@ -131,14 +128,14 @@ in
         '';
       };
 
-      package = mkPackageOption pkgs "slurm" {
+      package = lib.mkPackageOption pkgs "slurm" {
         example = "slurm-full";
       } // {
         default = pkgs.slurm.override { enableX11 = ! cfg.enableSrunX11; };
       };
 
-      controlMachine = mkOption {
-        type = types.nullOr types.str;
+      controlMachine = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         example = null;
         description = ''
@@ -148,10 +145,10 @@ in
         '';
       };
 
-      controlAddr = mkOption {
-        type = types.nullOr types.str;
+      controlAddr = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = cfg.controlMachine;
-        defaultText = literalExpression "config.${opt.controlMachine}";
+        defaultText = lib.literalExpression "config.${opt.controlMachine}";
         example = null;
         description = ''
           Name that ControlMachine should be referred to in establishing a
@@ -159,8 +156,8 @@ in
         '';
       };
 
-      clusterName = mkOption {
-        type = types.str;
+      clusterName = lib.mkOption {
+        type = lib.types.str;
         default = "default";
         example = "myCluster";
         description = ''
@@ -168,10 +165,10 @@ in
         '';
       };
 
-      nodeName = mkOption {
-        type = types.listOf types.str;
+      nodeName = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [];
-        example = literalExpression ''[ "linux[1-32] CPUs=1 State=UNKNOWN" ];'';
+        example = lib.literalExpression ''[ "linux[1-32] CPUs=1 State=UNKNOWN" ];'';
         description = ''
           Name that SLURM uses to refer to a node (or base partition for BlueGene
           systems). Typically this would be the string that "/bin/hostname -s"
@@ -179,19 +176,19 @@ in
         '';
       };
 
-      partitionName = mkOption {
-        type = types.listOf types.str;
+      partitionName = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [];
-        example = literalExpression ''[ "debug Nodes=linux[1-32] Default=YES MaxTime=INFINITE State=UP" ];'';
+        example = lib.literalExpression ''[ "debug Nodes=linux[1-32] Default=YES MaxTime=INFINITE State=UP" ];'';
         description = ''
           Name by which the partition may be referenced. Note that now you have
           to write the partition's parameters after the name.
         '';
       };
 
-      enableSrunX11 = mkOption {
+      enableSrunX11 = lib.mkOption {
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
         description = ''
           If enabled srun will accept the option "--x11" to allow for X11 forwarding
           from within an interactive session or a batch job. This activates the
@@ -207,8 +204,8 @@ in
         '';
       };
 
-      procTrackType = mkOption {
-        type = types.str;
+      procTrackType = lib.mkOption {
+        type = lib.types.str;
         default = "proctrack/linuxproc";
         description = ''
           Plugin to be used for process tracking on a job step basis.
@@ -217,16 +214,16 @@ in
         '';
       };
 
-      stateSaveLocation = mkOption {
-        type = types.str;
+      stateSaveLocation = lib.mkOption {
+        type = lib.types.str;
         default = "/var/spool/slurmctld";
         description = ''
           Directory into which the Slurm controller, slurmctld, saves its state.
         '';
       };
 
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = defaultUser;
         description = ''
           Set this option when you want to run the slurmctld daemon
@@ -236,34 +233,34 @@ in
         '';
       };
 
-      extraConfig = mkOption {
+      extraConfig = lib.mkOption {
         default = "";
-        type = types.lines;
+        type = lib.types.lines;
         description = ''
           Extra configuration options that will be added verbatim at
           the end of the slurm configuration file.
         '';
       };
 
-      extraPlugstackConfig = mkOption {
+      extraPlugstackConfig = lib.mkOption {
         default = "";
-        type = types.lines;
+        type = lib.types.lines;
         description = ''
           Extra configuration that will be added to the end of `plugstack.conf`.
         '';
       };
 
-      extraCgroupConfig = mkOption {
+      extraCgroupConfig = lib.mkOption {
         default = "";
-        type = types.lines;
+        type = lib.types.lines;
         description = ''
           Extra configuration for `cgroup.conf`. This file is
           used when `procTrackType=proctrack/cgroup`.
         '';
       };
 
-      extraConfigPaths = mkOption {
-        type = with types; listOf path;
+      extraConfigPaths = lib.mkOption {
+        type = with lib.types; listOf path;
         default = [];
         description = ''
           Slurm expects config files for plugins in the same path
@@ -273,11 +270,11 @@ in
         '';
       };
 
-      etcSlurm = mkOption {
-        type = types.path;
+      etcSlurm = lib.mkOption {
+        type = lib.types.path;
         internal = true;
         default = etcSlurm;
-        defaultText = literalMD ''
+        defaultText = lib.literalMD ''
           Directory created from generated config files and
           `config.${opt.extraConfigPaths}`.
         '';
@@ -292,11 +289,11 @@ in
   };
 
   imports = [
-    (mkRemovedOptionModule [ "services" "slurm" "dbdserver" "storagePass" ] ''
+    (lib.mkRemovedOptionModule [ "services" "slurm" "dbdserver" "storagePass" ] ''
       This option has been removed so that the database password is not exposed via the nix store.
       Use services.slurm.dbdserver.storagePassFile to provide the database password.
     '')
-    (mkRemovedOptionModule [ "services" "slurm" "dbdserver" "configFile" ] ''
+    (lib.mkRemovedOptionModule [ "services" "slurm" "dbdserver" "configFile" ] ''
       This option has been removed. Use services.slurm.dbdserver.storagePassFile
       and services.slurm.dbdserver.extraConfig instead.
     '')
@@ -312,7 +309,7 @@ in
         builder = pkgs.writeText "builder.sh" ''
           source $stdenv/setup
           mkdir -p $out/bin
-          find  ${getBin cfg.package}/bin -type f -executable | while read EXE
+          find  ${lib.getBin cfg.package}/bin -type f -executable | while read EXE
           do
             exename="$(basename $EXE)"
             wrappername="$out/bin/$exename"
@@ -329,21 +326,21 @@ in
           done
 
           mkdir -p $out/share
-          ln -s ${getBin cfg.package}/share/man $out/share/man
+          ln -s ${lib.getBin cfg.package}/share/man $out/share/man
         '';
       };
 
-  in mkIf ( cfg.enableStools ||
+  in lib.mkIf ( cfg.enableStools ||
             cfg.client.enable ||
             cfg.server.enable ||
             cfg.dbdserver.enable ) {
 
     environment.systemPackages = [ wrappedSlurm ];
 
-    services.munge.enable = mkDefault true;
+    services.munge.enable = lib.mkDefault true;
 
     # use a static uid as default to ensure it is the same on all nodes
-    users.users.slurm = mkIf (cfg.user == defaultUser) {
+    users.users.slurm = lib.mkIf (cfg.user == defaultUser) {
       name = defaultUser;
       group = "slurm";
       uid = config.ids.uids.slurm;
@@ -351,7 +348,7 @@ in
 
     users.groups.slurm.gid = config.ids.uids.slurm;
 
-    systemd.services.slurmd = mkIf (cfg.client.enable) {
+    systemd.services.slurmd = lib.mkIf (cfg.client.enable) {
       path = with pkgs; [ wrappedSlurm coreutils ]
         ++ lib.optional cfg.enableSrunX11 slurm-spank-x11;
 
@@ -375,13 +372,13 @@ in
       };
     };
 
-    systemd.tmpfiles.rules = mkIf cfg.client.enable [
+    systemd.tmpfiles.rules = lib.mkIf cfg.client.enable [
       "d /var/spool/slurmd 755 root root -"
     ];
 
-    services.openssh.settings.X11Forwarding = mkIf cfg.client.enable (mkDefault true);
+    services.openssh.settings.X11Forwarding = lib.mkIf cfg.client.enable (lib.mkDefault true);
 
-    systemd.services.slurmctld = mkIf (cfg.server.enable) {
+    systemd.services.slurmctld = lib.mkIf (cfg.server.enable) {
       path = with pkgs; [ wrappedSlurm munge coreutils ]
         ++ lib.optional cfg.enableSrunX11 slurm-spank-x11;
 
@@ -405,7 +402,7 @@ in
     systemd.services.slurmdbd = let
       # slurm strips the last component off the path
       configPath = "$RUNTIME_DIRECTORY/slurmdbd.conf";
-    in mkIf (cfg.dbdserver.enable) {
+    in lib.mkIf (cfg.dbdserver.enable) {
       path = with pkgs; [ wrappedSlurm munge coreutils ];
 
       wantedBy = [ "multi-user.target" ];
@@ -414,7 +411,7 @@ in
 
       preStart = ''
         install -m 600 -o ${cfg.user} -T ${slurmdbdConf} ${configPath}
-        ${optionalString (cfg.dbdserver.storagePassFile != null) ''
+        ${lib.optionalString (cfg.dbdserver.storagePassFile != null) ''
           echo "StoragePass=$(cat ${cfg.dbdserver.storagePassFile})" \
             >> ${configPath}
         ''}
