From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] wip
Date: Sat, 07 Sep 2024 04:03:00 +0000
Message-ID: <340251.patch.517621844077@nixpkgs.nixlore.dev>
In-Reply-To: <340251@nixpkgs.nixlore.dev>
References: <340251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340251/commits/517621844077884b3f1c8ce7cf5aa51d603d0e85
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-automation/home-assistant.nix        | 51 ++++++++++---------
 nixos/tests/home-assistant.nix                |  2 +-
 .../home-assistant/component-packages.nix     |  2 +-
 pkgs/servers/home-assistant/default.nix       | 26 +++++-----
 pkgs/servers/home-assistant/tests.nix         |  2 +-
 5 files changed, 42 insertions(+), 41 deletions(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 1a2f79d99076..4b4aa5c7705d 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -52,11 +52,11 @@ let
   lovelaceConfigFile = format.generate "ui-lovelace.yaml" cfg.lovelaceConfig;
 
   # Components advertised by the home-assistant package
-  availableComponents = cfg.package.availableComponents;
+  inherit (cfg.package) availableIntegrations;
 
   # Components that were added by overriding the package
-  explicitComponents = cfg.package.extraComponents;
-  useExplicitComponent = component: elem component explicitComponents;
+  explicitIntegrations = cfg.package.integrations;
+  useIntegrationFromPackage = component: elem component explicitIntegrations;
 
   # Given a component "platform", looks up whether it is used in the config
   # as `platform = "platform";`.
@@ -77,23 +77,24 @@ let
       concatMap usedPlatforms config
     else [ ];
 
-  useComponentPlatform = component: elem component (usedPlatforms cfg.config);
+  useIntegrationFromPlatform = integration: elem integration (usedPlatforms cfg.config);
+  useIntegrationFromConfig = integration: hasAttrByPath (splitString "." integration) cfg.config;
 
-  # Returns whether component is used in config, explicitly passed into package or
+  # Returns whether integration is used in config, explicitly passed into package or
   # configured in the module.
-  useComponent = component:
-    hasAttrByPath (splitString "." component) cfg.config
-    || useComponentPlatform component
-    || useExplicitComponent component
-    || builtins.elem component (cfg.extraComponents ++ cfg.defaultIntegrations);
+  useIntegration = integration:
+    useIntegrationFromConfig integration
+    || useIntegrationFromPlatform integration
+    || useIntegrationFromPackage integration
+    || elem integration (cfg.defaultIntegrations ++ cfg.integrations);
 
-  # Final list of components passed into the package to include required dependencies
-  extraComponents = filter useComponent availableComponents;
+  # Final list of integrations passed into the package to include required dependencies
+  integrations = filter useIntegration availableIntegrations;
 
-  package = (cfg.package.override (oldArgs: {
+  finalPackage = (cfg.package.override (oldArgs: {
     # Respect overrides that already exist in the passed package and
     # concat it with values passed via the module.
-    extraComponents = oldArgs.integrations or [] ++ integrations;
+    integrations = oldArgs.integrations or [] ++ integrations;
     extraPackages = ps: (oldArgs.extraPackages or (_: []) ps)
       ++ (cfg.extraPythonPackages ps)
       ++ (concatMap (component: component.propagatedBuildInputs or []) cfg.integrationPackages);
@@ -152,7 +153,7 @@ in {
     };
 
     defaultIntegrations = mkOption {
-      type = types.listOf (types.enum availableComponents);
+      type = types.listOf (types.enum availableIntegrations);
       # https://github.com/home-assistant/core/blob/2024.8.3/homeassistant/bootstrap.py#L178
       default = [
         # core functionality
@@ -191,7 +192,7 @@ in {
     };
 
     integrations = mkOption {
-      type = types.listOf (types.enum availableComponents);
+      type = types.listOf (types.enum availableIntegrations);
       default = [
         # List of components required to complete the onboarding
         # homeassistant/components/onboarding/__init__.py
@@ -584,23 +585,23 @@ in {
         copyLovelaceResources +
         copyIntegrationPackages
       ;
-      environment.PYTHONPATH = package.pythonPath;
+      environment.PYTHONPATH = finalPackage.pythonPath;
       serviceConfig = let
         # List of capabilities to equip home-assistant with, depending on configured components
         capabilities = unique ([
           # Empty string first, so we will never accidentally have an empty capability bounding set
           # https://github.com/NixOS/nixpkgs/issues/120617#issuecomment-830685115
           ""
-        ] ++ optionals (any useComponent componentsUsingBluetooth) [
+        ] ++ optionals (any useIntegration componentsUsingBluetooth) [
           # Required for interaction with hci devices and bluetooth sockets, identified by bluetooth-adapters dependency
           # https://www.home-assistant.io/integrations/bluetooth_le_tracker/#rootless-setup-on-core-installs
           "CAP_NET_ADMIN"
           "CAP_NET_RAW"
-        ] ++ optionals (useComponent "emulated_hue") [
+        ] ++ optionals (useIntegration "emulated_hue") [
           # Alexa looks for the service on port 80
           # https://www.home-assistant.io/integrations/emulated_hue
           "CAP_NET_BIND_SERVICE"
-        ] ++ optionals (useComponent "nmap_tracker") [
+        ] ++ optionals (useIntegration "nmap_tracker") [
           # https://www.home-assistant.io/integrations/nmap_tracker#linux-capabilities
           "CAP_NET_ADMIN"
           "CAP_NET_BIND_SERVICE"
@@ -713,7 +714,7 @@ in {
         ];
       in {
         ExecStart = escapeSystemdExecArgs ([
-          (lib.getExe package)
+          (lib.getExe finalPackage)
           "--config" cfg.configDir
         ] ++ cfg.extraArgs);
         ExecReload = (escapeSystemdExecArgs [
@@ -734,7 +735,7 @@ in {
         # Hardening
         AmbientCapabilities = capabilities;
         CapabilityBoundingSet = capabilities;
-        DeviceAllow = (optionals (any useComponent componentsUsingSerialDevices) [
+        DeviceAllow = (optionals (any useIntegration componentsUsingSerialDevices) [
           "char-ttyACM rw"
           "char-ttyAMA rw"
           "char-ttyUSB rw"
@@ -767,20 +768,20 @@ in {
           "AF_INET6"
           "AF_NETLINK"
           "AF_UNIX"
-        ] ++ optionals (any useComponent componentsUsingBluetooth) [
+        ] ++ optionals (any useIntegration componentsUsingBluetooth) [
           "AF_BLUETOOTH"
         ];
         RestrictNamespaces = true;
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
-        SupplementaryGroups = optionals (any useComponent componentsUsingSerialDevices) [
+        SupplementaryGroups = optionals (any useIntegration componentsUsingSerialDevices) [
           "dialout"
         ];
         SystemCallArchitectures = "native";
         SystemCallFilter = [
           "@system-service"
           "~@privileged"
-        ] ++ optionals (any useComponent componentsUsingPing) [
+        ] ++ optionals (any useIntegration componentsUsingPing) [
           "capset"
           "setuid"
         ];
diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
index f81fab1e2aa4..826ec9680b83 100644
--- a/nixos/tests/home-assistant.nix
+++ b/nixos/tests/home-assistant.nix
@@ -28,7 +28,7 @@ in {
         extraPackages = ps: with ps; [
           colorama
         ];
-        extraComponents = [
+        integrations = [
           # test char-tty device allow propagation into the service
           "zha"
          ];
diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 860dadafe331..0219d77d5d08 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -4926,7 +4926,7 @@
     ];
   };
   # components listed in tests/components for which all dependencies are packaged
-  supportedComponentsWithTests = [
+  testableIntegrations = [
     "abode"
     "accuweather"
     "acmeda"
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 926594103e00..eec2ee87f98a 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -11,8 +11,8 @@
 , home-assistant
 , testers
 
-# Look up dependencies of specified components in component-packages.nix
-, extraComponents ? [ ]
+# Look up dependencies of specified integrations in component-packages.nix
+, integrations ? [ ]
 
 # Additional packages to add to propagatedBuildInputs
 , extraPackages ? ps: []
@@ -400,25 +400,25 @@ let
     packageOverrides = lib.composeManyExtensions (defaultOverrides ++ [ packageOverrides ]);
   };
 
-  componentPackages = import ./component-packages.nix;
+  metadata = import ./component-packages.nix;
 
-  availableComponents = builtins.attrNames componentPackages.components;
+  availableIntegrations = builtins.attrNames metadata.components;
 
-  inherit (componentPackages) supportedComponentsWithTests;
+  inherit (metadata) testableIntegrations;
 
-  getPackages = component: componentPackages.components.${component};
+  getPackages = component: metadata.components.${component};
 
-  componentBuildInputs = lib.concatMap (component: getPackages component python.pkgs) extraComponents;
+  integrationDependencies = lib.concatMap (component: getPackages component python.pkgs) integrations;
 
   # Ensure that we are using a consistent package set
-  extraBuildInputs = extraPackages python.pkgs;
+  extraDependencies = extraPackages python.pkgs;
 
   # Don't forget to run update-component-packages.py after updating
   hassVersion = "2024.9.1";
 
 in python.pkgs.buildPythonApplication rec {
   pname = "homeassistant";
-  version = assert (componentPackages.version == hassVersion); hassVersion;
+  version = assert (metadata.version == hassVersion); hassVersion;
   pyproject = true;
 
   # check REQUIRED_PYTHON_VER in homeassistant/const.py
@@ -621,12 +621,12 @@ in python.pkgs.buildPythonApplication rec {
 
   passthru = {
     inherit
-      availableComponents
-      extraComponents
+      availableIntegrations
+      integrations
       getPackages
       python
-      supportedComponentsWithTests;
-    pythonPath = python.pkgs.makePythonPath (componentBuildInputs ++ extraBuildInputs);
+      testableIntegrations;
+    pythonPath = python.pkgs.makePythonPath (integrationDependencies ++ extraDependencies);
     frontend = python.pkgs.home-assistant-frontend;
     intents = python.pkgs.home-assistant-intents;
     tests = {
diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index e13d75356ae4..8e5be745d0f9 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -145,4 +145,4 @@ in lib.listToAttrs (map (component: lib.nameValuePair component (
       platforms = lib.platforms.linux;
     };
   })
-)) home-assistant.supportedComponentsWithTests)
+)) home-assistant.testableIntegrations)
