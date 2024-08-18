From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] nixos/services.jenkins: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:58 +0000
Message-ID: <335603.patch.4b3987ab25f5@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/4b3987ab25f5a1ac8fe3e2230e750184e50c2f36
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jenkins/default.nix                       | 85 +++++++++----------
 1 file changed, 42 insertions(+), 43 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
index a23120739b7f..95372ec2bbf8 100644
--- a/nixos/modules/services/continuous-integration/jenkins/default.nix
+++ b/nixos/modules/services/continuous-integration/jenkins/default.nix
@@ -1,38 +1,37 @@
 { config, lib, pkgs, ... }:
-with lib;
 let
   cfg = config.services.jenkins;
   jenkinsUrl = "http://${cfg.listenAddress}:${toString cfg.port}${cfg.prefix}";
 in {
   options = {
     services.jenkins = {
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to enable the jenkins continuous integration server.
         '';
       };
 
-      user = mkOption {
+      user = lib.mkOption {
         default = "jenkins";
-        type = types.str;
+        type = lib.types.str;
         description = ''
           User the jenkins server should execute under.
         '';
       };
 
-      group = mkOption {
+      group = lib.mkOption {
         default = "jenkins";
-        type = types.str;
+        type = lib.types.str;
         description = ''
           If the default user "jenkins" is configured then this is the primary
           group of that user.
         '';
       };
 
-      extraGroups = mkOption {
-        type = types.listOf types.str;
+      extraGroups = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         example = [ "wheel" "dialout" ];
         description = ''
@@ -40,38 +39,38 @@ in {
         '';
       };
 
-      home = mkOption {
+      home = lib.mkOption {
         default = "/var/lib/jenkins";
-        type = types.path;
+        type = lib.types.path;
         description = ''
           The path to use as JENKINS_HOME. If the default user "jenkins" is configured then
           this is the home of the "jenkins" user.
         '';
       };
 
-      listenAddress = mkOption {
+      listenAddress = lib.mkOption {
         default = "0.0.0.0";
         example = "localhost";
-        type = types.str;
+        type = lib.types.str;
         description = ''
           Specifies the bind address on which the jenkins HTTP interface listens.
           The default is the wildcard address.
         '';
       };
 
-      port = mkOption {
+      port = lib.mkOption {
         default = 8080;
-        type = types.port;
+        type = lib.types.port;
         description = ''
           Specifies port number on which the jenkins HTTP interface listens.
           The default is 8080.
         '';
       };
 
-      prefix = mkOption {
+      prefix = lib.mkOption {
         default = "";
         example = "/jenkins";
-        type = types.str;
+        type = lib.types.str;
         description = ''
           Specifies a urlPrefix to use with jenkins.
           If the example /jenkins is given, the jenkins server will be
@@ -79,20 +78,20 @@ in {
         '';
       };
 
-      package = mkPackageOption pkgs "jenkins" { };
+      package = lib.mkPackageOption pkgs "jenkins" { };
 
-      packages = mkOption {
+      packages = lib.mkOption {
         default = [ pkgs.stdenv pkgs.git pkgs.jdk17 config.programs.ssh.package pkgs.nix ];
-        defaultText = literalExpression "[ pkgs.stdenv pkgs.git pkgs.jdk17 config.programs.ssh.package pkgs.nix ]";
-        type = types.listOf types.package;
+        defaultText = lib.literalExpression "[ pkgs.stdenv pkgs.git pkgs.jdk17 config.programs.ssh.package pkgs.nix ]";
+        type = lib.types.listOf lib.types.package;
         description = ''
           Packages to add to PATH for the jenkins process.
         '';
       };
 
-      environment = mkOption {
+      environment = lib.mkOption {
         default = { };
-        type = with types; attrsOf str;
+        type = with lib.types; attrsOf str;
         description = ''
           Additional environment variables to be passed to the jenkins process.
           As a base environment, jenkins receives NIX_PATH from
@@ -104,9 +103,9 @@ in {
         '';
       };
 
-      plugins = mkOption {
+      plugins = lib.mkOption {
         default = null;
-        type = types.nullOr (types.attrsOf types.package);
+        type = lib.types.nullOr (lib.types.attrsOf lib.types.package);
         description = ''
           A set of plugins to activate. Note that this will completely
           remove and replace any previously installed plugins. If you
@@ -115,13 +114,13 @@ in {
           `null`. You can generate this set with a
           tool such as `jenkinsPlugins2nix`.
         '';
-        example = literalExpression ''
+        example = lib.literalExpression ''
           import path/to/jenkinsPlugins2nix-generated-plugins.nix { inherit (pkgs) fetchurl stdenv; }
         '';
       };
 
-      extraOptions = mkOption {
-        type = types.listOf types.str;
+      extraOptions = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         example = [ "--debug=9" ];
         description = ''
@@ -129,8 +128,8 @@ in {
         '';
       };
 
-      extraJavaOptions = mkOption {
-        type = types.listOf types.str;
+      extraJavaOptions = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         example = [ "-Xmx80m" ];
         description = ''
@@ -138,8 +137,8 @@ in {
         '';
       };
 
-      withCLI = mkOption {
-        type = types.bool;
+      withCLI = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to make the CLI available.
@@ -152,25 +151,25 @@ in {
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment = {
       # server references the dejavu fonts
       systemPackages = [
         pkgs.dejavu_fonts
-      ] ++ optional cfg.withCLI cfg.package;
+      ] ++ lib.optional cfg.withCLI cfg.package;
 
       variables = {}
-        // optionalAttrs cfg.withCLI {
+        // lib.optionalAttrs cfg.withCLI {
           # Make it more convenient to use the `jenkins-cli`.
           JENKINS_URL = jenkinsUrl;
         };
     };
 
-    users.groups = optionalAttrs (cfg.group == "jenkins") {
+    users.groups = lib.optionalAttrs (cfg.group == "jenkins") {
       jenkins.gid = config.ids.gids.jenkins;
     };
 
-    users.users = optionalAttrs (cfg.user == "jenkins") {
+    users.users = lib.optionalAttrs (cfg.user == "jenkins") {
       jenkins = {
         description = "jenkins user";
         createHome = true;
@@ -205,14 +204,14 @@ in {
 
       preStart =
         let replacePlugins =
-              optionalString (cfg.plugins != null) (
-                let pluginCmds = lib.attrsets.mapAttrsToList
+              lib.optionalString (cfg.plugins != null) (
+                let pluginCmds = lib.attrsets.lib.mapAttrsToList
                       (n: v: "cp ${v} ${cfg.home}/plugins/${n}.jpi")
                       cfg.plugins;
                 in ''
                   rm -r ${cfg.home}/plugins || true
                   mkdir -p ${cfg.home}/plugins
-                  ${lib.strings.concatStringsSep "\n" pluginCmds}
+                  ${lib.strings.lib.concatStringsSep "\n" pluginCmds}
                 '');
         in ''
           rm -rf ${cfg.home}/war
@@ -221,11 +220,11 @@ in {
 
       # For reference: https://wiki.jenkins.io/display/JENKINS/JenkinsLinuxStartupScript
       script = ''
-        ${pkgs.jdk17}/bin/java ${concatStringsSep " " cfg.extraJavaOptions} -jar ${cfg.package}/webapps/jenkins.war --httpListenAddress=${cfg.listenAddress} \
+        ${pkgs.jdk17}/bin/java ${lib.concatStringsSep " " cfg.extraJavaOptions} -jar ${cfg.package}/webapps/jenkins.war --httpListenAddress=${cfg.listenAddress} \
                                                   --httpPort=${toString cfg.port} \
                                                   --prefix=${cfg.prefix} \
                                                   -Djava.awt.headless=true \
-                                                  ${concatStringsSep " " cfg.extraOptions}
+                                                  ${lib.concatStringsSep " " cfg.extraOptions}
       '';
 
       postStart = ''
@@ -236,7 +235,7 @@ in {
 
       serviceConfig = {
         User = cfg.user;
-        StateDirectory = mkIf (hasPrefix "/var/lib/jenkins" cfg.home) "jenkins";
+        StateDirectory = lib.mkIf (lib.hasPrefix "/var/lib/jenkins" cfg.home) "jenkins";
         # For (possible) socket use
         RuntimeDirectory = "jenkins";
       };
