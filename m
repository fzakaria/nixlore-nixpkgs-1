From: "Lars Jellema" <lars.jellema@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtrack: 2026.2.19656 -> 2026.3.21046
Date: Fri, 11 Dec 2026 11:57:22 +0000
Message-ID: <600753.patch.177603369229@nixpkgs.nixlore.dev>
In-Reply-To: <600753@nixpkgs.nixlore.dev>
References: <600753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600753/commits/177603369229edd20addd3b19e60cf2c02c4d100
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script is broken since the source is a docker image. I don't
feel like building a replacement but it's probably a matter of looking
at the latest tag on some docker hub and getting the version and
imageDigest from that.
---
 nixos/modules/services/web-apps/youtrack.nix | 155 +++++++++++--------
 pkgs/by-name/yo/youtrack/package.nix         |  43 +++--
 pkgs/by-name/yo/youtrack/update.sh           |   9 --
 3 files changed, 119 insertions(+), 88 deletions(-)
 delete mode 100755 pkgs/by-name/yo/youtrack/update.sh

diff --git a/nixos/modules/services/web-apps/youtrack.nix b/nixos/modules/services/web-apps/youtrack.nix
index ca5fa2a8867e..ca178f7632bf 100644
--- a/nixos/modules/services/web-apps/youtrack.nix
+++ b/nixos/modules/services/web-apps/youtrack.nix
@@ -7,56 +7,84 @@
 
 let
   cfg = config.services.youtrack;
