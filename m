From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: add option enabledApps
Date: Mon, 02 Jun 2025 23:40:34 +0000
Message-ID: <413422.patch.29dbbe36adcb@nixpkgs.nixlore.dev>
In-Reply-To: <413422@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422/commits/29dbbe36adcbe1f43f2802583afd47ec40f54c8a
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

witch let you define enabled/disabled apps via nix
---
 nixos/modules/services/web-apps/nextcloud.nix | 58 +++++++++++++-
 nixos/tests/nextcloud/default.nix             |  1 +
 nixos/tests/nextcloud/with-enabled-apps.nix   | 80 +++++++++++++++++++
 3 files changed, 137 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/nextcloud/with-enabled-apps.nix

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 54cbd2f4a18e..9a1ed440fce7 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -418,6 +418,16 @@ in
         Set this to false to disable the installation of apps from the global appstore. App management is always enabled regardless of this setting.
       '';
     };
+    enabledApps = mkOption {
+      type = types.nullOr (types.listOf types.str);
+      default = null;
+      example = [ ];
+      description = ''
+        If set will ensure only set apps are enabled, all other will be disabled.
+        If `extraApps` is used and `extraAppsEnable` is true, extraApps are automatically included.
+        Mandatory apps will always stay enabled, no need to add them.
+      '';
+    };
     https = mkOption {
       type = types.bool;
       default = false;
@@ -1245,11 +1255,55 @@ in
 
               ${lib.getExe occ} config:system:delete trusted_domains
 
+              # Get list of currently enabled apps
+              ENABLED_APPS=$(${lib.getExe occ} app:list --output json | ${lib.getExe pkgs.jq} -r '.enabled | keys | join(" ")')
+              TO_ENABLE_APPS=""
+              TO_DISABLE_APPS=""
+
               ${optionalString (cfg.extraAppsEnable && cfg.extraApps != { }) ''
-                # Try to enable apps
-                ${lib.getExe occ} app:enable ${concatStringsSep " " (attrNames cfg.extraApps)}
+                # Mark extra apps to enabled if not already
+                for app in ${concatStringsSep " " (attrNames cfg.extraApps)}; do
+                  if ! echo "$ENABLED_APPS" | grep -q "\b$app\b"; then
+                    TO_ENABLE_APPS="$TO_ENABLE_APPS $app"
+                    ENABLED_APPS="$ENABLED_APPS $app"
+                  fi
+                done
+              ''}
+
+              ${lib.optionalString (cfg.enabledApps != null) ''
+                # Mark specified apps to enabled if not already
+                for app in ${concatStringsSep " " (lib.unique cfg.enabledApps)}; do
+                  if ! echo "$ENABLED_APPS" | grep -q "\b$app\b"; then
+                    TO_ENABLE_APPS="$TO_ENABLE_APPS $app"
+                    ENABLED_APPS="$ENABLED_APPS $app"
+                  fi
+                done
+
+                MANDATORY_APPS=$(${lib.getExe pkgs.jq} -r '.alwaysEnabled | join(" ")' "${cfg.package}/core/shipped.json")
+
+                # List of apps that should be enabled
+                SHOULD_BE_ENABLED="$MANDATORY_APPS ${
+                  concatStringsSep " " (
+                    cfg.enabledApps ++ lib.optionals cfg.extraAppsEnable (attrNames cfg.extraApps)
+                  )
+                }"
+
+                # Mark apps that are enabled but not in our desired list to be disabled
+                for app in $ENABLED_APPS; do
+                  if ! echo "$SHOULD_BE_ENABLED" | grep -q "\b$app\b"; then
+                    TO_DISABLE_APPS="$TO_DISABLE_APPS $app"
+                  fi
+                done
               ''}
 
+              # Enable and Disable apps in an batch to speedup the process
+              if [ -n "$TO_ENABLE_APPS" ]; then
+                ${lib.getExe occ} app:enable $TO_ENABLE_APPS || { echo "Could not enable apps: $TO_ENABLE_APPS"; exit 1; }
+              fi
+              if [ -n "$TO_DISABLE_APPS" ]; then
+                ${lib.getExe occ} app:disable $TO_DISABLE_APPS || { echo "Could not disable apps: $TO_DISABLE_APPS"; exit 1; }
+              fi
+
               ${occSetTrustedDomainsCmd}
             '';
             serviceConfig.Type = "oneshot";
diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
index dc0bd933f21d..4196387755d3 100644
--- a/nixos/tests/nextcloud/default.nix
+++ b/nixos/tests/nextcloud/default.nix
@@ -135,6 +135,7 @@ let
       ./with-mysql-and-memcached.nix
       ./with-postgresql-and-redis.nix
       ./with-objectstore.nix
+      ./with-enabled-apps.nix
     ];
 in
 listToAttrs (
diff --git a/nixos/tests/nextcloud/with-enabled-apps.nix b/nixos/tests/nextcloud/with-enabled-apps.nix
new file mode 100644
index 000000000000..b2a16a2bce2d
--- /dev/null
+++ b/nixos/tests/nextcloud/with-enabled-apps.nix
@@ -0,0 +1,80 @@
+{
+  name,
+  pkgs,
+  testBase,
+  system,
+  ...
+}:
+
+with import ../../lib/testing-python.nix { inherit system pkgs; };
+runTest (
+  { config, lib, ... }:
+  {
+    inherit name;
+    meta.maintainers = lib.teams.nextcloud.members;
+
+    imports = [ testBase ];
+
+    nodes = {
+      nextcloud =
+        { config, pkgs, ... }:
+        {
+          services.nextcloud = {
+            enable = true;
+            config.dbtype = "sqlite";
+            extraApps = with config.services.nextcloud.package.packages.apps; {
+              inherit calendar contacts;
+            };
+            extraAppsEnable = true;
+
+            # Test the enabledApps functionality
+            # only enable extraApps, mandatory and specified ones
+            # This should disable e.g. activity, circles, ...
+            enabledApps = [
+              "federation"
+              "user_ldap"
+            ];
+          };
+        };
+    };
+
+    test-helpers.extraTests = ''
+      with subtest("Test enabledApps functionality"):
+          # Get list of enabled apps
+          enabled_apps_output = nextcloud.succeed("nextcloud-occ app:list --output=json")
+          import json
+          app_status = json.loads(enabled_apps_output)
+          enabled_apps = list(app_status.get("enabled", {}).keys())
+          disabled_apps = list(app_status.get("disabled", {}).keys())
+
+          print(f"Enabled apps: {enabled_apps}")
+          print(f"Disabled apps: {disabled_apps}")
+
+          # Check that contacts and calendar are enabled (from enabledApps list)
+          assert "contacts" in enabled_apps, "contacts app should be enabled, but enabled apps are: {}".format(enabled_apps)
+          assert "calendar" in enabled_apps, "calendar app should be enabled, but enabled apps are: {}".format(enabled_apps)
+
+          # Check that activity is disabled (not in enabledApps list, despite being in extraApps)
+          assert "activity" in disabled_apps, "activity app should be disabled, but disabled apps are: {}".format(disabled_apps)
+
+          # Verify mandatory app files are still enabled (these should never be disabled)
+          assert "files" in enabled_apps, "files app should be enabled, because it is mandatory but enabled apps are: {}".format(enabled_apps)
+
+      with subtest("Test app enabling/disabling persistence across service restarts"):
+          # Manually enable contacts app
+          nextcloud.succeed("nextcloud-occ app:enable activity")
+
+          # Restart nextcloud-setup service to trigger the enabledApps logic again
+          nextcloud.succeed("systemctl restart nextcloud-setup.service")
+
+          # Verify activity is disabled again after restart
+          enabled_apps_output = nextcloud.succeed("nextcloud-occ app:list --output=json")
+          app_status = json.loads(enabled_apps_output)
+          enabled_apps = list(app_status.get("enabled", {}).keys())
+          disabled_apps = list(app_status.get("disabled", {}).keys())
+
+          assert "activity" in disabled_apps, "activity should be disabled again after restart, but disabled apps are: {}".format(disabled_apps)
+          assert "calendar" in enabled_apps, "calendar should still be enabled after restart"
+    '';
+  }
+)
