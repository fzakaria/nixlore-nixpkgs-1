From: "Jennifer Graul" <jgraul@relaix.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/librenms: fix optimizations and view cache on new installations
Date: Fri, 27 Dec 2024 10:59:54 +0000
Message-ID: <368519.patch.b4e9af00229d@nixpkgs.nixlore.dev>
In-Reply-To: <368519@nixpkgs.nixlore.dev>
References: <368519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368519/commits/b4e9af00229df4d29a4ce6819f88cfb256437b92
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The optimizations and view-cache require an initialized database to
work, so the current state breaks new installations. This commit fixes
that by performing the optimizations and view caching after the database
migrations.
---
 nixos/modules/services/monitoring/librenms.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index 6e7b5b3de4c8..e3f0d486ae69 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -603,15 +603,10 @@ in
         ''
       )
       + ''
-        # clear cache after update and regenerate optimizations
+        # clear cache after update (before migrations)
         OLD_VERSION=$(cat ${cfg.dataDir}/version)
         if [[ $OLD_VERSION != "${package.version}" ]]; then
           rm -r ${cfg.dataDir}/cache/*
-          ${artisanWrapper}/bin/librenms-artisan view:clear
-          ${artisanWrapper}/bin/librenms-artisan optimize:clear
-          ${artisanWrapper}/bin/librenms-artisan view:cache
-          ${artisanWrapper}/bin/librenms-artisan optimize
-          echo "${package.version}" > ${cfg.dataDir}/version
         fi
 
         # convert rrd files when the oneMinutePolling option is changed
@@ -623,6 +618,15 @@ in
 
         # migrate db
         ${artisanWrapper}/bin/librenms-artisan migrate --force --no-interaction
+
+        # regenerate cache after migrations after update
+        if [[ $OLD_VERSION != "${package.version}" ]]; then
+          ${artisanWrapper}/bin/librenms-artisan view:clear
+          ${artisanWrapper}/bin/librenms-artisan optimize:clear
+          ${artisanWrapper}/bin/librenms-artisan view:cache
+          ${artisanWrapper}/bin/librenms-artisan optimize
+          echo "${package.version}" > ${cfg.dataDir}/version
+        fi
       '';
     };
 