+
+  toJavaValue =
+    x:
+    if x == true then
+      "true"
+    else if x == false then
+      "false"
+    else
+      toString x;
+
+  escapeJavaFlag = x: ''"${lib.escape [ ''"'' ''\'' ] x}"'';
+
 in
 {
   imports = [
-    (lib.mkRenamedOptionModule
-      [ "services" "youtrack" "baseUrl" ]
-      [ "services" "youtrack" "environmentalParameters" "base-url" ]
-    )
-    (lib.mkRenamedOptionModule
-      [ "services" "youtrack" "port" ]
-      [ "services" "youtrack" "environmentalParameters" "listen-port" ]
+    (lib.mkRemovedOptionModule
+      [
+        "services"
+        "youtrack"
+        "environmentalParameters"
+      ]
+      ''
+        Please instead use dedicated options or `services.youtrack.settings`.
+        Setting the listen address is no longer possible.
+        YouTrack now always listens on all interfaces.
+      ''
     )
+    (lib.mkRemovedOptionModule [
+      "services"
+      "youtrack"
+      "generalParameters"
+    ] "Please instead use `services.youtrack.settings`.")
     (lib.mkRemovedOptionModule [
       "services"
       "youtrack"
       "maxMemory"
-    ] "Please instead use `services.youtrack.generalParameters`.")
+    ] "Please instead use `services.youtrack.jvmOptions`.")
     (lib.mkRemovedOptionModule [
       "services"
       "youtrack"
       "maxMetaspaceSize"
-    ] "Please instead use `services.youtrack.generalParameters`.")
+    ] "Please instead use `services.youtrack.jvmOptions`.")
     (lib.mkRemovedOptionModule [
       "services"
       "youtrack"
       "extraParams"
-    ] "Please migrate to `services.youtrack.generalParameters`.")
+    ] "Please migrate to `services.youtrack.settings`.")
     (lib.mkRemovedOptionModule [
       "services"
       "youtrack"
       "jvmOpts"
-    ] "Please migrate to `services.youtrack.generalParameters`.")
+    ] "Please migrate to `services.youtrack.jvmOptions`.")
   ];
 
   options.services.youtrack = {
     enable = lib.mkEnableOption "YouTrack service";
 
-    address = lib.mkOption {
+    port = lib.mkOption {
       description = ''
-        The interface youtrack will listen on.
+        The port YouTrack will listen on, on all network interfaces.
+      '';
+      type = lib.types.port;
+      default = 8080;
+    };
+
+    baseUrl = lib.mkOption {
+      description = ''
+        The base URL used in links on YouTrack's pages.
       '';
-      default = "127.0.0.1";
       type = lib.types.str;
+      example = "https://youtrack.example.com";
     };
 
     package = lib.mkPackageOption pkgs "youtrack" { };
 
     statePath = lib.mkOption {
       description = ''
-        Path were the YouTrack state is stored.
-        To this path the base version (e.g. 2023_1) of the used package will be appended.
+        Path where the YouTrack state is stored.
       '';
       type = lib.types.path;
       default = "/var/lib/youtrack";
@@ -67,62 +95,50 @@ in
         Name of the nginx virtual host to use and setup.
         If null, do not setup anything.
       '';
-      default = null;
       type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "youtrack";
     };
 
     autoUpgrade = lib.mkOption {
+      description = ''
+        Whether YouTrack should auto upgrade it without showing the upgrade dialog.
+      '';
       type = lib.types.bool;
       default = true;
-      description = "Whether YouTrack should auto upgrade it without showing the upgrade dialog.";
     };
 
-    generalParameters = lib.mkOption {
-      type = with lib.types; listOf str;
+    jvmOptions = lib.mkOption {
+      type = lib.types.lines;
       description = ''
-        General configuration parameters and other JVM options.
-        See <https://www.jetbrains.com/help/youtrack/server/2023.3/youtrack-java-start-parameters.html#general-parameters>
-        for more information.
+        JVM options passed in conf/youtrack.jvmoptions.
       '';
-      example = lib.literalExpression ''
-        [
-          "-Djetbrains.youtrack.admin.restore=true"
-          "-Xmx1024m"
-        ];
+      example = ''
+        -Xmx1024m
       '';
-      default = [ ];
+      default = "";
     };
 
-    environmentalParameters = lib.mkOption {
+    settings = lib.mkOption {
       type = lib.types.submodule {
         freeformType =
           with lib.types;
           attrsOf (oneOf [
+            bool
             int
             str
-            port
           ]);
-        options = {
-          listen-address = lib.mkOption {
-            type = lib.types.str;
-            default = "0.0.0.0";
-            description = "The interface YouTrack will listen on.";
-          };
-          listen-port = lib.mkOption {
-            type = lib.types.port;
-            default = 8080;
-            description = "The port YouTrack will listen on.";
-          };
-        };
+        options = { };
       };
       description = ''
-        Environmental configuration parameters, set imperatively. The values doesn't get removed, when removed in Nix.
-        See <https://www.jetbrains.com/help/youtrack/server/2023.3/youtrack-java-start-parameters.html#environmental-parameters>
+        See <https://www.jetbrains.com/help/youtrack/server/youtrack-java-start-parameters.html>
         for more information.
       '';
       example = lib.literalExpression ''
         {
           secure-mode = "tls";
+          "jetbrains.youtrack.disableCheckForUpdate" = true;
+          "jetbrains.youtrack.setup.unattended" = true;
         }
       '';
       default = { };
@@ -130,20 +146,18 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    services.youtrack.generalParameters = [
-      "-Ddisable.configuration.wizard.on.upgrade=${lib.boolToString cfg.autoUpgrade}"
-    ];
-
     systemd.services.youtrack =
       let
-        jvmoptions = pkgs.writeTextFile {
+        jvmoptionsFile = pkgs.writeTextFile {
           name = "youtrack.jvmoptions";
-          text = (lib.concatStringsSep "\n" cfg.generalParameters);
+          text = ''
+            ${cfg.jvmOptions}
+            ${lib.concatStringsSep "\n" (
+              lib.mapAttrsToList (name: value: escapeJavaFlag "-D${name}=${toJavaValue value}") cfg.settings
+            )}
+          '';
         };
 
-        package = cfg.package.override {
-          statePath = cfg.statePath;
-        };
       in
       {
         after = [ "network.target" ];
@@ -159,20 +173,36 @@ in
             mv ${cfg.statePath}/.youtrack ${cfg.statePath}/2022_3
           fi
           mkdir -p ${cfg.statePath}/{backups,conf,data,logs,temp}
-          ${pkgs.coreutils}/bin/ln -fs ${jvmoptions} ${cfg.statePath}/conf/youtrack.jvmoptions
-          ${package}/bin/youtrack configure ${
-            lib.concatStringsSep " " (
-              lib.mapAttrsToList (name: value: "--${name}=${toString value}") cfg.environmentalParameters
-            )
-          }
+          # This detects < 2026.3 installations and migrates them.
+          if [ -f ${cfg.statePath}/conf/internal/bundle.properties -a -n '${toString cfg.autoUpgrade}' ]; then
+            # The RingMigrator wants to migrate some settings to youtrack.jvmoptions so we
+            # temporarily allow write access.
+            cp --remove-destination \
+              "$(readlink -f ${cfg.statePath}/conf/youtrack.jvmoptions)" \
+              ${cfg.statePath}/conf/youtrack.jvmoptions
+            ${cfg.package.java}/bin/java -cp ${cfg.package}/tools/youtrack-tools.jar \
+              jetbrains.youtrack.onprem.migrator.RingMigrator \
+              ${cfg.statePath}/conf
+            rm ${cfg.statePath}/conf/youtrack.jvmoptions
+          fi
+          ln -fs ${jvmoptionsFile} ${cfg.statePath}/conf/youtrack.jvmoptions
         '';
+
+        environment = {
+          JETBRAINS_YOUTRACK_BASEURL = lib.mkIf (cfg.baseUrl != null) cfg.baseUrl;
+          JETBRAINS_YOUTRACK_HOME = cfg.statePath;
+          JETBRAINS_YOUTRACK_PORT = toString cfg.port;
+          JETBRAINS_YOUTRACK_UPGRADE_BACKUP_CONFIRMED = lib.mkIf cfg.autoUpgrade "true";
+          YOUTRACK_SKIP_RING_MIGRATOR = "1";
+        };
+
         serviceConfig = lib.mkMerge [
           {
             Type = "simple";
             User = "youtrack";
             Group = "youtrack";
             Restart = "on-failure";
-            ExecStart = "${package}/bin/youtrack run";
+            ExecStart = "${cfg.package}/bin/entrypoint";
           }
           (lib.mkIf (cfg.statePath == "/var/lib/youtrack") {
             StateDirectory = "youtrack";
@@ -191,8 +221,7 @@ in
     users.groups.youtrack = { };
 
     services.nginx = lib.mkIf (cfg.virtualHost != null) {
-      upstreams.youtrack.servers."${cfg.address}:${toString cfg.environmentalParameters.listen-port}" =
-        { };
+      upstreams.youtrack.servers."127.0.0.1:${toString cfg.port}" = { };
       virtualHosts.${cfg.virtualHost}.locations = {
         "/" = {
           proxyPass = "http://youtrack";
diff --git a/pkgs/by-name/yo/youtrack/package.nix b/pkgs/by-name/yo/youtrack/package.nix
index 55563ab22cf9..f540b2360d7c 100644
--- a/pkgs/by-name/yo/youtrack/package.nix
+++ b/pkgs/by-name/yo/youtrack/package.nix
@@ -3,22 +3,30 @@
   stdenvNoCC,
   dockerTools,
   makeBinaryWrapper,
-  jdk21_headless,
+  # youtrack requires jdk, not jdk-headless for some features like generating excel reports.
+  # If you don't need those features, you can override it with jdk = jdk_headless instead.
+  jdk21,
   gawk,
-  statePath ? "/var/lib/youtrack",
 }:
 
+let
+  path = lib.makeBinPath [
+    gawk
+    jdk21
+  ];
+
+in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "youtrack";
-  version = "2026.2.19656";
+  version = "2026.3.21046";
 
   src = dockerTools.exportImage {
     diskSize = 8192;
     fromImage = dockerTools.pullImage {
       imageName = "jetbrains/youtrack";
       arch = "amd64";
-      imageDigest = "sha256:0cf928db7fc51b096a9757a369b0cd0b01b90920bed833cd67cab1865eac9b2f";
-      hash = "sha256-28vQVUiDpL5SOapXz3ajhAEzcK9RP7m0JUUKXZ7X31c=";
+      imageDigest = "sha256:ef7438d08d59e1a7db6ce8cff62a7ae7e6eb42bc0ee50331bda0d42bfee29a5f";
+      hash = "sha256-Mdp8dl+/D5/sTrOiRqVAY5eB7GbCB071cbKnMvBGkuE=";
     };
   };
   unpackPhase = ''
@@ -36,21 +44,24 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
     mkdir -p $out
     cp -r opt/youtrack/* $out
-    makeWrapper $out/bin/youtrack.sh $out/bin/youtrack \
-      --prefix PATH : "${lib.makeBinPath [ gawk ]}" \
-      --set JRE_HOME ${jdk21_headless}
+    chmod -R u+w $out/bin
+    substituteInPlace $out/bin/entrypoint --replace-fail \
+      install=/opt/youtrack \
+      install=$out
+    substituteInPlace $out/bin/entrypoint --replace-fail \
+      '[ -f "$conf/internal/bundle.properties" ]' \
+      '[ -f "$conf/internal/bundle.properties" -a -z "$YOUTRACK_SKIP_RING_MIGRATOR" ]'
+    wrapProgram $out/bin/entrypoint \
+      --prefix PATH : "${path}" \
+      --set JAVA_HOME ${jdk21}
+    wrapProgram $out/bin/youtrack \
+      --prefix PATH : "${path}" \
+      --set JAVA_HOME ${jdk21}
     rm -rf $out/internal/java
-    mv $out/conf $out/conf.orig
-    rmdir $out/{backups,data,logs,temp}
-    ln -s ${statePath}/backups $out/backups
-    ln -s ${statePath}/conf $out/conf
-    ln -s ${statePath}/data $out/data
-    ln -s ${statePath}/logs $out/logs
-    ln -s ${statePath}/temp $out/temp
     runHook postInstall
   '';
 
-  passthru.updateScript = ./update.sh;
+  passthru.java = jdk21;
 
   meta = {
     description = "Issue tracking and project management tool for developers";
diff --git a/pkgs/by-name/yo/youtrack/update.sh b/pkgs/by-name/yo/youtrack/update.sh
deleted file mode 100755
index c1ffb8b2bfbf..000000000000
--- a/pkgs/by-name/yo/youtrack/update.sh
+++ /dev/null
@@ -1,9 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl xq-xml common-updater-scripts
-
-set -eu -o pipefail
-
-version="$(curl https://www.jetbrains.com/youtrack/update.xml | \
-    xq -x "/products/product[@name='YouTrack']/channel/build/@version")"
-
-update-source-version youtrack "$version"
