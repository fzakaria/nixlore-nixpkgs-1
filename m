From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postgresql: Add finalPackage attribute
Date: Wed, 01 May 2024 10:40:46 +0000
Message-ID: <308238.patch.0ffb87a33f45@nixpkgs.nixlore.dev>
In-Reply-To: <308238@nixpkgs.nixlore.dev>
References: <308238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308238/commits/0ffb87a33f45f6b2aaf03ab037e3f54bdd0f3c0d
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows refering to the actual installed package, which is necessary
when using plugins and wanting to use postgres in scripts
---
 .../modules/services/databases/postgresql.nix | 43 +++++++++++--------
 1 file changed, 25 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 35d3ba0aa209..41a3b4a439de 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -29,20 +29,6 @@ let
 
   cfg = config.services.postgresql;
 
-  postgresql =
-    let
-      # ensure that
-      #   services.postgresql = {
-      #     enableJIT = true;
-      #     package = pkgs.postgresql_<major>;
-      #   };
-      # works.
-      base = if cfg.enableJIT then cfg.package.withJIT else cfg.package;
-    in
-    if cfg.extraPlugins == []
-      then base
-      else base.withPackages cfg.extraPlugins;
-
   toStr = value:
     if true == value then "yes"
     else if false == value then "no"
@@ -57,7 +43,7 @@ let
     touch $out
   '';
 
-  groupAccessAvailable = versionAtLeast postgresql.version "11.0";
+  groupAccessAvailable = versionAtLeast cfg.finalPackage.version "11.0";
 
 in
 
@@ -83,6 +69,27 @@ in
         example = "postgresql_15";
       };
 
+      finalPackage = mkOption {
+        type = types.package;
+        internal = true;
+        readOnly = true;
+        default =
+          let
+            # ensure that
+            #   services.postgresql = {
+            #     enableJIT = true;
+            #     package = pkgs.postgresql_<major>;
+            #   };
+            # works.
+            base = if cfg.enableJIT then cfg.package.withJIT else cfg.package;
+          in
+          if cfg.extraPlugins == [ ] then base else base.withPackages cfg.extraPlugins;
+        description = ''
+          The postgresql package that will effectively be used in the system.
+          It consists of the base package with plugins applied to it.
+        '';
+      };
+
       checkConfig = mkOption {
         type = types.bool;
         default = true;
@@ -519,7 +526,7 @@ in
 
     users.groups.postgres.gid = config.ids.gids.postgres;
 
-    environment.systemPackages = [ postgresql ];
+    environment.systemPackages = [ cfg.finalPackage ];
 
     environment.pathsToLink = [
      "/share/postgresql"
@@ -535,7 +542,7 @@ in
 
         environment.PGDATA = cfg.dataDir;
 
-        path = [ postgresql ];
+        path = [ cfg.finalPackage ];
 
         preStart =
           ''
@@ -620,7 +627,7 @@ in
             # receiving systemd's SIGINT.
             TimeoutSec = 120;
 
-            ExecStart = "${postgresql}/bin/postgres";
+            ExecStart = "${cfg.finalPackage}/bin/postgres";
           }
           (mkIf (cfg.dataDir == "/var/lib/postgresql/${cfg.package.psqlSchema}") {
             StateDirectory = "postgresql postgresql/${cfg.package.psqlSchema}";
