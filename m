From: "Nimit" <twohexed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] nixos/chromium: refactor
Date: Fri, 28 Mar 2025 15:17:07 +0000
Message-ID: <394028.patch.e27da664b01b@nixpkgs.nixlore.dev>
In-Reply-To: <394028@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028/commits/e27da664b01bd21faf89b3cf9a64215d4c6a8f26
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this, I've implemented a few module options as well as variables to
handle etc files and the type of the browser that user specifies; please
let me know if there are any changes required; I'll do my best to
help
---
 nixos/modules/programs/chromium.nix | 122 +++++++++++++++++++---------
 1 file changed, 83 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index 6ebfdb74872d..593bdf4b79ed 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -15,6 +15,65 @@ let
     DefaultSearchProviderSuggestURL = cfg.defaultSearchProviderSuggestURL;
     ExtensionInstallForcelist = cfg.extensions;
   };
+
+  browserType =
+    if cfg.package == null then
+      null
+    else
+      let
+        packageName = cfg.package.pname or (builtins.baseNameOf cfg.package);
+      in
+      lib.optionalString (lib.hasPrefix "google-chrome" packageName) "chrome"
+      ++ lib.optionalString (lib.hasPrefix "brave-browser" packageName) "brave"
+      ++ lib.optionalString (
+        lib.hasPrefix "ungoogled-chromium" packageName || lib.hasPrefix "chromium" packageName
+      ) "chromium";
+
+  browserEtcConfig = {
+    chromium = {
+      "chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json" =
+        lib.mkIf (cfg.enablePlasmaBrowserIntegration)
+          {
+            source = "${cfg.plasmaBrowserIntegrationPackage}/etc/chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json";
+          };
+      "chromium/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
+        text = builtins.toJSON defaultProfile;
+      };
+      "chromium/policies/managed/extra.json" = lib.mkIf (mergedExtraOpts != { }) {
+        text = builtins.toJSON mergedExtraOpts;
+      };
+      "chromium/initial_preferences" = lib.mkIf (cfg.initialPrefs != { }) {
+        text = builtins.toJSON cfg.initialPrefs;
+      };
+    };
+
+    chrome = {
+      "opt/chrome/native-messaging-hosts/org.kde.plasma.browser_integration.json" =
+        lib.mkIf (cfg.enablePlasmaBrowserIntegration)
+          {
+            source = "${cfg.plasmaBrowserIntegrationPackage}/etc/opt/chrome/native-messaging-hosts/org.kde.plasma.browser_integration.json";
+          };
+      "opt/chrome/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
+        text = builtins.toJSON defaultProfile;
+      };
+      "opt/chrome/policies/managed/extra.json" = lib.mkIf (mergedExtraOpts != { }) {
+        text = builtins.toJSON mergedExtraOpts;
+      };
+    };
+
+    brave = {
+      "brave/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
+        text = builtins.toJSON defaultProfile;
+      };
+      "brave/policies/managed/extra.json" = lib.mkIf (mergedExtraOpts != { }) {
+        text = builtins.toJSON mergedExtraOpts;
+      };
+    };
+  };
+
+  mergedExtraOpts = browserPolicies // cfg.extraOpts;
+  browserPolicies = cfg.policies.${browserType} or { };
+  selectedBrowserConfig = browserEtcConfig.${browserType} or { };
 in
 
 {
@@ -22,14 +81,15 @@ in
 
   options = {
     programs.chromium = {
-      enable = lib.mkEnableOption "{command}`chromium` policies";
+      enable = lib.mkEnableOption "Enable Chrome or Chromium browser";
 
       package = lib.mkOption {
         type = lib.types.package;
         default = null;
-        description = "Chromium package to install, `programs.chromium.enable` must be `true`.";
+        description = "Chromium browser package to install, `programs.chromium.enable` must be `true`.";
         defaultText = lib.literalExpression "pkgs.chromium";
         relatedPackages = [
+          "brave"
           "ungoogled-chromium"
         ];
       };
@@ -132,6 +192,25 @@ in
           }
         '';
       };
+
+      policies = lib.mkOption {
+        type = lib.types.attrsOf (lib.types.attrs);
+        default = { };
+        description = "Browser-specific policies.";
+        example = lib.literalExpression ''
+          {
+            chrome = {
+              BrowserSignin = 0;
+            };
+            chromium = {
+              SyncDisabled = true;
+            };
+            brave = {
+              HomepageLocation = "https://brave.com/";
+            };
+          }
+        '';
+      };
     };
   };
 
@@ -139,44 +218,9 @@ in
 
   config = {
     environment = {
-      systemPackages = lib.mkIf (cfg.enable && cfg.package != null) [ cfg.package ];
+      etc = lib.mkIf cfg.enable selectedBrowserConfig;
 
-      etc = lib.mkIf cfg.enable {
-        # for chromium
-        "chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json" =
-          lib.mkIf cfg.enablePlasmaBrowserIntegration
-            {
-              source = "${cfg.plasmaBrowserIntegrationPackage}/etc/chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json";
-            };
-        "chromium/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
-          text = builtins.toJSON defaultProfile;
-        };
-        "chromium/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
-          text = builtins.toJSON cfg.extraOpts;
-        };
-        "chromium/initial_preferences" = lib.mkIf (cfg.initialPrefs != { }) {
-          text = builtins.toJSON cfg.initialPrefs;
-        };
-        # for google-chrome https://www.chromium.org/administrators/linux-quick-start
-        "opt/chrome/native-messaging-hosts/org.kde.plasma.browser_integration.json" =
-          lib.mkIf cfg.enablePlasmaBrowserIntegration
-            {
-              source = "${cfg.plasmaBrowserIntegrationPackage}/etc/opt/chrome/native-messaging-hosts/org.kde.plasma.browser_integration.json";
-            };
-        "opt/chrome/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
-          text = builtins.toJSON defaultProfile;
-        };
-        "opt/chrome/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
-          text = builtins.toJSON cfg.extraOpts;
-        };
-        # for brave
-        "brave/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
-          text = builtins.toJSON defaultProfile;
-        };
-        "brave/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
-          text = builtins.toJSON cfg.extraOpts;
-        };
-      };
+      systemPackages = lib.mkIf (cfg.enable && cfg.package != null) [ cfg.package ];
     };
   };
 }
