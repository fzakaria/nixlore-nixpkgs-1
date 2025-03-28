From: "n" <twohexed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] nixos/chromium: simple option to install chromium system-wide
Date: Fri, 28 Mar 2025 15:17:02 +0000
Message-ID: <394028.patch.2dd397b1805e@nixpkgs.nixlore.dev>
In-Reply-To: <394028@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028/commits/2dd397b1805ecbbefb4636acd842a9259cb0b2a7
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently, unlike Firefox, Chromium (and its respective forks) can only be installed via `systemPackages`, since we already handle a lot of chromium and chrome policies/configurations on a system-wide level, it would be nice to have an option to `programs.chromium.enable` and `programs.chromium.package` as well which installs the specified chromium package (and browser) system-wide
---
 nixos/modules/programs/chromium.nix | 84 +++++++++++++++++------------
 1 file changed, 49 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index 9b07c19ff8c0..7848a764f4a1 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -22,7 +22,17 @@ in
 
   options = {
     programs.chromium = {
-      enable = lib.mkEnableOption "policies for chromium based browsers like Chromium, Google Chrome or Brave";
+      enable = lib.mkEnableOption "{command}`chromium` policies";
+
+      package = lib.mkOption {
+        type = lib.types.package;
+        default = pkgs.chromium;
+        description = "Chromium package to install, `programs.chromium.enable` must be `true`.";
+        defaultText = lib.literalExpression "pkgs.chromium";
+        relatedPackages = [
+          "ungoogled-chromium"
+        ];
+      };
 
       enablePlasmaBrowserIntegration = lib.mkEnableOption "Native Messaging Host for Plasma Browser Integration";
 
@@ -128,40 +138,44 @@ in
   ###### implementation
 
   config = {
-    environment.etc = lib.mkIf cfg.enable {
-      # for chromium
-      "chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json" =
-        lib.mkIf cfg.enablePlasmaBrowserIntegration
-          {
-            source = "${cfg.plasmaBrowserIntegrationPackage}/etc/chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json";
-          };
-      "chromium/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
-        text = builtins.toJSON defaultProfile;
-      };
-      "chromium/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
-        text = builtins.toJSON cfg.extraOpts;
-      };
-      "chromium/initial_preferences" = lib.mkIf (cfg.initialPrefs != { }) {
-        text = builtins.toJSON cfg.initialPrefs;
-      };
-      # for google-chrome https://www.chromium.org/administrators/linux-quick-start
-      "opt/chrome/native-messaging-hosts/org.kde.plasma.browser_integration.json" =
-        lib.mkIf cfg.enablePlasmaBrowserIntegration
-          {
-            source = "${cfg.plasmaBrowserIntegrationPackage}/etc/opt/chrome/native-messaging-hosts/org.kde.plasma.browser_integration.json";
-          };
-      "opt/chrome/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
-        text = builtins.toJSON defaultProfile;
-      };
-      "opt/chrome/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
-        text = builtins.toJSON cfg.extraOpts;
-      };
-      # for brave
-      "brave/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
-        text = builtins.toJSON defaultProfile;
-      };
-      "brave/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
-        text = builtins.toJSON cfg.extraOpts;
+    environment = {
+      systemPackages = lib.mkIf (cfg.enable && cfg.package != null) [ cfg.package ];;
+
+      etc = lib.mkIf cfg.enable {
+        # for chromium
+        "chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json" =
+          lib.mkIf cfg.enablePlasmaBrowserIntegration
+            {
+              source = "${cfg.plasmaBrowserIntegrationPackage}/etc/chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json";
+            };
+        "chromium/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
+          text = builtins.toJSON defaultProfile;
+        };
+        "chromium/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
+          text = builtins.toJSON cfg.extraOpts;
+        };
+        "chromium/initial_preferences" = lib.mkIf (cfg.initialPrefs != { }) {
+          text = builtins.toJSON cfg.initialPrefs;
+        };
+        # for google-chrome https://www.chromium.org/administrators/linux-quick-start
+        "opt/chrome/native-messaging-hosts/org.kde.plasma.browser_integration.json" =
+          lib.mkIf cfg.enablePlasmaBrowserIntegration
+            {
+              source = "${cfg.plasmaBrowserIntegrationPackage}/etc/opt/chrome/native-messaging-hosts/org.kde.plasma.browser_integration.json";
+            };
+        "opt/chrome/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
+          text = builtins.toJSON defaultProfile;
+        };
+        "opt/chrome/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
+          text = builtins.toJSON cfg.extraOpts;
+        };
+        # for brave
+        "brave/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
+          text = builtins.toJSON defaultProfile;
+        };
+        "brave/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
+          text = builtins.toJSON cfg.extraOpts;
+        };
       };
     };
   };
