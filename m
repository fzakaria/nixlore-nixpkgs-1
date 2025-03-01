From: "bas" <bas@noemail.invalid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Sat, 01 Mar 2025 18:50:16 +0000
Message-ID: <386167.patch.e63f075ad8e7@nixpkgs.nixlore.dev>
In-Reply-To: <386167@nixpkgs.nixlore.dev>
References: <386167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386167/commits/e63f075ad8e7901bc584705135e117c9787c02c4
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/misc/tandoor-recipes.nix | 45 ++++++++--
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/tandoor-recipes-media.nix         | 85 +++++++++++++++++++
 .../misc/tandoor-recipes/default.nix          |  2 +-
 4 files changed, 126 insertions(+), 7 deletions(-)
 create mode 100644 nixos/tests/tandoor-recipes-media.nix

diff --git a/nixos/modules/services/misc/tandoor-recipes.nix b/nixos/modules/services/misc/tandoor-recipes.nix
index 8f1cb4cbadde..b005af53a3b4 100644
--- a/nixos/modules/services/misc/tandoor-recipes.nix
+++ b/nixos/modules/services/misc/tandoor-recipes.nix
@@ -7,6 +7,18 @@
 let
   cfg = config.services.tandoor-recipes;
   pkg = cfg.package;
+  stateDir = "/var/lib/tandoor-recipes";
+  mediaRoot =
+    if lib.versionAtLeast config.system.stateVersion "25.05" then
+      "${stateDir}/media"
+    else if cfg.extraConfig ? MEDIA_ROOT then
+      cfg.extraConfig.MEDIA_ROOT
+    else
+      lib.warn ''
+        Starting at NixOS 25.05 the default MEDIA_ROOT will be set to
+        /var/lib/tandoor-recipes/media instead of /var/lib/tandoor-recipes. For
+        more info see https://github.com/NixOS/nixpkgs/pull/386167.
+      '' stateDir;
 
   # SECRET_KEY through an env file
   env =
@@ -14,7 +26,7 @@ let
       GUNICORN_CMD_ARGS = "--bind=${cfg.address}:${toString cfg.port}";
       DEBUG = "0";
       DEBUG_TOOLBAR = "0";
-      MEDIA_ROOT = "/var/lib/tandoor-recipes";
+      MEDIA_ROOT = mediaRoot;
     }
     // lib.optionalAttrs (config.time.timeZone != null) {
       TZ = config.time.timeZone;
@@ -26,7 +38,7 @@ let
     ${lib.toShellVars env}
     eval "$(${config.systemd.package}/bin/systemctl show -pUID,GID,MainPID tandoor-recipes.service)"
     exec ${pkgs.util-linux}/bin/nsenter \
-      -t $MainPID -m -S $UID -G $GID --wdns=${env.MEDIA_ROOT} \
+      -t $MainPID -m -S $UID -G $GID --wdns=${stateDir} \
       ${pkg}/bin/tandoor-recipes "$@"
   '';
 in
@@ -67,8 +79,27 @@ in
       description = ''
         Extra tandoor recipes config options.
 
