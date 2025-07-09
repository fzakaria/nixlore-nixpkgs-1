From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Wed, 09 Jul 2025 12:52:43 +0000
Message-ID: <413422.c3052566821@nixpkgs.nixlore.dev>
In-Reply-To: <413422@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#issuecomment-3052566821
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 412800a35c50..9463965d0d80 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -1257,29 +1257,27 @@ in
 
               # Get list of currently enabled apps
               ENABLED_APPS=$(${lib.getExe occ} app:list --output json | ${lib.getExe pkgs.jq} -r '.enabled | keys | join(" ")')
+              TO_ENABLE_APPS=""
+              TO_DISABLE_APPS=""
 
               ${optionalString (cfg.extraAppsEnable && cfg.extraApps != { }) ''
-                # Try to enable extra apps
+                # Mark extra apps to enabled if not already
                 for app in ${concatStringsSep " " (attrNames cfg.extraApps)}; do
                   if ! echo "$ENABLED_APPS" | grep -q "\b$app\b"; then
-                    ${lib.getExe occ} app:enable "$app" || { echo "Could not enable app $app"; exit 1; }
+                    TO_ENABLE_APPS="$TO_ENABLE_APPS $app"
                     ENABLED_APPS="$ENABLED_APPS $app"
                   fi
                 done
               ''}
 
               ${lib.optionalString (cfg.enabledApps != null) ''
-                # Enable specified apps only if not already enabled
-                TO_ENABLE_APPS=""
+                # Mark specified apps to enabled if not already
                 for app in ${concatStringsSep " " (lib.unique cfg.enabledApps)}; do
                   if ! echo "$ENABLED_APPS" | grep -q "\b$app\b"; then
                     TO_ENABLE_APPS="$TO_ENABLE_APPS $app"
                     ENABLED_APPS="$ENABLED_APPS $app"
                   fi
                 done
-                if [ -n "$TO_ENABLE_APPS" ]; then
-                  ${lib.getExe occ} app:enable $TO_ENABLE_APPS || { echo "Could not enable apps: $TO_ENABLE_APPS"; exit 1; }
-                fi
 
                 MANDATORY_APPS=$(${lib.getExe pkgs.jq} -r '.alwaysEnabled | join(" ")' "${cfg.package}/core/shipped.json")
 
@@ -1296,14 +1294,22 @@ in
                 # Sort and make SHOULD_BE_ENABLED apps unique
                 SHOULD_BE_ENABLED=$(echo $SHOULD_BE_ENABLED | tr ' ' '\n' | sort -u | tr '\n' ' ' | sed 's/ $//')
 
-                # Disable apps that are enabled but not in our desired list
+                # Mark apps that are enabled but not in our desired list to be disabled
                 for app in $ENABLED_APPS; do
                   if ! echo "$SHOULD_BE_ENABLED" | grep -q "\b$app\b"; then
-                    ${lib.getExe occ} app:disable "$app" || { echo "Could not disable app $app"; exit 1; }
+                    TO_DISABLE_APPS="$TO_DISABLE_APPS $app"
                   fi
                 done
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
```

made the setup faster by batching
