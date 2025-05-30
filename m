From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/karakeep: use freeformType for extraEnvironment, refactor
Date: Fri, 30 May 2025 16:50:30 +0000
Message-ID: <412414.patch.766e63f2fc73@nixpkgs.nixlore.dev>
In-Reply-To: <412414@nixpkgs.nixlore.dev>
References: <412414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412414/commits/766e63f2fc733d6178b2fef9c77826afe0d8beb6
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DATA_DIR is protected as it is set to read-only:

error: The option `nodes.karakeep_server.services.karakeep.extraEnvironment.DATA_DIR' is read-only, but it's set multiple times. Definition values:
- In `/nix/store/AAA-source/nixos/modules/services/web-apps/karakeep.nix': "/var/lib/karakeep"
- In `/nix/store/AAA-source/nixos/tests/web-apps/karakeep.nix': "/something/else"

environmentFile is now deprecated properly, it gives a warning but still works (by turning the value into a list and assigning to environmentFiles):

evaluation warning: The option `services.karakeep.environmentFile' defined in `/nix/store/AAA-source/nixos/tests/web-apps/karakeep.nix' has been changed to `services.karakeep.environmentFiles' that has a different type. Please read `services.karakeep.environmentFiles' documentation and update your configuration accordingly.
---
 nixos/modules/services/web-apps/karakeep.nix | 411 ++++++++++---------
 nixos/tests/web-apps/karakeep.nix            |   3 +-
 2 files changed, 227 insertions(+), 187 deletions(-)

diff --git a/nixos/modules/services/web-apps/karakeep.nix b/nixos/modules/services/web-apps/karakeep.nix
index 1b89d56803aa..a7da205d48cf 100644
--- a/nixos/modules/services/web-apps/karakeep.nix
+++ b/nixos/modules/services/web-apps/karakeep.nix
@@ -5,226 +5,265 @@
   ...
 }:
 {
-  options = {
-    services.karakeep = {
-      enable = lib.mkEnableOption "Enable the Karakeep service";
-      package = lib.mkPackageOption pkgs "karakeep" { };
+  imports = [
+    (lib.mkChangedOptionModule
+      [ "services" "karakeep" "environmentFile" ]
+      [ "services" "karakeep" "environmentFiles" ]
+      (
+        config:
+        let
+          environmentFile = lib.getAttrFromPath [ "services" "karakeep" "environmentFile" ] config;
+        in
+        [ environmentFile ]
+      )
+    )
+  ];
 
-      extraEnvironment = lib.mkOption {
-        description = ''
-          Environment variables to pass to KaraKeep. This is how most settings
-          can be configured. Changing DATA_DIR is not supported.
+  options.services.karakeep = {
+    enable = lib.mkEnableOption "Enable the Karakeep service";
+    package = lib.mkPackageOption pkgs "karakeep" { };
 
-          See https://docs.karakeep.app/configuration/
-        '';
-        type = lib.types.attrsOf lib.types.str;
-        default = { };
-        example = lib.literalExpression ''
-          {
-            HOST = "0.0.0.0";
-            PORT = "3333;
-            DISABLE_SIGNUPS = "true";
-          }
-        '';
-      };
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "karakeep";
+      description = "User to run karakeep-web and karakeep-workers.";
+    };
 
-      environmentFile = lib.mkOption {
-        type = with lib.types; nullOr path;
-        default = null;
-        visible = false;
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "karakeep";
+      description = "Group to run karakeep-web and karakeep-workers.";
+    };
+
+    extraEnvironment = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = with lib.types; attrsOf str;
+        options = {
+          PORT = lib.mkOption {
+            type = lib.types.port;
+            default = 3000;
+            description = "Port KaraKeep should use to listen for requests.";
+          };
+          DATA_DIR = lib.mkOption {
+            type = lib.types.path;
+            default = "/var/lib/karakeep";
+            readOnly = true;
+          };
+          DISABLE_SIGNUPS = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+          };
+          DISABLE_NEW_RELEASE_CHECK = lib.mkOption {
+            type = lib.types.bool;
+            default = true;
+          };
+        };
       };
+      description = ''
+        Environment variables to pass to KaraKeep. This is how most settings
+        can be configured.
+
+        See https://docs.karakeep.app/configuration/
+      '';
+      default = { };
+      example = lib.literalExpression ''
+        {
+          HOST = "0.0.0.0";
+          INFERENCE_LANG = "english";
+        }
+      '';
+    };
+
+    environmentFiles = lib.mkOption {
+      type = with lib.types; listOf path;
+      description = ''
+        An list of paths to environment files as defined in
+        {manpage}`systemd.exec(5)` that will be used in the web and workers
+        services. This is useful for loading private keys.
+      '';
+      example = [ "/var/lib/karakeep/secrets.env" ];
+    };
 
