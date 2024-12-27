From: "Jennifer Graul" <jgraul@relaix.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/librenms: enable optimizations and view-cache
Date: Fri, 27 Dec 2024 09:03:33 +0000
Message-ID: <368508.patch.884cf43329d0@nixpkgs.nixlore.dev>
In-Reply-To: <368508@nixpkgs.nixlore.dev>
References: <368508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368508/commits/884cf43329d01814aae1b75a2414918b9bd0ad17
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables optimizations and view cache for the librenms module.
Optimizations and view cache are both regenerated with each package
update.

(cherry picked from commit 6abc69d2cf9086e572b34e0803e84baff4ee4f46)
---
 nixos/modules/services/monitoring/librenms.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index 5275d61ecbdf..6e7b5b3de4c8 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -603,10 +603,14 @@ in
         ''
       )
       + ''
-        # clear cache after update
+        # clear cache after update and regenerate optimizations
         OLD_VERSION=$(cat ${cfg.dataDir}/version)
         if [[ $OLD_VERSION != "${package.version}" ]]; then
           rm -r ${cfg.dataDir}/cache/*
+          ${artisanWrapper}/bin/librenms-artisan view:clear
+          ${artisanWrapper}/bin/librenms-artisan optimize:clear
+          ${artisanWrapper}/bin/librenms-artisan view:cache
+          ${artisanWrapper}/bin/librenms-artisan optimize
           echo "${package.version}" > ${cfg.dataDir}/version
         fi
 
