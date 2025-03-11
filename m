From: "Jennifer Graul" <jgraul@relaix.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/librenms: regenerate caches after every package change
Date: Tue, 11 Mar 2025 07:59:56 +0000
Message-ID: <388914.patch.232494bd5ce3@nixpkgs.nixlore.dev>
In-Reply-To: <388914@nixpkgs.nixlore.dev>
References: <388914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388914/commits/232494bd5ce36ee2f920b6a36c0d904da4c408d9
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LibreNMS cache may contain paths to the old package and may break
when the old package is removed. So it is not enough to clear the cache
only on version updates, as the package will also change when build
inputs change.

This commit updates the setup script to regenerate the cache on every
package change. In addition, it now only performs migrations when the
package version has changed, since the migrations only change on version
updates and don't need to be applied on every package change.
---
 .../modules/services/monitoring/librenms.nix  | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index 599117b07356..bc431e31a534 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -603,9 +603,10 @@ in
         ''
       )
       + ''
-        # clear cache after update (before migrations)
-        OLD_VERSION=$(cat ${cfg.dataDir}/version)
-        if [[ $OLD_VERSION != "${package.version}" ]]; then
+        # clear cache if package has changed (cache may contain cached paths
+        # to the old package)
+        OLD_PACKAGE=$(cat ${cfg.dataDir}/package)
+        if [[ $OLD_PACKAGE != "${package}" ]]; then
           rm -r ${cfg.dataDir}/cache/*
         fi
 
@@ -616,16 +617,21 @@ in
           echo "${lib.boolToString cfg.enableOneMinutePolling}" > ${cfg.dataDir}/one_minute_enabled
         fi
 
-        # migrate db
-        ${artisanWrapper}/bin/librenms-artisan migrate --force --no-interaction
-
-        # regenerate cache after migrations after update
+        # migrate db if package version has changed
+        # not necessary for every package change
+        OLD_VERSION=$(cat ${cfg.dataDir}/version)
         if [[ $OLD_VERSION != "${package.version}" ]]; then
+          ${artisanWrapper}/bin/librenms-artisan migrate --force --no-interaction
+          echo "${package.version}" > ${cfg.dataDir}/version
+        fi
+
+        # regenerate cache if package has changed
+        if [[ $OLD_PACKAGE != "${package}" ]]; then
           ${artisanWrapper}/bin/librenms-artisan view:clear
           ${artisanWrapper}/bin/librenms-artisan optimize:clear
           ${artisanWrapper}/bin/librenms-artisan view:cache
           ${artisanWrapper}/bin/librenms-artisan optimize
-          echo "${package.version}" > ${cfg.dataDir}/version
+          echo "${package}" > ${cfg.dataDir}/package
         fi
       '';
     };
@@ -693,6 +699,7 @@ in
       "d ${cfg.dataDir}                              0750 ${cfg.user} ${cfg.group} - -"
       "f ${cfg.dataDir}/.env                         0600 ${cfg.user} ${cfg.group} - -"
       "f ${cfg.dataDir}/version                      0600 ${cfg.user} ${cfg.group} - -"
+      "f ${cfg.dataDir}/package                      0600 ${cfg.user} ${cfg.group} - -"
       "f ${cfg.dataDir}/one_minute_enabled           0600 ${cfg.user} ${cfg.group} - -"
       "f ${cfg.dataDir}/config.json                  0600 ${cfg.user} ${cfg.group} - -"
       "d ${cfg.dataDir}/storage                      0700 ${cfg.user} ${cfg.group} - -"
