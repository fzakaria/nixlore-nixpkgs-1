From: "RatCornu" <balthazar.patiachvili@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/suwayomi-server: fix dataDir on 27.05 and higher, harden systemd
Date: Sun, 06 Sep 2026 02:46:06 +0000
Message-ID: <560397.patch.649b7f1b814e@nixpkgs.nixlore.dev>
In-Reply-To: <560397@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397/commits/649b7f1b814e177d178449540e604fe749db5201
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |   3 +
 .../manual/release-notes/rl-2611.section.md   |   2 -
 .../manual/release-notes/rl-2705.section.md   |   2 +
 .../services/web-apps/suwayomi-server.md      |  17 +-
 .../services/web-apps/suwayomi-server.nix     | 252 ++++++++++++++----
 nixos/tests/suwayomi-server.nix               | 132 +++++----
 pkgs/by-name/su/suwayomi-server/package.nix   |   1 +
 7 files changed, 296 insertions(+), 113 deletions(-)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index de92e9508fc2..6524a336e59e 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1016,6 +1016,9 @@
   "module-services-suwayomi-server-extra-config": [
     "index.html#module-services-suwayomi-server-extra-config"
   ],
+  "module-services-suwayomi-migrating-data-directory": [
+    "index.html#module-services-suwayomi-migrating-data-directory"
+  ],
   "module-services-paisa": [
     "index.html#module-services-paisa"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d85eb4a4746a..911b76c68663 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -738,8 +738,6 @@ The above example can be migrated via the following structured code block:
 
 - `darwin.linux-builder-vz` has been added: a variant of `darwin.linux-builder` that runs the builder guest on Apple's Virtualization.framework via the new `vzvm` package, translating `x86_64-linux` builds with Rosetta instead of emulating them. Apple silicon hosts only. The guest boots on demand and powers off after 10 idle minutes, see `virtualisation.vz.idleTimeout`. As part of this, the `nixos/modules/profiles/nix-builder-vm.nix` profile has been split into the backend-neutral `nixos/modules/profiles/nix-builder.nix` and a QEMU-specific part. Existing imports of `nix-builder-vm.nix` keep working unchanged.
 
-- `darwin.linux-builder` and `darwin.linux-builder-vz` now configure the guest Nix daemon to support NixOS tests using `systemd-nspawn` containers, including tests that share a network with QEMU VMs. The builders enable automatic UID allocation, the `auto-allocate-uids` and `cgroups` experimental features, and sandbox access to `/dev/net`. nix-darwin users must also add `"uid-range"` and `"devnet"` to `nix.linux-builder.supportedFeatures` so the host can schedule these tests on the builder.
-
 - [services.netbox](#opt-services.netbox.enable) has received a number of updates:
   - Default settings can now be introspected at [](#opt-services.netbox.settings).
   - Environment files can now be passed at [](#opt-services.netbox.environmentFiles).
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 7165d778fb33..b6e2c560751c 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -26,6 +26,8 @@
 
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
+- `services.suwayomi-server.dataDir` has changed to store data at the specified path rather than `${dataDir}/.local/share/Tachidesk` for system with a [stateVersion](options.html#opt-system.stateVersion) higher than or equal to `27.05`.
+
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
   Newly created MUC rooms will no longer be publicly listed by default unless explicitly configured.
   Set `roomDefaultPublic = true;` on your MUC component(s) to restore the previous behavior.
diff --git a/nixos/modules/services/web-apps/suwayomi-server.md b/nixos/modules/services/web-apps/suwayomi-server.md
index 2185556a8721..18cdb0360f55 100644
--- a/nixos/modules/services/web-apps/suwayomi-server.md
+++ b/nixos/modules/services/web-apps/suwayomi-server.md
@@ -4,7 +4,7 @@ A free and open source manga reader server that runs extensions built for Tachiy
 
 ## Basic usage {#module-services-suwayomi-server-basic-usage}
 
-By default, the module will execute Suwayomi-Server backend and web UI:
+By default, the module will execute Suwayomi-Server backend and serve the web UI:
 
 ```nix
 { ... }:
@@ -72,11 +72,11 @@ You can configure a basic authentication to the web interface with:
     settings = {
       server.port = 4567;
       server = {
-        basicAuthEnabled = true;
-        basicAuthUsername = "username";
+        authMode = "basic_auth";
+        authUsername = "username";
 
         # NOTE: this is not a real upstream option
-        basicAuthPasswordFile = ./path/to/the/password/file;
+        authPasswordFile = ./path/to/the/password/file;
       };
     };
   };
@@ -101,11 +101,16 @@ Not all the configuration options are available directly in this module, but you
         port = 4567;
         autoDownloadNewChapters = false;
         maxSourcesInParallel = 6;
-        extensionRepos = [
-          "https://raw.githubusercontent.com/MY_ACCOUNT/MY_REPO/repo/index.min.json"
+        extensionStores = [
+          "https://github.com/MY_ACCOUNT/MY_REPO/raw/repo/index.pb"
         ];
       };
     };
   };
 }
 ```
+
+## Migrating the data directory {#module-services-suwayomi-migrating-data-directory}
+
+The app's data directory has changed to reflect `services.suwayomi-server.dataDir` accurately.
+Before 27.05 release, Suwayomi-Server would store it's files under `${dataDir}/.local/share/Tachidesk`.
diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
index 0041ee9f7860..08e0378d6084 100644
--- a/nixos/modules/services/web-apps/suwayomi-server.nix
+++ b/nixos/modules/services/web-apps/suwayomi-server.nix
@@ -11,17 +11,65 @@ let
     mkOption
     mkEnableOption
     mkIf
+    mkPackageOption
     types
     ;
 
   format = pkgs.formats.hocon { };
+  configFile = format.generate "server.conf" (
+    lib.pipe cfg.settings [
+      (
+        settings:
+        lib.recursiveUpdate settings {
+          server.basicAuthEnabled = null;
+          server.basicAuthUsername = null;
+          server.basicAuthPasswordFile = null;
+          server.authPasswordFile = null;
+          server.authPassword =
+            if (settings.server.authMode == "basic_auth" || settings.server.authMode == "simple_login") then
+              "$TACHIDESK_SERVER_AUTH_PASSWORD"
+            else
+              null;
+        }
+      )
+      (lib.filterAttrsRecursive (_: x: x != null))
+    ]
+  );
+  isAtLeast2705 = lib.versionAtLeast config.system.stateVersion "27.05";
+
+  serverDir = if isAtLeast2705 then cfg.dataDir else "${cfg.dataDir}/.local/share/Tachidesk";
+  serverConf =
+    if isAtLeast2705 then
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
 
-      package = lib.mkPackageOption pkgs "suwayomi-server" { };
+      package = mkPackageOption pkgs "suwayomi-server" { };
 
       dataDir = mkOption {
         type = types.path;
@@ -60,6 +108,10 @@ in
 
       settings = mkOption {
         type = types.submodule {
+          imports = [
+            (lib.mkRenamedOptionModule [ "server" "basicAuthUsername" ] [ "server" "authUsername" ])
+            (lib.mkRenamedOptionModule [ "server" "basicAuthPasswordFile" ] [ "server" "authPasswordFile" ])
+          ];
           freeformType = format.type;
           options = {
             server = {
@@ -81,12 +133,53 @@ in
                 '';
               };
 
-              basicAuthEnabled = mkEnableOption ''
-                basic access authentication for Suwayomi-Server.
-                Enabling this option is useful when hosting on a public network/the Internet
-              '';
+              webUIEnabled = mkOption {
+                type = types.bool;
+                default = true;
+                example = false;
+                description = ''
+                  Whether suwayomi-server should serve a the webui package.
+                '';
+              };
+
+              webUIFlavor = mkOption {
+                type = types.enum [
+                  "Custom"
+                  "WebUI"
+                ];
+                default = "Custom";
+                example = "WebUI";
+                description = ''
+                  Choose "Custom" to use the nix package of suwayomi-webui, and
+                  "WebUI" to let suwayomi-server to download the WebUI.
+                '';
+              };
+
+              kcefEnabled = mkOption {
+                type = types.bool;
+                default = true;
+                example = false;
+                description = ''
+                  Whether to enable KCEF WebView provider.
+                '';
+              };
+
+              authMode = mkOption {
+                type = types.enum [
+                  "none"
+                  "basic_auth"
+                  "simple_login"
+                  "ui_login"
+                ];
+                default = "none";
+                description = ''
+                  The auth mode to use when authenticating with the server.
+                  See <https://github.com/Suwayomi/Suwayomi-Server/blob/master/docs/Configuring-Suwayomi%E2%80%90Server.md#authentication>
+                  for more information.
+                '';
+              };
 
-              basicAuthUsername = mkOption {
+              authUsername = mkOption {
                 type = types.nullOr types.str;
                 default = null;
                 description = ''
@@ -95,7 +188,7 @@ in
               };
 
               # NOTE: this is not a real upstream option
-              basicAuthPasswordFile = mkOption {
+              authPasswordFile = mkOption {
                 type = types.nullOr types.path;
                 default = null;
                 example = "/var/secrets/suwayomi-server-password";
@@ -112,14 +205,15 @@ in
                 '';
               };
 
-              extensionRepos = mkOption {
+              extensionStores = mkOption {
                 type = types.listOf types.str;
                 default = [ ];
                 example = [
-                  "https://raw.githubusercontent.com/MY_ACCOUNT/MY_REPO/repo/index.min.json"
+                  "https://github.com/MY_ACCOUNT/MY_REPO/raw/repo/index.pb"
                 ];
                 description = ''
-                  URL of repositories from which the extensions can be installed.
+                  URLs of the extension store indexes from which extensions can be
+                  installed.
                 '';
               };
 
@@ -163,9 +257,9 @@ in
       {
         assertion =
           with cfg.settings.server;
-          basicAuthEnabled -> (basicAuthUsername != null && basicAuthPasswordFile != null);
+          (authMode != "none") -> (authUsername != null && authPasswordFile != null);
         message = ''
-          [suwayomi-server]: the username and the password file cannot be null when the basic auth is enabled
+          [suwayomi-server]: the username and the password file cannot be null when the auth is enabled
         '';
       }
     ];
@@ -179,65 +273,113 @@ in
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
-        mode = "0700";
-        inherit (cfg) user group;
+    systemd.tmpfiles.settings = mkIf (!isAtLeast2705) {
+      "10-suwayomi-server" = {
+        "${serverDir}".d = {
+          mode = "0700";
+          inherit (cfg) user group;
+        };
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
-        '';
+    systemd.services.suwayomi-server = {
+      description = "A free and open source manga reader server that runs extensions built for Tachiyomi.";
+
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
 
-        serviceConfig = {
-          User = cfg.user;
-          Group = cfg.group;
+      environment = mkIf isAtLeast2705 {
+        JAVA_TOOL_OPTIONS = "-Dsuwayomi.tachidesk.config.server.rootDir=${cfg.dataDir}";
+      };
 
-          Type = "simple";
-          Restart = "on-failure";
+      preStart = ''
+        # Patch Jetbrains JCEF
+        kcefDir=${serverDir}/bin/kcef
+        rm -rf $kcefDir
+        mkdir -p $kcefDir
+        ln -fs ${cfg.package.jetbrains.jdk-21}/lib/openjdk/lib/* $kcefDir
+        ln -fs ${cfg.package.jetbrains.jdk-21}/lib/openjdk/release $kcefDir/release
+      ''
+      + (lib.optionalString cfg.settings.server.webUIEnabled ''
+        rm -fr ${serverDir}/webUI
+        cp -a ${cfg.package.suwayomi-webui} ${serverDir}/webUI
+        chmod u+rwX -R ${serverDir}
+      '');
 
-          StateDirectory = mkIf (cfg.dataDir == "/var/lib/suwayomi-server") "suwayomi-server";
-        };
+      script = ''
+        [[ -f ${serverConf} ]] && rm ${serverConf}
+        ${lib.optionalString (cfg.settings.server.authMode != "none") ''
+          export TACHIDESK_SERVER_AUTH_PASSWORD="$(cat "$CREDENTIALS_DIRECTORY/TACHIDESK_SERVER_AUTH_PASSWORD")"
+        ''}
+        ${lib.getExe pkgs.envsubst} -i ${configFile} -o ${serverConf}
+
+        exec ${lib.getExe cfg.package}
+      '';
+
+      serviceConfig = {
+        Type = "simple";
+        Restart = "on-failure";
+
+        User = cfg.user;
+        Group = cfg.group;
+
+        StateDirectory = mkIf (cfg.dataDir == "/var/lib/suwayomi-server") "suwayomi-server";
+        LoadCredential =
+          mkIf
+            (cfg.settings.server.authMode == "basic_auth" || cfg.settings.server.authMode == "simple_login")
+            [
+              "TACHIDESK_SERVER_AUTH_PASSWORD:${cfg.settings.server.authPasswordFile}"
+            ];
+
+        CapabilityBoundingSet = "";
+        SystemCallFilter = [ "@system-service" ];
+
+        ReadOnlyPaths = [ configFile ];
+        ReadWritePaths = [
+          cfg.dataDir
+        ]
+        ++ lib.optionals (cfg.settings.server ? downloadsPath) [ cfg.settings.server.downloadsPath ]
+        ++ lib.optionals (cfg.settings.server ? backupPath) [ cfg.settings.server.backupPath ];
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
+      nanoyaki
+      ratcornu
+    ];
     doc = ./suwayomi-server.md;
   };
 }
diff --git a/nixos/tests/suwayomi-server.nix b/nixos/tests/suwayomi-server.nix
index 4be4cf273c38..fb33fae26cdc 100644
--- a/nixos/tests/suwayomi-server.nix
+++ b/nixos/tests/suwayomi-server.nix
@@ -1,58 +1,90 @@
 { lib, runTest }:
 
-let
-  inherit (lib) recursiveUpdate;
-
-  baseTestConfig = {
-    meta.maintainers = with lib.maintainers; [ ratcornu ];
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        services.suwayomi-server = {
-          enable = true;
-          settings.server.port = 1234;
-        };
+{
+  without-webui = runTest {
+    name = "suwayomi-server-without-webui";
+
+    nodes.machine.services.suwayomi-server = {
+      enable = true;
+      settings.server = {
+        debugLogsEnabled = true;
+        port = 1234;
+        webUIEnabled = false;
+        kcefEnabled = false;
       };
+    };
+
+    testScript = ''
+      machine.wait_for_unit("suwayomi-server.service")
+      machine.wait_for_open_port(1234)
+    '';
+
+    meta.maintainers = with lib.maintainers; [
+      nanoyaki
+      ratcornu
+    ];
   };
-in
 
-{
-  without-auth = runTest (
-    recursiveUpdate baseTestConfig {
-      name = "suwayomi-server-without-auth";
-
-      testScript = ''
-        machine.wait_for_unit("suwayomi-server.service")
-        machine.wait_for_open_port(1234)
-        machine.succeed("curl --fail http://localhost:1234/")
-      '';
-    }
-  );
-
-  with-auth = runTest (
-    recursiveUpdate baseTestConfig {
-      name = "suwayomi-server-with-auth";
-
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
-          };
+  without-auth = runTest {
+    name = "suwayomi-server-without-auth";
+
+    nodes.machine.services.suwayomi-server = {
+      enable = true;
+      settings.server = {
+        debugLogsEnabled = true;
+        port = 1234;
+        kcefEnabled = false;
+        webUIFlavor = "Custom";
+      };
+    };
+
+    testScript = ''
+      machine.wait_for_unit("suwayomi-server.service")
+      machine.wait_for_open_port(1234)
+      machine.succeed("curl --fail http://127.0.0.1:1234/")
+    '';
+
+    meta.maintainers = with lib.maintainers; [
+      nanoyaki
+      ratcornu
+    ];
+  };
+
+  with-auth = runTest {
+    name = "suwayomi-server-with-auth";
+
+    nodes.machine = {
+      systemd.tmpfiles.settings.test-password."/etc/snakeoil".f = {
+        mode = "400";
+        user = "suwayomi";
+        group = "suwayomi";
+        argument = "pass";
+      };
+
+      services.suwayomi-server = {
+        enable = true;
+
+        settings.server = {
+          debugLogsEnabled = true;
+          kcefEnabled = false;
+          port = 1234;
+          webUIFlavor = "Custom";
+          authMode = "basic_auth";
+          authUsername = "alice";
+          authPasswordFile = "/etc/snakeoil";
         };
+      };
+    };
 
-      testScript = ''
-        machine.wait_for_unit("suwayomi-server.service")
-        machine.wait_for_open_port(1234)
-        machine.succeed("curl --fail -u alice:pass http://localhost:1234/")
-      '';
-    }
-  );
+    testScript = ''
+      machine.wait_for_unit("suwayomi-server.service")
+      machine.wait_for_open_port(1234)
+      machine.succeed("curl --fail -u alice:pass http://127.0.0.1:1234/")
+    '';
+
+    meta.maintainers = with lib.maintainers; [
+      nanoyaki
+      ratcornu
+    ];
+  };
 }
diff --git a/pkgs/by-name/su/suwayomi-server/package.nix b/pkgs/by-name/su/suwayomi-server/package.nix
index b41b015ca2c7..cc06b5e1f63d 100644
--- a/pkgs/by-name/su/suwayomi-server/package.nix
+++ b/pkgs/by-name/su/suwayomi-server/package.nix
@@ -133,6 +133,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     tests = {
       suwayomi-server-with-auth = nixosTests.suwayomi-server.with-auth;
       suwayomi-server-without-auth = nixosTests.suwayomi-server.without-auth;
+      suwayomi-server-without-webui = nixosTests.suwayomi-server.without-webui;
     };
   };
 
