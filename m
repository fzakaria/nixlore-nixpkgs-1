From: "nanoyaki" <hanakretzer@nanoyaki.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/suwayomi-server: fix dataDir on 26.05 and higher, harden systemd
Date: Sun, 04 May 2025 19:03:10 +0000
Message-ID: <404187.patch.67b58e3a5873@nixpkgs.nixlore.dev>
In-Reply-To: <404187@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187/commits/67b58e3a5873891cf4c4fccbebc4272e6a9c665b
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: snylonue <snylonue@gmail.com>
---
 doc/release-notes/rl-2605.section.md          |   4 +
 nixos/doc/manual/redirects.json               |   3 +
 .../services/web-apps/suwayomi-server.md      |  22 +-
 .../services/web-apps/suwayomi-server.nix     | 320 +++++++++++-------
 nixos/tests/suwayomi-server.nix               |  57 ++--
 5 files changed, 259 insertions(+), 147 deletions(-)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index a585781131d8..2767310c487a 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -316,6 +316,10 @@
 
 - `incus-lts` has been updated from v6 to v7
 
+- `services.suwayomi-server.dataDir` has changed to store data at the specified path rather than `${dataDir}/.local/share/Tachidesk`, as of 26.05.
+  To migrate to the 26.05 and above behaviour, see the [Migrating the data directory](https://nixos.org/manual/nixos/unstable#module-services-suwayomi-migrating-data-directory)
+  section of the NixOS manual.
+
 - The `libcxxhardeningextensive` hardening flag has been **disabled** by default. Enabling it by default in 25.11 was unintentional and may have had a negative effect on performance in some cases. `libcxxhardeningfast` remains enabled by default.
 
 - The packages `ibtool`, `actool` and `re-plistbuddy` have been added, providing reimplementations of the corresponding proprietary Apple tools. They are more compatible with the originals than the previously existing `xcbuild` package, and should enable more darwin software to be built from source.
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 88cb8f37f146..5d138d661ce6 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -835,6 +835,9 @@
   "module-services-suwayomi-server-extra-config": [
     "index.html#module-services-suwayomi-server-extra-config"
   ],
+  "module-services-suwayomi-migrating-data-directory": [
+    "index.html#module-services-suwayomi-migrating-data-directory"
+  ],
   "module-services-paisa": [
     "index.html#module-services-paisa"
   ],
diff --git a/nixos/modules/services/web-apps/suwayomi-server.md b/nixos/modules/services/web-apps/suwayomi-server.md
index 2185556a8721..4b58d1b2ae32 100644
--- a/nixos/modules/services/web-apps/suwayomi-server.md
+++ b/nixos/modules/services/web-apps/suwayomi-server.md
@@ -4,7 +4,7 @@ A free and open source manga reader server that runs extensions built for Tachiy
 
 ## Basic usage {#module-services-suwayomi-server-basic-usage}
 
-By default, the module will execute Suwayomi-Server backend and web UI:
+By default, the module will execute Suwayomi-Server backend and serve the web UI:
 
 ```nix
 { ... }:
@@ -72,11 +72,12 @@ You can configure a basic authentication to the web interface with:
     settings = {
       server.port = 4567;
       server = {
-        basicAuthEnabled = true;
-        basicAuthUsername = "username";
+        authMode = "basic_auth";
+        authUsername = "username";
 
-        # NOTE: this is not a real upstream option
-        basicAuthPasswordFile = ./path/to/the/password/file;
+        # NOTE: this option is a NixOS option only
+        # and doesn't exist in the upstream configuration
+        authPasswordFile = "/run/secrets/your-secret-password-file";
       };
     };
   };
@@ -109,3 +110,14 @@ Not all the configuration options are available directly in this module, but you
   };
 }
 ```
+
+## Migrating the data directory {#module-services-suwayomi-migrating-data-directory}
+
+The app's data directory has changed to reflect `services.suwayomi-server.dataDir` accurately.
+Previously, Suwayomi-Server would store it's files under `${dataDir}/.local/share/Tachidesk`.
+
+Migrating the data is done in two simple steps:
+- Move the contents of `${dataDir}/.local/share/Tachidesk` into `${dataDir}`.
+- Set `systemd.services.suwayomi-server.environment.JAVA_TOOL_OPTIONS` to
+  `"-Dsuwayomi.tachidesk.config.server.rootDir=${config.services.suwayomi-server.dataDir}"`
+  in your NixOS configuration.
diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
index 0041ee9f7860..fbecc6158d09 100644
--- a/nixos/modules/services/web-apps/suwayomi-server.nix
+++ b/nixos/modules/services/web-apps/suwayomi-server.nix
@@ -15,8 +15,48 @@ let
     ;
 
   format = pkgs.formats.hocon { };
+
+  configFile = format.generate "server.conf" (
+    lib.filterAttrsRecursive (_: x: x != null) (
+      cfg.settings
+      // {
+        server = removeAttrs cfg.settings.server [
+          "authPasswordFile"
+          "basicAuthEnabled"
+          "basicAuthPasswordFile"
+          "basicAuthUsername"
+        ];
+      }
+    )
+  );
+  isAtLeast2605 = lib.versionAtLeast config.system.stateVersion "26.05";
+  serverConf =
+    if isAtLeast2605 then
+      "${cfg.dataDir}/server.conf"
+    else
+      "${cfg.dataDir}/.local/share/Tachidesk/server.conf";
 in
 {
+  imports = [
+    (lib.mkChangedOptionModule
+      [ "services" "suwayomi-server" "settings" "server" "basicAuthEnabled" ]
+      [ "services" "suwayomi-server" "settings" "server" "authMode" ]
+      (
+        config:
+        let
+          isEnabled = lib.getAttrFromPath [
+            "services"
+            "suwayomi-server"
+            "settings"
+            "server"
+            "basicAuthEnabled"
+          ] config;
+        in
+        if isEnabled then "basic_auth" else "none"
+      )
+    )
+  ];
+
   options = {
     services.suwayomi-server = {
       enable = mkEnableOption "Suwayomi, a free and open source manga reader server that runs extensions built for Tachiyomi";
@@ -60,86 +100,99 @@ in
 
       settings = mkOption {
         type = types.submodule {
+          imports = [
+            (lib.mkRenamedOptionModule [ "server" "basicAuthUsername" ] [ "server" "authUsername" ])
+            (lib.mkRenamedOptionModule [ "server" "basicAuthPasswordFile" ] [ "server" "authPasswordFile" ])
+          ];
+
           freeformType = format.type;
-          options = {
-            server = {
-              ip = mkOption {
-                type = types.str;
-                default = "0.0.0.0";
-                example = "127.0.0.1";
-                description = ''
-                  The ip that Suwayomi will bind to.
-                '';
-              };
-
-              port = mkOption {
-                type = types.port;
-                default = 8080;
-                example = 4567;
-                description = ''
-                  The port that Suwayomi will listen to.
-                '';
-              };
-
-              basicAuthEnabled = mkEnableOption ''
-                basic access authentication for Suwayomi-Server.
-                Enabling this option is useful when hosting on a public network/the Internet
+          options.server = {
+            ip = mkOption {
+              type = types.str;
+              default = "0.0.0.0";
+              example = "127.0.0.1";
+              description = ''
+                The ip that Suwayomi will bind to.
+              '';
+            };
+
+            port = mkOption {
+              type = types.port;
+              default = 8080;
+              example = 4567;
+              description = ''
+                The port that Suwayomi will listen to.
+              '';
+            };
+
+            authMode = mkOption {
+              type = types.enum [
+                "none"
+                "basic_auth"
+                "simple_login"
+                "ui_auth"
+              ];
+              default = "none";
+              description = ''
+                The auth mode to use when authenticating with the server.
+                See <https://github.com/Suwayomi/Suwayomi-Server/blob/v2.2.2100/docs/Configuring-Suwayomi%E2%80%90Server.md#authentication>
+                for more information.
               '';
+            };
+
+            authUsername = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              description = ''
+                The username value that you have to provide when authenticating.
+              '';
+            };
+
+            # NOTE: this is not a real upstream option
+            authPasswordFile = mkOption {
+              type = types.nullOr types.externalPath;
+              default = null;
+              example = "/var/secrets/suwayomi-server-password";
+              description = ''
+                The password file containing the value that you have to provide when authenticating.
+              '';
+            };
 
-              basicAuthUsername = mkOption {
-                type = types.nullOr types.str;
-                default = null;
-                description = ''
-                  The username value that you have to provide when authenticating.
-                '';
-              };
-
-              # NOTE: this is not a real upstream option
-              basicAuthPasswordFile = mkOption {
-                type = types.nullOr types.path;
-                default = null;
-                example = "/var/secrets/suwayomi-server-password";
-                description = ''
-                  The password file containing the value that you have to provide when authenticating.
-                '';
-              };
-
-              downloadAsCbz = mkOption {
-                type = types.bool;
-                default = false;
-                description = ''
-                  Download chapters as `.cbz` files.
-                '';
-              };
-
-              extensionRepos = mkOption {
-                type = types.listOf types.str;
-                default = [ ];
-                example = [
-                  "https://raw.githubusercontent.com/MY_ACCOUNT/MY_REPO/repo/index.min.json"
-                ];
-                description = ''
-                  URL of repositories from which the extensions can be installed.
-                '';
-              };
-
-              localSourcePath = mkOption {
-                type = types.path;
-                default = cfg.dataDir;
-                defaultText = lib.literalExpression "suwayomi-server.dataDir";
-                example = "/var/data/local_mangas";
-                description = ''
-                  Path to the local source folder.
-                '';
-              };
-
-              systemTrayEnabled = mkOption {
-                type = types.bool;
-                default = false;
-                description = ''
-                  Whether to enable a system tray icon, if possible.
-                '';
-              };
+            downloadAsCbz = mkOption {
+              type = types.bool;
+              default = false;
+              description = ''
+                Download chapters as `.cbz` files.
+              '';
+            };
+
+            extensionRepos = mkOption {
+              type = types.listOf types.str;
+              default = [ ];
+              example = [
+                "https://raw.githubusercontent.com/MY_ACCOUNT/MY_REPO/repo/index.min.json"
+              ];
+              description = ''
+                URL of repositories from which the extensions can be installed.
+              '';
+            };
+
+            localSourcePath = mkOption {
+              type = types.path;
+              default = cfg.dataDir;
+              defaultText = lib.literalExpression "suwayomi-server.dataDir";
+              example = "/var/data/local_mangas";
+              description = ''
+                Path to the local source folder.
+              '';
+            };
+
+            systemTrayEnabled = mkOption {
+              type = types.bool;
+              default = false;
+              description = ''
+                Whether to enable a system tray icon, if possible.
+              '';
             };
           };
         };
@@ -158,12 +211,12 @@ in
   };
 
   config = mkIf cfg.enable {
-
     assertions = [
       {
         assertion =
           with cfg.settings.server;
-          basicAuthEnabled -> (basicAuthUsername != null && basicAuthPasswordFile != null);
+          authMode != "none"
+          -> (authUsername != null && authPasswordFile != null && !(cfg.settings.server ? authPassword));
         message = ''
           [suwayomi-server]: the username and the password file cannot be null when the basic auth is enabled
         '';
@@ -179,65 +232,94 @@ in
     users.users = mkIf (cfg.user == "suwayomi") {
       suwayomi = {
         group = cfg.group;
-        # Need to set the user home because the package writes to ~/.local/Tachidesk
         home = cfg.dataDir;
         description = "Suwayomi Daemon user";
         isSystemUser = true;
       };
     };
 
-    systemd.tmpfiles.settings."10-suwayomi-server" = {
-      "${cfg.dataDir}/.local/share/Tachidesk".d = {
+    systemd.tmpfiles.settings = mkIf (!isAtLeast2605) {
+      "10-suwayomi-server"."${cfg.dataDir}/.local/share/Tachidesk".d = {
         mode = "0700";
         inherit (cfg) user group;
       };
     };
 
-    systemd.services.suwayomi-server =
-      let
-        configFile = format.generate "server.conf" (
-          lib.pipe cfg.settings [
-            (
-              settings:
-              lib.recursiveUpdate settings {
-                server.basicAuthPasswordFile = null;
-                server.basicAuthPassword =
-                  if settings.server.basicAuthEnabled then "$TACHIDESK_SERVER_BASIC_AUTH_PASSWORD" else null;
-              }
-            )
-            (lib.filterAttrsRecursive (_: x: x != null))
-          ]
-        );
-      in
-      {
-        description = "A free and open source manga reader server that runs extensions built for Tachiyomi.";
-
-        wantedBy = [ "multi-user.target" ];
-        wants = [ "network-online.target" ];
-        after = [ "network-online.target" ];
-
-        script = ''
-          ${lib.optionalString cfg.settings.server.basicAuthEnabled ''
-            export TACHIDESK_SERVER_BASIC_AUTH_PASSWORD="$(<${cfg.settings.server.basicAuthPasswordFile})"
-          ''}
-          ${lib.getExe pkgs.envsubst} -i ${configFile} -o ${cfg.dataDir}/.local/share/Tachidesk/server.conf
-          ${lib.getExe cfg.package} -Dsuwayomi.tachidesk.config.server.rootDir=${cfg.dataDir}
+    systemd.services.suwayomi-server = {
+      description = "A free and open source manga reader server that runs extensions built for Tachiyomi.";
+
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+
+      environment = mkIf isAtLeast2605 {
+        JAVA_TOOL_OPTIONS = "-Dsuwayomi.tachidesk.config.server.rootDir=${cfg.dataDir}";
+      };
+
+      preStart = ''
+        [[ -f ${serverConf} ]] && rm ${serverConf}
+        ln -sf ${configFile} ${serverConf}
+      '';
+
+      script =
+        (lib.optionalString (cfg.settings.server.authMode != "none") ''
+          set -u
+          JAVA_TOOL_OPTIONS="''${JAVA_TOOL_OPTIONS:+$JAVA_TOOL_OPTIONS }-Dsuwayomi.tachidesk.config.server.authPassword=$(cat "$CREDENTIALS_DIRECTORY/TACHIDESK_SERVER_AUTH_PASSWORD")"
+        '')
+        + ''
+          ${lib.getExe cfg.package}
         '';
 
-        serviceConfig = {
-          User = cfg.user;
-          Group = cfg.group;
+      serviceConfig = {
+        Type = "simple";
+        Restart = "on-failure";
 
-          Type = "simple";
-          Restart = "on-failure";
+        StateDirectory = mkIf (cfg.dataDir == "/var/lib/suwayomi-server") "suwayomi-server";
+        LoadCredential = mkIf (cfg.settings.server.authMode != "none") [
+          "TACHIDESK_SERVER_AUTH_PASSWORD:${cfg.settings.server.authPasswordFile}"
+        ];
 
-          StateDirectory = mkIf (cfg.dataDir == "/var/lib/suwayomi-server") "suwayomi-server";
-        };
+        # Hardening
+        User = cfg.user;
+        Group = cfg.group;
+        CapabilityBoundingSet = "";
+        SystemCallFilter = [ "@system-service" ];
+
+        ReadOnlyPaths = [ configFile ];
+        ReadWritePaths = [ cfg.dataDir ];
+        NoNewPrivileges = true;
+        ProtectClock = true;
+        RestrictNamespaces = true;
+        RestrictSUIDSGID = true;
+        LockPersonality = true;
+        RestrictRealtime = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        # Java limitations don't allow the
+        # following hardening option
+        # MemoryDenyWriteExecute = true;
+        ProtectHostname = true;
+
+        ProtectSystem = "strict";
+        PrivateTmp = true;
+        ProtectHome = true;
+        PrivateDevices = true;
+        ProtectControlGroups = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectProc = "invisible";
       };
+    };
   };
 
   meta = {
-    maintainers = with lib.maintainers; [ ratcornu ];
+    maintainers = with lib.maintainers; [
+      ratcornu
+      nanoyaki
+    ];
     doc = ./suwayomi-server.md;
   };
 }
diff --git a/nixos/tests/suwayomi-server.nix b/nixos/tests/suwayomi-server.nix
index 4be4cf273c38..5595e68f1735 100644
--- a/nixos/tests/suwayomi-server.nix
+++ b/nixos/tests/suwayomi-server.nix
@@ -4,15 +4,15 @@ let
   inherit (lib) recursiveUpdate;
 
   baseTestConfig = {
-    meta.maintainers = with lib.maintainers; [ ratcornu ];
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        services.suwayomi-server = {
-          enable = true;
-          settings.server.port = 1234;
-        };
-      };
+    meta.maintainers = with lib.maintainers; [
+      ratcornu
+      nanoyaki
+    ];
+
+    nodes.machine.services.suwayomi-server = {
+      enable = true;
+      settings.server.port = 1234;
+    };
   };
 in
 
@@ -24,7 +24,13 @@ in
       testScript = ''
         machine.wait_for_unit("suwayomi-server.service")
         machine.wait_for_open_port(1234)
-        machine.succeed("curl --fail http://localhost:1234/")
+        # We have to wait since suwayomi-webui tries
+        # to download it's webui even if it's bundled.
+        # That process runs parallel to the actual
+        # startup and therefore the bundled webui
+        # won't get extracted and served until it
+        # failed to download 3 times.
+        machine.wait_until_succeeds("curl --fail http://127.0.0.1:1234/", 15)
       '';
     }
   );
@@ -33,25 +39,30 @@ in
     recursiveUpdate baseTestConfig {
       name = "suwayomi-server-with-auth";
 
-      nodes.machine =
-        { pkgs, ... }:
-        {
-          services.suwayomi-server = {
-            enable = true;
-
-            settings.server = {
-              port = 1234;
-              basicAuthEnabled = true;
-              basicAuthUsername = "alice";
-              basicAuthPasswordFile = pkgs.writeText "snakeoil-pass.txt" "pass";
-            };
+      nodes.machine = {
+        systemd.tmpfiles.settings.test-password."/etc/snakeoil".f = {
+          mode = "400";
+          user = "suwayomi";
+          group = "suwayomi";
+          argument = "pass";
+        };
+
+        services.suwayomi-server = {
+          enable = true;
+
+          settings.server = {
+            authMode = "basic_auth";
+            authUsername = "alice";
+            authPasswordFile = "/etc/snakeoil";
           };
         };
+      };
 
       testScript = ''
         machine.wait_for_unit("suwayomi-server.service")
         machine.wait_for_open_port(1234)
-        machine.succeed("curl --fail -u alice:pass http://localhost:1234/")
+        # See the comment above
+        machine.wait_until_succeeds("curl --fail -u alice:pass http://127.0.0.1:1234/", 15)
       '';
     }
   );