-        See [the example dot-env file](https://raw.githubusercontent.com/vabene1111/recipes/master/.env.template)
-        for available options.
+        See [the tandoor documentation](https://docs.tandoor.dev/system/configuration)
+        for all available options. And the [environment template](https://raw.githubusercontent.com/vabene1111/recipes/master/.env.template)
+        for a commonly used subset.
+
+        By default the following environment will be used:
+
+        ```nix
+        {
+          GUNICORN_CMD_ARGS = "--bind=''${cfg.address}:''${toString cfg.port}";
+          DEBUG = "0";
+          DEBUG_TOOLBAR = "0";
+          MEDIA_ROOT = /var/lib/tandoor-recipes/media;
+        }
+        // lib.optionalAttrs (config.time.timeZone != null) {
+          TZ = config.time.timeZone;
+        }
+        ```
+
+        Any environment variables set through this option are combined with the
+        default environment. If the variable is already part of the default
+        environment it will override the default.
       '';
       example = {
         ENABLE_SIGNUP = "1";
@@ -113,8 +144,10 @@ in
 
         User = cfg.user;
         Group = cfg.group;
-        StateDirectory = "tandoor-recipes";
-        WorkingDirectory = env.MEDIA_ROOT;
+        StateDirectory = [
+          "tandoor-recipes"
+        ] ++ lib.optional (env.MEDIA_ROOT == "/var/lib/tandoor-recipes/media") "tandoor-recipes/media";
+        WorkingDirectory = stateDir;
         RuntimeDirectory = "tandoor-recipes";
 
         BindReadOnlyPaths = [
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1eda3377c0ae..4ba40d9a1b5c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1191,6 +1191,7 @@ in {
   startx = import ./startx.nix { inherit pkgs runTest; };
   taler = handleTest ./taler {};
   tandoor-recipes = handleTest ./tandoor-recipes.nix {};
+  tandoor-recipes-media = handleTest ./tandoor-recipes-media.nix {};
   tandoor-recipes-script-name = handleTest ./tandoor-recipes-script-name.nix {};
   tang = handleTest ./tang.nix {};
   taskserver = handleTest ./taskserver.nix {};
diff --git a/nixos/tests/tandoor-recipes-media.nix b/nixos/tests/tandoor-recipes-media.nix
new file mode 100644
index 000000000000..99a8e9c0a8cb
--- /dev/null
+++ b/nixos/tests/tandoor-recipes-media.nix
@@ -0,0 +1,85 @@
+import ./make-test-python.nix (
+  { ... }:
+  {
+    name = "tandoor-recipes";
+
+    nodes.machine = {
+      services.tandoor-recipes = {
+        enable = true;
+        # This setting is not recommended, but it's an easy way serve the media
+        # folder in this test.
+        extraConfig = {
+          GUNICORN_MEDIA = true;
+        };
+      };
+
+      specialisation.oldVersion.configuration = {
+        system.stateVersion = "24.11";
+      };
+
+      specialisation.oldVersionOverrideMedia.configuration = {
+        system.stateVersion = "24.11";
+        services.tandoor-recipes = {
+          enable = true;
+          extraConfig = {
+            GUNICORN_MEDIA = true;
+            MEDIA_ROOT = /var/lib/tandoor-recipes/media;
+          };
+        };
+      };
+    };
+
+    testScript =
+      { nodes, ... }:
+      let
+        specBase = "${nodes.machine.system.build.toplevel}/specialisation";
+        oldVersion = "${specBase}/oldVersion";
+        oldVersionOverrideMedia = "${specBase}/oldVersionOverrideMedia";
+      in
+      # python
+      ''
+        def wait_for_tandoor():
+          machine.wait_for_unit("tandoor-recipes.service")
+          machine.wait_for_open_port(8080)
+
+
+        def stop_and_rm():
+          machine.systemctl("stop tandoor-recipes")
+          machine.succeed("rm -r /var/lib/tandoor-recipes")
+
+
+        db_path = "http://localhost:8080/media/db.sqlite3"
+
+
+        # The media folder shouldn't contain the database. Subsequently it
+        # should **not** get served, resulting in a 404. Previously the
+        # database was located in the media folder. Therefore serving the media
+        # folder would expose the database. See #338339.
+        wait_for_tandoor()
+        machine.succeed(f"curl --head {db_path} | grep \"HTTP/1.1 404 Not Found\"")
+
+
+        # Switch to NixOS 24.11 to check if the setup still functions the same
+        # as before.
+        stop_and_rm()
+        machine.succeed("${oldVersion}/bin/switch-to-configuration test")
+
+        # With the old setup the media folder should contain the database.
+        # Subsequently it should get served, resulting in a 200.
+        wait_for_tandoor()
+        machine.succeed(f"curl --head {db_path} | grep \"HTTP/1.1 200 OK\"")
+
+
+        # Switch to NixOS 24.11 with the MEDIA_ROOT already set to
+        # /var/lib/tandoor-recipes/media.
+        stop_and_rm()
+        machine.succeed("${oldVersionOverrideMedia}/bin/switch-to-configuration test")
+
+        # With MEDIA_ROOT being set to /var/lib/tandoor-recipes/media the media
+        # folder shouldn't contain the database. Subsequently it should **not**
+        # get served, resulting in a 404.
+        wait_for_tandoor()
+        machine.succeed(f"curl --head {db_path} | grep \"HTTP/1.1 404 Not Found\"")
+      '';
+  }
+)
diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
index be9e72dd8a57..9b4910c7b8dc 100644
--- a/pkgs/applications/misc/tandoor-recipes/default.nix
+++ b/pkgs/applications/misc/tandoor-recipes/default.nix
@@ -143,7 +143,7 @@ python.pkgs.pythonPackages.buildPythonPackage {
     updateScript = ./update.sh;
 
     tests = {
-      inherit (nixosTests) tandoor-recipes tandoor-recipes-script-name;
+      inherit (nixosTests) tandoor-recipes tandoor-recipes-script-name tandoor-recipes-media;
     };
   };
 
