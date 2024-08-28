From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/services.home-assistant: remove `with lib;`
Date: Wed, 28 Aug 2024 22:30:21 +0000
Message-ID: <338055.patch.756a509c3f55@nixpkgs.nixlore.dev>
In-Reply-To: <338055@nixpkgs.nixlore.dev>
References: <338055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338055/commits/756a509c3f552b561954019723750a63dd55b185
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-automation/home-assistant.nix        | 169 +++++++++---------
 1 file changed, 83 insertions(+), 86 deletions(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index c7b28b910515..a9a497df4f5a 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.home-assistant;
   format = pkgs.formats.yaml {};
@@ -11,7 +8,7 @@ let
   # options shown in settings.
   # We post-process the result to add support for YAML functions, like secrets or includes, see e.g.
   # https://www.home-assistant.io/docs/configuration/secrets/
-  filteredConfig = lib.converge (lib.filterAttrsRecursive (_: v: ! elem v [ null ])) (lib.recursiveUpdate customLovelaceModulesResources (cfg.config or {}));
+  filteredConfig = lib.converge (lib.filterAttrsRecursive (_: v: ! lib.elem v [ null ])) (lib.recursiveUpdate customLovelaceModulesResources (cfg.config or {}));
   configFile = pkgs.runCommandLocal "configuration.yaml" { } ''
     cp ${format.generate "configuration.yaml" filteredConfig} $out
     sed -i -e "s/'\!\([a-z_]\+\) \(.*\)'/\!\1 \2/;s/^\!\!/\!/;" $out
@@ -23,7 +20,7 @@ let
 
   # Components that were added by overriding the package
   explicitComponents = cfg.package.extraComponents;
-  useExplicitComponent = component: elem component explicitComponents;
+  useExplicitComponent = component: lib.elem component explicitComponents;
 
   # Given a component "platform", looks up whether it is used in the config
   # as `platform = "platform";`.
@@ -35,27 +32,27 @@ let
   # } ];
   usedPlatforms = config:
     # don't recurse into derivations possibly creating an infinite recursion
-    if isDerivation config then
+    if lib.isDerivation config then
       [ ]
-    else if isAttrs config then
-      optional (config ? platform) config.platform
-      ++ concatMap usedPlatforms (attrValues config)
-    else if isList config then
-      concatMap usedPlatforms config
+    else if lib.isAttrs config then
+      lib.optional (config ? platform) config.platform
+      ++ lib.concatMap usedPlatforms (lib.attrValues config)
+    else if lib.isList config then
+      lib.concatMap usedPlatforms config
     else [ ];
 
-  useComponentPlatform = component: elem component (usedPlatforms cfg.config);
+  useComponentPlatform = component: lib.elem component (usedPlatforms cfg.config);
 
   # Returns whether component is used in config, explicitly passed into package or
   # configured in the module.
   useComponent = component:
-    hasAttrByPath (splitString "." component) cfg.config
+    lib.hasAttrByPath (lib.splitString "." component) cfg.config
     || useComponentPlatform component
     || useExplicitComponent component
     || builtins.elem component (cfg.extraComponents ++ cfg.defaultIntegrations);
 
   # Final list of components passed into the package to include required dependencies
-  extraComponents = filter useComponent availableComponents;
+  extraComponents = lib.filter useComponent availableComponents;
 
   package = (cfg.package.override (oldArgs: {
     # Respect overrides that already exist in the passed package and
@@ -82,29 +79,29 @@ let
 in {
   imports = [
     # Migrations in NixOS 22.05
-    (mkRemovedOptionModule [ "services" "home-assistant" "applyDefaultConfig" ] "The default config was migrated into services.home-assistant.config")
-    (mkRemovedOptionModule [ "services" "home-assistant" "autoExtraComponents" ] "Components are now parsed from services.home-assistant.config unconditionally")
-    (mkRenamedOptionModule [ "services" "home-assistant" "port" ] [ "services" "home-assistant" "config" "http" "server_port" ])
+    (lib.mkRemovedOptionModule [ "services" "home-assistant" "applyDefaultConfig" ] "The default config was migrated into services.home-assistant.config")
+    (lib.mkRemovedOptionModule [ "services" "home-assistant" "autoExtraComponents" ] "Components are now parsed from services.home-assistant.config unconditionally")
+    (lib.mkRenamedOptionModule [ "services" "home-assistant" "port" ] [ "services" "home-assistant" "config" "http" "server_port" ])
   ];
 
   meta = {
     buildDocsInSandbox = false;
-    maintainers = teams.home-assistant.members;
+    maintainers = lib.teams.home-assistant.members;
   };
 
   options.services.home-assistant = {
     # Running home-assistant on NixOS is considered an installation method that is unsupported by the upstream project.
     # https://github.com/home-assistant/architecture/blob/master/adr/0012-define-supported-installation-method.md#decision
-    enable = mkEnableOption "Home Assistant. Please note that this installation method is unsupported upstream";
+    enable = lib.mkEnableOption "Home Assistant. Please note that this installation method is unsupported upstream";
 
-    configDir = mkOption {
+    configDir = lib.mkOption {
       default = "/var/lib/hass";
-      type = types.path;
+      type = lib.types.path;
       description = "The config directory, where your {file}`configuration.yaml` is located.";
     };
 
-    defaultIntegrations = mkOption {
-      type = types.listOf (types.enum availableComponents);
+    defaultIntegrations = lib.mkOption {
+      type = lib.types.listOf (lib.types.enum availableComponents);
       # https://github.com/home-assistant/core/blob/dev/homeassistant/bootstrap.py#L109
       default = [
         "application_credentials"
@@ -142,19 +139,19 @@ in {
       '';
     };
 
-    extraComponents = mkOption {
-      type = types.listOf (types.enum availableComponents);
+    extraComponents = lib.mkOption {
+      type = lib.types.listOf (lib.types.enum availableComponents);
       default = [
         # List of components required to complete the onboarding
         "default_config"
         "met"
         "esphome"
-      ] ++ optionals pkgs.stdenv.hostPlatform.isAarch [
+      ] ++ lib.optionals pkgs.stdenv.hostPlatform.isAarch [
         # Use the platform as an indicator that we might be running on a RaspberryPi and include
         # relevant components
         "rpi_power"
       ];
-      example = literalExpression ''
+      example = lib.literalExpression ''
         [
           "analytics"
           "default_config"
@@ -171,13 +168,13 @@ in {
       '';
     };
 
-    extraPackages = mkOption {
-      type = types.functionTo (types.listOf types.package);
+    extraPackages = lib.mkOption {
+      type = lib.types.functionTo (lib.types.listOf lib.types.package);
       default = _: [];
-      defaultText = literalExpression ''
+      defaultText = lib.literalExpression ''
         python3Packages: with python3Packages; [];
       '';
-      example = literalExpression ''
+      example = lib.literalExpression ''
         python3Packages: with python3Packages; [
           # postgresql support
           psycopg2
@@ -191,15 +188,15 @@ in {
       '';
     };
 
-    customComponents = mkOption {
-      type = types.listOf (
-        types.addCheck types.package (p: p.isHomeAssistantComponent or false) // {
+    customComponents = lib.mkOption {
+      type = lib.types.listOf (
+        lib.types.addCheck lib.types.package (p: p.isHomeAssistantComponent or false) // {
           name = "home-assistant-component";
           description = "package that is a Home Assistant component";
         }
       );
       default = [];
-      example = literalExpression ''
+      example = lib.literalExpression ''
         with pkgs.home-assistant-custom-components; [
           prometheus_sensor
         ];
@@ -211,10 +208,10 @@ in {
       '';
     };
 
-    customLovelaceModules = mkOption {
-      type = types.listOf types.package;
+    customLovelaceModules = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
       default = [];
-      example = literalExpression ''
+      example = lib.literalExpression ''
         with pkgs.home-assistant-custom-lovelace-modules; [
           mini-graph-card
           mini-media-player
@@ -231,8 +228,8 @@ in {
       '';
     };
 
-    config = mkOption {
-      type = types.nullOr (types.submodule {
+    config = lib.mkOption {
+      type = lib.types.nullOr (lib.types.submodule {
         freeformType = format.type;
         options = {
           # This is a partial selection of the most common options, so new users can quickly
@@ -241,8 +238,8 @@ in {
 
           homeassistant = {
             # https://www.home-assistant.io/docs/configuration/basic/
-            name = mkOption {
-              type = types.nullOr types.str;
+            name = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = null;
               example = "Home";
               description = ''
@@ -250,8 +247,8 @@ in {
               '';
             };
 
-            latitude = mkOption {
-              type = types.nullOr (types.either types.float types.str);
+            latitude = lib.mkOption {
+              type = lib.types.nullOr (lib.types.either lib.types.float lib.types.str);
               default = null;
               example = 52.3;
               description = ''
@@ -259,8 +256,8 @@ in {
               '';
             };
 
-            longitude = mkOption {
-              type = types.nullOr (types.either types.float types.str);
+            longitude = lib.mkOption {
+              type = lib.types.nullOr (lib.types.either lib.types.float lib.types.str);
               default = null;
               example = 4.9;
               description = ''
@@ -268,8 +265,8 @@ in {
               '';
             };
 
-            unit_system = mkOption {
-              type = types.nullOr (types.enum [ "metric" "imperial" ]);
+            unit_system = lib.mkOption {
+              type = lib.types.nullOr (lib.types.enum [ "metric" "imperial" ]);
               default = null;
               example = "metric";
               description = ''
@@ -277,8 +274,8 @@ in {
               '';
             };
 
-            temperature_unit = mkOption {
-              type = types.nullOr (types.enum [ "C" "F" ]);
+            temperature_unit = lib.mkOption {
+              type = lib.types.nullOr (lib.types.enum [ "C" "F" ]);
               default = null;
               example = "C";
               description = ''
@@ -286,10 +283,10 @@ in {
               '';
             };
 
-            time_zone = mkOption {
-              type = types.nullOr types.str;
+            time_zone = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = config.time.timeZone or null;
-              defaultText = literalExpression ''
+              defaultText = lib.literalExpression ''
                 config.time.timeZone or null
               '';
               example = "Europe/Amsterdam";
@@ -301,8 +298,8 @@ in {
 
           http = {
             # https://www.home-assistant.io/integrations/http/
-            server_host = mkOption {
-              type = types.either types.str (types.listOf types.str);
+            server_host = lib.mkOption {
+              type = lib.types.either lib.types.str (lib.types.listOf lib.types.str);
               default = [
                 "0.0.0.0"
                 "::"
@@ -313,9 +310,9 @@ in {
               '';
             };
 
-            server_port = mkOption {
+            server_port = lib.mkOption {
               default = 8123;
-              type = types.port;
+              type = lib.types.port;
               description = ''
                 The port on which to listen.
               '';
@@ -324,12 +321,12 @@ in {
 
           lovelace = {
             # https://www.home-assistant.io/lovelace/dashboards/
-            mode = mkOption {
-              type = types.enum [ "yaml" "storage" ];
+            mode = lib.mkOption {
+              type = lib.types.enum [ "yaml" "storage" ];
               default = if cfg.lovelaceConfig != null
                 then "yaml"
                 else "storage";
-              defaultText = literalExpression ''
+              defaultText = lib.literalExpression ''
                 if cfg.lovelaceConfig != null
                   then "yaml"
                 else "storage";
@@ -342,7 +339,7 @@ in {
           };
         };
       });
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           homeassistant = {
             name = "Home";
@@ -371,9 +368,9 @@ in {
       '';
     };
 
-    configWritable = mkOption {
+    configWritable = lib.mkOption {
       default = false;
-      type = types.bool;
+      type = lib.types.bool;
       description = ''
         Whether to make {file}`configuration.yaml` writable.
 
@@ -384,11 +381,11 @@ in {
       '';
     };
 
-    lovelaceConfig = mkOption {
+    lovelaceConfig = lib.mkOption {
       default = null;
-      type = types.nullOr format.type;
+      type = lib.types.nullOr format.type;
       # from https://www.home-assistant.io/lovelace/dashboards/
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           title = "My Awesome Home";
           views = [ {
@@ -409,9 +406,9 @@ in {
       '';
     };
 
-    lovelaceConfigWritable = mkOption {
+    lovelaceConfigWritable = lib.mkOption {
       default = false;
-      type = types.bool;
+      type = lib.types.bool;
       description = ''
         Whether to make {file}`ui-lovelace.yaml` writable.
 
@@ -422,17 +419,17 @@ in {
       '';
     };
 
-    package = mkOption {
+    package = lib.mkOption {
       default = pkgs.home-assistant.overrideAttrs (oldAttrs: {
         doInstallCheck = false;
       });
-      defaultText = literalExpression ''
+      defaultText = lib.literalExpression ''
         pkgs.home-assistant.overrideAttrs (oldAttrs: {
           doInstallCheck = false;
         })
       '';
-      type = types.package;
-      example = literalExpression ''
+      type = lib.types.package;
+      example = lib.literalExpression ''
         pkgs.home-assistant.override {
           extraPackages = python3Packages: with python3Packages; [
             psycopg2
@@ -449,14 +446,14 @@ in {
       '';
     };
 
-    openFirewall = mkOption {
+    openFirewall = lib.mkOption {
       default = false;
-      type = types.bool;
+      type = lib.types.bool;
       description = "Whether to open the firewall for the specified port.";
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     assertions = [
       {
         assertion = cfg.openFirewall -> cfg.config != null;
@@ -464,7 +461,7 @@ in {
       }
     ];
 
-    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.config.http.server_port ];
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.config.http.server_port ];
 
     # symlink the configuration to /etc/home-assistant
     environment.etc = lib.mkMerge [
@@ -515,13 +512,13 @@ in {
           # remove components symlinked in from below the /nix/store
           readarray -d "" components < <(find "${cfg.configDir}/custom_components" -maxdepth 1 -type l -print0)
           for component in "''${components[@]}"; do
-            if [[ "$(readlink "$component")" =~ ^${escapeShellArg builtins.storeDir} ]]; then
+            if [[ "$(readlink "$component")" =~ ^${lib.escapeShellArg builtins.storeDir} ]]; then
               rm "$component"
             fi
           done
 
           # recreate symlinks for desired components
-          declare -a components=(${escapeShellArgs cfg.customComponents})
+          declare -a components=(${lib.escapeShellArgs cfg.customComponents})
           for component in "''${components[@]}"; do
             readarray -t manifests < <(find "$component" -name manifest.json)
             readarray -t paths < <(dirname "''${manifests[@]}")
@@ -529,8 +526,8 @@ in {
           done
         '';
       in
-        (optionalString (cfg.config != null) copyConfig) +
-        (optionalString (cfg.lovelaceConfig != null) copyLovelaceConfig) +
+        (lib.optionalString (cfg.config != null) copyConfig) +
+        (lib.optionalString (cfg.lovelaceConfig != null) copyLovelaceConfig) +
         copyCustomLovelaceModules +
         copyCustomComponents
       ;
@@ -664,7 +661,7 @@ in {
         # Hardening
         AmbientCapabilities = capabilities;
         CapabilityBoundingSet = capabilities;
-        DeviceAllow = (optionals (any useComponent componentsUsingSerialDevices) [
+        DeviceAllow = (lib.optionals (lib.any useComponent componentsUsingSerialDevices) [
           "char-ttyACM rw"
           "char-ttyAMA rw"
           "char-ttyUSB rw"
@@ -689,28 +686,28 @@ in {
         ReadWritePaths = let
           # Allow rw access to explicitly configured paths
           cfgPath = [ "config" "homeassistant" "allowlist_external_dirs" ];
-          value = attrByPath cfgPath [] cfg;
-          allowPaths = if isList value then value else singleton value;
+          value = lib.attrByPath cfgPath [] cfg;
+          allowPaths = if lib.isList value then value else lib.singleton value;
         in [ "${cfg.configDir}" ] ++ allowPaths;
         RestrictAddressFamilies = [
           "AF_INET"
           "AF_INET6"
           "AF_NETLINK"
           "AF_UNIX"
-        ] ++ optionals (any useComponent componentsUsingBluetooth) [
+        ] ++ lib.optionals (lib.any useComponent componentsUsingBluetooth) [
           "AF_BLUETOOTH"
         ];
         RestrictNamespaces = true;
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
-        SupplementaryGroups = optionals (any useComponent componentsUsingSerialDevices) [
+        SupplementaryGroups = lib.optionals (lib.any useComponent componentsUsingSerialDevices) [
           "dialout"
         ];
         SystemCallArchitectures = "native";
         SystemCallFilter = [
           "@system-service"
           "~@privileged"
-        ] ++ optionals (any useComponent componentsUsingPing) [
+        ] ++ lib.optionals (lib.any useComponent componentsUsingPing) [
           "capset"
           "setuid"
         ];
