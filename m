From: "Andrew Morgan" <andrew@amorgan.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mealie: Add `user` option to set user mealie will run as
Date: Tue, 07 May 2024 23:15:58 +0000
Message-ID: <309969.patch.727704f3c22c@nixpkgs.nixlore.dev>
In-Reply-To: <309969@nixpkgs.nixlore.dev>
References: <309969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309969/commits/727704f3c22c62e571642c38a24a97fb1663ee66
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new option will make it easier for users to use a custom data
directory. Instead of purely relying on systemd to dynamically generate
a user (which likely then won't have permission to write to a custom
data directory), instead you can now specify a user with the correct
permissions that mealie should run as.

The `DynamicUser` systemd option will not generate a user if a user with
the same name already exists.
---
 nixos/modules/services/web-apps/mealie.nix | 70 ++++++++++++++++++++--
 1 file changed, 66 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
index 0d41cffd3d9d..75e2b9ab0e86 100644
--- a/nixos/modules/services/web-apps/mealie.nix
+++ b/nixos/modules/services/web-apps/mealie.nix
@@ -9,6 +9,58 @@ in
 
     package = lib.mkPackageOption pkgs "mealie" { };
 
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "mealie";
+      description = ''
+        The user mealie will run as. If set to `"mealie"` and a user named `"mealie"`
+        does not already exist, systemd will dynamically create a `"mealie"` user
+        that exists for as long as the `mealie` service is running.
+
+        If a custom data directory for mealie is set (using the `DATA_DIR`
+        environment variable), the dynamically-created `"mealie"` user may not
+        have permission to write to that directory. This is complicated by the
+        fact that dynamic users have a different UID each time they are created.
+
+        In that case, it is recommended to create a user yourself with write
+        permissions to the custom `DATA_DIR`, and supply that user's name to
+        this option.
+
+        Alternatively, you may create a user named `"mealie"`, give it the appropriate
+        permissions and then leave this option as the default value. That user,
+        with a stable UID, will then be used and systemd will not dynamically
+        generate a new one.
+      '';
+      example = lib.literalExpression ''
+        {
+          # Create a user for mealie to run as.
+          users.users.mealie = {
+            isSystemUser = true;
+            description = "Mealie service user";
+            group = "mealie";
+            createHome = false;
+          };
+
+          # Ensure that the data directory allows
+          # the mealie user to read and write to it.
+          systemd.tmpfiles.rules = [
+            "d /path/to/data/directory 0755 mealie mealie -"
+          ];
+
+          # Enable mealie and set a custom data directory.
+          services.mealie = {
+            enable = true;
+            user = "mealie";
+            settings = {
+              DATA_DIR = "/path/to/data/directory";
+
+              // Additional options...
+            };
+          };
+        }
+      '';
+    };
+
     listenAddress = lib.mkOption {
       type = lib.types.str;
       default = "0.0.0.0";
@@ -48,7 +100,7 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    systemd.services.mealie = {
+    systemd.services.mealie = rec {
       description = "Mealie, a self hosted recipe manager and meal planner";
 
       after = [ "network-online.target" ];
@@ -57,7 +109,7 @@ in
 
       environment = {
         PRODUCTION = "true";
-        ALEMBIC_CONFIG_FILE="${pkg}/config/alembic.ini";
+        ALEMBIC_CONFIG_FILE = "${pkg}/config/alembic.ini";
         API_PORT = toString cfg.port;
         BASE_URL = "http://localhost:${cfg.port}";
         DATA_DIR = "/var/lib/mealie";
@@ -66,13 +118,23 @@ in
 
       serviceConfig = {
         DynamicUser = true;
-        User = "mealie";
+        User = cfg.user;
         ExecStartPre = "${pkg}/libexec/init_db";
         ExecStart = "${lib.getExe pkg} -b ${cfg.listenAddress}:${builtins.toString cfg.port}";
         EnvironmentFile = lib.mkIf (cfg.credentialsFile != null) cfg.credentialsFile;
         StateDirectory = "mealie";
         StandardOutput="journal";
-      };
+      }
+        # If a custom data directory has been set, then allow the user mealie is
+        # running as to write to it. This is only necessary when systemd has
+        # dynamically generated a user to run mealie as. Otherwise, it is a no-op.
+        #
+        # Also, unset the state directory, as mealie won't be writing to it when
+        # a custom data directory is in use.
+        // lib.mkIf (environment.DATA_DIR != "/var/lib/mealie") {
+          ReadWritePaths = [ environment.DATA_DIR ];
+          StateDirectory = null;
+        };
     };
   };
 }
