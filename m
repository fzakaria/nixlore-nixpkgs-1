From: "commiterate" <111539270+commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/amazon-cloudwatch-agent: condense module options
Date: Wed, 05 Feb 2025 23:41:41 +0000
Message-ID: <379716.patch.b2b7d1c7de58@nixpkgs.nixlore.dev>
In-Reply-To: <379716@nixpkgs.nixlore.dev>
References: <379716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379716/commits/b2b7d1c7de58af73982a15d2e25ae782f45cf9e1
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/amazon-cloudwatch-agent.nix    | 24 +++++++------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/monitoring/amazon-cloudwatch-agent.nix b/nixos/modules/services/monitoring/amazon-cloudwatch-agent.nix
index c6f64b3754a6..d8855e1b9b2e 100644
--- a/nixos/modules/services/monitoring/amazon-cloudwatch-agent.nix
+++ b/nixos/modules/services/monitoring/amazon-cloudwatch-agent.nix
@@ -10,16 +10,6 @@ let
   tomlFormat = pkgs.formats.toml { };
   jsonFormat = pkgs.formats.json { };
 
-  commonConfigurationFile =
-    if (cfg.commonConfigurationFile == null) then
-      (tomlFormat.generate "common-config.toml" cfg.commonConfiguration)
-    else
-      cfg.commonConfigurationFile;
-  configurationFile =
-    if (cfg.configurationFile == null) then
-      (jsonFormat.generate "amazon-cloudwatch-agent.json" cfg.configuration)
-    else
-      cfg.configurationFile;
   # See https://docs.aws.amazon.com/prescriptive-guidance/latest/implementing-logging-monitoring-cloudwatch/create-store-cloudwatch-configurations.html#store-cloudwatch-configuration-s3.
   #
   # We don't use the multiple JSON configuration files feature,
@@ -33,8 +23,9 @@ in
     enable = lib.mkEnableOption "Amazon CloudWatch Agent";
     package = lib.mkPackageOption pkgs "amazon-cloudwatch-agent" { };
     commonConfigurationFile = lib.mkOption {
-      type = lib.types.nullOr lib.types.path;
-      default = null;
+      type = lib.types.path;
+      default = tomlFormat.generate "common-config.toml" cfg.commonConfiguration;
+      defaultText = lib.literalExpression ''tomlFormat.generate "common-config.toml" cfg.commonConfiguration'';
       description = ''
         Amazon CloudWatch Agent common configuration. See
         <https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/install-CloudWatch-Agent-commandline-fleet.html#CloudWatch-Agent-profile-instance-first>
@@ -70,8 +61,9 @@ in
       };
     };
     configurationFile = lib.mkOption {
-      type = lib.types.nullOr lib.types.path;
-      default = null;
+      type = lib.types.path;
+      default = jsonFormat.generate "amazon-cloudwatch-agent.json" cfg.configuration;
+      defaultText = lib.literalExpression ''jsonFormat.generate "amazon-cloudwatch-agent.json" cfg.configuration'';
       description = ''
         Amazon CloudWatch Agent configuration file. See
         <https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Agent-Configuration-File-Details.html>
@@ -200,8 +192,8 @@ in
         LogsDirectory = "amazon-cloudwatch-agent";
         ExecStartPre = builtins.concatStringsSep " " [
           "${cfg.package}/bin/config-translator"
-          "-config ${commonConfigurationFile}"
-          "-input ${configurationFile}"
+          "-config ${cfg.commonConfigurationFile}"
+          "-input ${cfg.configurationFile}"
           "-input-dir ${configurationDirectory}"
           "-mode ${cfg.mode}"
           "-output \${RUNTIME_DIRECTORY}/amazon-cloudwatch-agent.toml"
