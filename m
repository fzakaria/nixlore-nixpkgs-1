From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/53] nixos/services.jboss: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:38 +0000
Message-ID: <337799.patch.6b4cf1d0e7cf@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/6b4cf1d0e7cf79d5c224d691d99f4175be30dea1
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/jboss/default.nix    | 37 +++++++++----------
 1 file changed, 17 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/web-servers/jboss/default.nix b/nixos/modules/services/web-servers/jboss/default.nix
index 88bd1071b35b..5db386861d37 100644
--- a/nixos/modules/services/web-servers/jboss/default.nix
+++ b/nixos/modules/services/web-servers/jboss/default.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
 
   cfg = config.services.jboss;
@@ -36,50 +33,50 @@ in
 
     services.jboss = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Whether to enable JBoss. WARNING : this package is outdated and is known to have vulnerabilities.";
       };
 
-      tempDir = mkOption {
+      tempDir = lib.mkOption {
         default = "/tmp";
-        type = types.str;
+        type = lib.types.str;
         description = "Location where JBoss stores its temp files";
       };
 
-      logDir = mkOption {
+      logDir = lib.mkOption {
         default = "/var/log/jboss";
-        type = types.str;
+        type = lib.types.str;
         description = "Location of the logfile directory of JBoss";
       };
 
-      serverDir = mkOption {
+      serverDir = lib.mkOption {
         description = "Location of the server instance files";
         default = "/var/jboss/server";
-        type = types.str;
+        type = lib.types.str;
       };
 
-      deployDir = mkOption {
+      deployDir = lib.mkOption {
         description = "Location of the deployment files";
         default = "/nix/var/nix/profiles/default/server/default/deploy/";
-        type = types.str;
+        type = lib.types.str;
       };
 
-      libUrl = mkOption {
+      libUrl = lib.mkOption {
         default = "file:///nix/var/nix/profiles/default/server/default/lib";
         description = "Location where the shared library JARs are stored";
-        type = types.str;
+        type = lib.types.str;
       };
 
-      user = mkOption {
+      user = lib.mkOption {
         default = "nobody";
         description = "User account under which jboss runs.";
-        type = types.str;
+        type = lib.types.str;
       };
 
-      useJK = mkOption {
-        type = types.bool;
+      useJK = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Whether to use to connector to the Apache HTTP server";
       };
@@ -90,7 +87,7 @@ in
 
   ###### implementation
 
-  config = mkIf config.services.jboss.enable {
+  config = lib.mkIf config.services.jboss.enable {
     systemd.services.jboss = {
       description = "JBoss server";
       script = "${jbossService}/bin/control start";
