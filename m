From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postgresql: Add finalPackage attribute
Date: Wed, 11 Dec 2024 15:34:37 +0000
Message-ID: <364261.patch.0bdb7a72b134@nixpkgs.nixlore.dev>
In-Reply-To: <364261@nixpkgs.nixlore.dev>
References: <364261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364261/commits/0bdb7a72b134a77b18b4a1e04b70ebb0573e9e1e
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows refering to the actual installed package, which is necessary
when using plugins and wanting to use postgres in scripts
---
 .../modules/services/databases/postgresql.nix | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index f113bf2d510a..59fef3824d85 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -71,7 +71,7 @@ let
     touch $out
   '';
 
-  groupAccessAvailable = versionAtLeast postgresql.version "11.0";
+  groupAccessAvailable = versionAtLeast cfg.finalPackage.version "11.0";
 
   extensionNames = map getName postgresql.installedExtensions;
   extensionInstalled = extension: elem extension extensionNames;
@@ -113,6 +113,17 @@ in
         example = "postgresql_15";
       };
 
+      finalPackage = mkOption {
+        type = types.package;
+        readOnly = true;
+        default = postgresql;
+        defaultText = "with config.services.postgresql; package.withPackages extensions";
+        description = ''
+          The postgresql package that will effectively be used in the system.
+          It consists of the base package with plugins applied to it.
+        '';
+      };
+
       checkConfig = mkOption {
         type = types.bool;
         default = true;
@@ -583,7 +594,7 @@ in
 
     users.groups.postgres.gid = config.ids.gids.postgres;
 
-    environment.systemPackages = [ postgresql ];
+    environment.systemPackages = [ cfg.finalPackage ];
 
     environment.pathsToLink = [
       "/share/postgresql"
@@ -601,7 +612,7 @@ in
 
       environment.PGDATA = cfg.dataDir;
 
-      path = [ postgresql ];
+      path = [ cfg.finalPackage ];
 
       preStart = ''
         if ! test -e ${cfg.dataDir}/PG_VERSION; then
@@ -682,7 +693,7 @@ in
           # receiving systemd's SIGINT.
           TimeoutSec = 120;
 
-          ExecStart = "${postgresql}/bin/postgres";
+          ExecStart = "${cfg.finalPackage}/bin/postgres";
 
           # Hardening
           CapabilityBoundingSet = [ "" ];
@@ -733,7 +744,6 @@ in
 
       unitConfig.RequiresMountsFor = "${cfg.dataDir}";
     };
-
   };
 
   meta.doc = ./postgresql.md;