-      environmentFiles = lib.mkOption {
-        type = with lib.types; listOf path;
+    browser = {
+      enable = lib.mkOption {
         description = ''
-          An optional path to environment files that will be used in the web and workers
-          services. This is useful for loading private keys.
+          Enable the karakeep-browser service that runs a chromium instance in
+          the background with debugging ports exposed. This is necessary for
+          certain features like screenshots.
         '';
-        example = [ "/var/lib/karakeep/secrets.env" ];
+        type = lib.types.bool;
+        default = true;
       };
-
-      browser = {
-        enable = lib.mkOption {
-          description = ''
-            Enable the karakeep-browser service that runs a chromium instance in
-            the background with debugging ports exposed. This is necessary for
-            certain features like screenshots.
-          '';
-          type = lib.types.bool;
-          default = true;
-        };
-        port = lib.mkOption {
-          description = "The port the browser should run on.";
-          type = lib.types.port;
-          default = 9222;
-        };
-        exe = lib.mkOption {
-          description = "The browser executable (must be Chrome-like).";
-          type = lib.types.str;
-          default = "${pkgs.chromium}/bin/chromium";
-          defaultText = lib.literalExpression "\${pkgs.chromium}/bin/chromium";
-          example = lib.literalExpression "\${pkgs.google-chrome}/bin/google-chrome-stable";
-        };
+      port = lib.mkOption {
+        description = "The port the browser should run on.";
+        type = lib.types.port;
+        default = 9222;
       };
-
-      meilisearch = {
-        enable = lib.mkEnableOption ''
-          Enable Meilisearch and configure Karakeep to use it. Meilisearch is
-          required for text search.
-        '';
+      exe = lib.mkOption {
+        description = "The browser executable (must be Chrome-like).";
+        type = lib.types.str;
+        default = "${pkgs.chromium}/bin/chromium";
+        defaultText = lib.literalExpression "\${pkgs.chromium}/bin/chromium";
+        example = lib.literalExpression "\${pkgs.google-chrome}/bin/google-chrome-stable";
       };
     };
+
+    meilisearch.enable = lib.mkEnableOption ''
+      Enable Meilisearch and configure Karakeep to use it. Meilisearch is
+      required for text search.
+
+      See [](#module-services-meilisearch) in the NixOS manual.
+    '';
+
   };
 
   config =
     let
       cfg = config.services.karakeep;
+      dataDir = cfg.extraEnvironment.DATA_DIR;
     in
     lib.mkIf cfg.enable {
-      warnings = lib.mkIf (cfg.environmentFile != null) ''
-        "environmentFile is deprecated and will be removed. Please use environmentFiles instead.
-      '';
 
       environment.systemPackages = [ cfg.package ];
 
-      users.groups.karakeep = { };
-      users.users.karakeep = {
+      users.users.${cfg.user} = lib.mkIf (cfg.user == "karakeep") {
+        inherit (cfg) group;
+        home = dataDir;
         isSystemUser = true;
-        group = "karakeep";
       };
+      users.groups = lib.mkIf (cfg.group == "karakeep") { karakeep = { }; };
 
       services.meilisearch.enable = cfg.meilisearch.enable;
 
-      services.karakeep.extraEnvironment = {
-        DATA_DIR = lib.mkForce "/var/lib/karakeep";
-        NEXT_TELEMETRY_DISABLED = lib.mkDefault "1";
-        DISABLE_NEW_RELEASE_CHECK = lib.mkDefault "true";
-        MEILI_ADDR = lib.mkIf cfg.meilisearch.enable (
-          let
-            inherit (config.services.meilisearch) listenAddress listenPort;
-          in
-          lib.mkDefault "http://${listenAddress}:${toString listenPort}"
-        );
-        BROWSER_WEB_URL = lib.mkIf cfg.browser.enable (
-          lib.mkDefault "http://127.0.0.1:${toString cfg.browser.port}"
-        );
-      };
-
-      services.karakeep.environmentFiles = [
-        "/var/lib/karakeep/settings.env"
-      ] ++ lib.optional (cfg.environmentFile != null) cfg.environmentFile;
-
-      systemd.services.karakeep-init = {
-        description = "Initialize Karakeep Data";
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
-        partOf = [ "karakeep.service" ];
-        path = [ pkgs.openssl ];
-        script = ''
-          umask 0077
-
-          if [ ! -f "$STATE_DIRECTORY/settings.env" ]; then
-            cat <<EOF >"$STATE_DIRECTORY/settings.env"
-          # Generated by NixOS Karakeep module
-          MEILI_MASTER_KEY=$(openssl rand -base64 36)
-          NEXTAUTH_SECRET=$(openssl rand -base64 36)
-          EOF
-          fi
-
-          export DATA_DIR="$STATE_DIRECTORY"
-          exec "${cfg.package}/lib/karakeep/migrate"
-        '';
-        serviceConfig = {
-          Type = "oneshot";
-          RemainAfterExit = true;
-          User = "karakeep";
-          Group = "karakeep";
-          StateDirectory = "karakeep";
-          PrivateTmp = "yes";
+      services.karakeep = {
+        extraEnvironment = {
+          MEILI_ADDR =
+            let
+              inherit (config.services.meilisearch) listenAddress listenPort;
+            in
+            lib.mkDefault "http://${listenAddress}:${toString listenPort}";
+          BROWSER_WEB_URL = lib.mkDefault "http://127.0.0.1:${toString cfg.browser.port}";
+          NEXTAUTH_URL = lib.mkDefault "localhost";
         };
-      };
 
-      systemd.services.karakeep-workers = {
-        description = "Karakeep Workers";
-        wantedBy = [ "multi-user.target" ];
-        after = [
-          "network.target"
-          "karakeep-init.service"
-        ];
-        partOf = [ "karakeep.service" ];
-        path = [
-          pkgs.monolith
-          pkgs.yt-dlp
+        # add settings.env generated in karakeep-init first to be overridable
+        environmentFiles = lib.mkBefore [
+          "${dataDir}/settings.env"
         ];
-        environment = cfg.extraEnvironment;
-        serviceConfig = {
-          User = "karakeep";
-          Group = "karakeep";
-          ExecStart = "${cfg.package}/lib/karakeep/start-workers";
-          StateDirectory = "karakeep";
-          EnvironmentFile = cfg.environmentFiles;
-          PrivateTmp = "yes";
-        };
       };
 
-      systemd.services.karakeep-web = {
-        description = "Karakeep Web";
-        wantedBy = [ "multi-user.target" ];
-        after = [
-          "network.target"
-          "karakeep-init.service"
-          "karakeep-workers.service"
-        ];
-        partOf = [ "karakeep.service" ];
-        environment = cfg.extraEnvironment;
-        serviceConfig = {
-          ExecStart = "${cfg.package}/lib/karakeep/start-web";
-          User = "karakeep";
-          Group = "karakeep";
-          StateDirectory = "karakeep";
+      systemd.tmpfiles.settings."karakeep".${dataDir}.d = { inherit (cfg) user group; };
+      systemd.services =
+        let
+          sharedServiceConfigAttrs = {
+            User = cfg.user;
+            Group = cfg.group;
+            PrivateTmp = true;
+            StateDirectory = "karakeep";
+            UMask = "0077";
+          };
+          environment = lib.mapAttrs (
+            name: value: if lib.isBool value then lib.boolToString value else toString value
+          ) cfg.extraEnvironment;
           EnvironmentFile = cfg.environmentFiles;
-          PrivateTmp = "yes";
-        };
-      };
+        in
+        {
 
-      systemd.services.karakeep-browser = lib.mkIf cfg.browser.enable {
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
-        partOf = [ "karakeep.service" ];
-        script = ''
-          export HOME="$CACHE_DIRECTORY"
-          exec ${cfg.browser.exe} \
-            --headless --no-sandbox --disable-gpu --disable-dev-shm-usage \
-            --remote-debugging-address=127.0.0.1 \
-            --remote-debugging-port=${toString cfg.browser.port} \
-            --hide-scrollbars \
-            --user-data-dir="$STATE_DIRECTORY"
-        '';
-        serviceConfig = {
-          Type = "simple";
-          Restart = "on-failure";
-
-          CacheDirectory = "karakeep-browser";
-          StateDirectory = "karakeep-browser";
-
-          DevicePolicy = "closed";
-          DynamicUser = true;
-          LockPersonality = true;
-          NoNewPrivileges = true;
-          PrivateDevices = true;
-          PrivateTmp = true;
-          PrivateUsers = true;
-          ProtectClock = true;
-          ProtectControlGroups = true;
-          ProtectHostname = true;
-          ProtectKernelLogs = true;
-          ProtectKernelModules = true;
-          ProtectKernelTunables = true;
-          ProtectSystem = "strict";
-          RestrictNamespaces = true;
-          RestrictRealtime = true;
+          karakeep-init = {
+            inherit environment;
+            description = "Initialize Karakeep Data";
+            wantedBy = [ "multi-user.target" ];
+            after = [ "network.target" ];
+            path = [ pkgs.openssl ];
+            script = ''
+              if [ ! -f "$STATE_DIRECTORY/settings.env" ]; then
+                cat <<EOF >"$STATE_DIRECTORY/settings.env"
+              # Generated by NixOS Karakeep module
+              MEILI_MASTER_KEY=$(openssl rand -base64 36)
+              NEXTAUTH_SECRET=$(openssl rand -base64 36)
+              EOF
+              fi
+
+              exec "${cfg.package}/lib/karakeep/migrate"
+            '';
+            serviceConfig = sharedServiceConfigAttrs // {
+              Type = "oneshot";
+              RemainAfterExit = true;
+            };
+          };
+
+          karakeep-workers = {
+            inherit environment;
+            description = "Karakeep Workers";
+            wantedBy = [ "multi-user.target" ];
+            after = [
+              "network.target"
+              "karakeep-init.service"
+            ];
+            partOf = [ "karakeep-web.service" ];
+            path = [
+              pkgs.monolith
+              pkgs.yt-dlp
+            ];
+            serviceConfig = sharedServiceConfigAttrs // {
+              inherit EnvironmentFile;
+              ExecStart = "${cfg.package}/lib/karakeep/start-workers";
+            };
+          };
+
+          karakeep-web = {
+            inherit environment;
+            description = "Karakeep Web";
+            wantedBy = [ "multi-user.target" ];
+            after = [
+              "network.target"
+              "karakeep-init.service"
+              "karakeep-workers.service"
+            ];
+            serviceConfig = sharedServiceConfigAttrs // {
+              inherit EnvironmentFile;
+              ExecStart = "${cfg.package}/lib/karakeep/start-web";
+            };
+          };
+
+          karakeep-browser = lib.mkIf cfg.browser.enable {
+            wantedBy = [ "multi-user.target" ];
+            after = [ "network.target" ];
+            partOf = [ "karakeep-web.service" ];
+            script = ''
+              export HOME="$CACHE_DIRECTORY"
+              exec ${cfg.browser.exe} \
+                --headless --no-sandbox --disable-gpu --disable-dev-shm-usage \
+                --remote-debugging-address=127.0.0.1 \
+                --remote-debugging-port=${toString cfg.browser.port} \
+                --hide-scrollbars \
+                --user-data-dir="$STATE_DIRECTORY"
+            '';
+            serviceConfig = sharedServiceConfigAttrs // {
+              Type = "simple";
+              Restart = "on-failure";
+
+              StateDirectory = "karakeep-browser";
+              CacheDirectory = "karakeep-browser";
+
+              DevicePolicy = "closed";
+              DynamicUser = true;
+              LockPersonality = true;
+              NoNewPrivileges = true;
+              PrivateDevices = true;
+              PrivateUsers = true;
+              ProtectClock = true;
+              ProtectControlGroups = true;
+              ProtectHostname = true;
+              ProtectKernelLogs = true;
+              ProtectKernelModules = true;
+              ProtectKernelTunables = true;
+              ProtectSystem = "strict";
+              RestrictNamespaces = true;
+              RestrictRealtime = true;
+            };
+          };
         };
-      };
     };
 
   meta = {
diff --git a/nixos/tests/web-apps/karakeep.nix b/nixos/tests/web-apps/karakeep.nix
index 53f6bcfc7e08..538bb9a95437 100644
--- a/nixos/tests/web-apps/karakeep.nix
+++ b/nixos/tests/web-apps/karakeep.nix
@@ -17,8 +17,9 @@ in
           enable = true;
           extraEnvironment = {
             HOST = host;
-            PORT = toString port;
+            PORT = port;
           };
+          meilisearch.enable = true;
         };
       };
     client = { };
