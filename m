From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/karakeep: refactor and test
Date: Fri, 30 May 2025 16:50:29 +0000
Message-ID: <412414.patch.13d112afce13@nixpkgs.nixlore.dev>
In-Reply-To: <412414@nixpkgs.nixlore.dev>
References: <412414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412414/commits/13d112afce1374c92a9cbb05209d27cb7af915d7
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added a nixos test which mainly targets environment variables HOST and PORT.
  No non graphical way to generate api token found so not sure how to test more.

- Changed how the systemd environment is constructed using attribute merging

- environmentFiles added to replace environmentFile, which is hidden but still
  supported (with a deprecation warning). This fits well with how the env file
  generated in the init service unit is added to web and workers.
---
 nixos/modules/services/web-apps/karakeep.nix | 303 ++++++++++---------
 nixos/tests/all-tests.nix                    |   1 +
 nixos/tests/web-apps/karakeep.nix            |  37 +++
 pkgs/by-name/ka/karakeep/package.nix         |   2 +
 4 files changed, 195 insertions(+), 148 deletions(-)
 create mode 100644 nixos/tests/web-apps/karakeep.nix

diff --git a/nixos/modules/services/web-apps/karakeep.nix b/nixos/modules/services/web-apps/karakeep.nix
index df431d89c3a9..1b89d56803aa 100644
--- a/nixos/modules/services/web-apps/karakeep.nix
+++ b/nixos/modules/services/web-apps/karakeep.nix
@@ -4,25 +4,6 @@
   pkgs,
   ...
 }:
-let
-  cfg = config.services.karakeep;
-
-  karakeepEnv = lib.mkMerge [
-    { DATA_DIR = "/var/lib/karakeep"; }
-    (lib.mkIf cfg.meilisearch.enable {
-      MEILI_ADDR = "http://127.0.0.1:${toString config.services.meilisearch.listenPort}";
-    })
-    (lib.mkIf cfg.browser.enable {
-      BROWSER_WEB_URL = "http://127.0.0.1:${toString cfg.browser.port}";
-    })
-    cfg.extraEnvironment
-  ];
-
-  environmentFiles = [
-    "/var/lib/karakeep/settings.env"
-  ]
-  ++ (lib.optional (cfg.environmentFile != null) cfg.environmentFile);
-in
 {
   options = {
     services.karakeep = {
@@ -31,8 +12,8 @@ in
 
       extraEnvironment = lib.mkOption {
         description = ''
-          Environment variables to pass to Karakaeep. This is how most settings
-          can be configured. Changing DATA_DIR is possible but not supported.
+          Environment variables to pass to KaraKeep. This is how most settings
+          can be configured. Changing DATA_DIR is not supported.
 
           See https://docs.karakeep.app/configuration/
         '';
@@ -40,21 +21,26 @@ in
         default = { };
         example = lib.literalExpression ''
           {
-            PORT = "1234";
+            HOST = "0.0.0.0";
+            PORT = "3333;
             DISABLE_SIGNUPS = "true";
-            DISABLE_NEW_RELEASE_CHECK = "true";
           }
         '';
       };
 
       environmentFile = lib.mkOption {
-        type = lib.types.nullOr lib.types.path;
+        type = with lib.types; nullOr path;
         default = null;
+        visible = false;
+      };
+
+      environmentFiles = lib.mkOption {
+        type = with lib.types; listOf path;
         description = ''
-          An optional path to an environment file that will be used in the web and workers
+          An optional path to environment files that will be used in the web and workers
           services. This is useful for loading private keys.
         '';
-        example = "/var/lib/karakeep/secrets.env";
+        example = [ "/var/lib/karakeep/secrets.env" ];
       };
 
       browser = {
@@ -82,143 +68,164 @@ in
       };
 
       meilisearch = {
-        enable = lib.mkOption {
-          type = lib.types.bool;
-          default = true;
-          description = ''
-            Enable Meilisearch and configure Karakeep to use it. Meilisearch is
-            required for text search.
-          '';
-        };
+        enable = lib.mkEnableOption ''
+          Enable Meilisearch and configure Karakeep to use it. Meilisearch is
+          required for text search.
+        '';
       };
     };
   };
 
-  config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
+  config =
+    let
+      cfg = config.services.karakeep;
+    in
+    lib.mkIf cfg.enable {
+      warnings = lib.mkIf (cfg.environmentFile != null) ''
+        "environmentFile is deprecated and will be removed. Please use environmentFiles instead.
+      '';
 
-    users.groups.karakeep = { };
-    users.users.karakeep = {
-      isSystemUser = true;
-      group = "karakeep";
-    };
+      environment.systemPackages = [ cfg.package ];
 
-    services.meilisearch = lib.mkIf cfg.meilisearch.enable {
-      enable = true;
-    };
+      users.groups.karakeep = { };
+      users.users.karakeep = {
+        isSystemUser = true;
+        group = "karakeep";
+      };
 
-    systemd.services.karakeep-init = {
-      description = "Initialize Karakeep Data";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-      partOf = [ "karakeep.service" ];
-      path = [ pkgs.openssl ];
-      script = ''
-        umask 0077
-
-        if [ ! -f "$STATE_DIRECTORY/settings.env" ]; then
-          cat <<EOF >"$STATE_DIRECTORY/settings.env"
-        # Generated by NixOS Karakeep module
-        MEILI_MASTER_KEY=$(openssl rand -base64 36)
-        NEXTAUTH_SECRET=$(openssl rand -base64 36)
-        EOF
-        fi
-
-        export DATA_DIR="$STATE_DIRECTORY"
-        exec "${cfg.package}/lib/karakeep/migrate"
-      '';
-      serviceConfig = {
-        Type = "oneshot";
-        RemainAfterExit = true;
-        User = "karakeep";
-        Group = "karakeep";
-        StateDirectory = "karakeep";
-        PrivateTmp = "yes";
+      services.meilisearch.enable = cfg.meilisearch.enable;
+
+      services.karakeep.extraEnvironment = {
+        DATA_DIR = lib.mkForce "/var/lib/karakeep";
+        NEXT_TELEMETRY_DISABLED = lib.mkDefault "1";
+        DISABLE_NEW_RELEASE_CHECK = lib.mkDefault "true";
+        MEILI_ADDR = lib.mkIf cfg.meilisearch.enable (
+          let
+            inherit (config.services.meilisearch) listenAddress listenPort;
+          in
+          lib.mkDefault "http://${listenAddress}:${toString listenPort}"
+        );
+        BROWSER_WEB_URL = lib.mkIf cfg.browser.enable (
+          lib.mkDefault "http://127.0.0.1:${toString cfg.browser.port}"
+        );
       };
-    };
 
-    systemd.services.karakeep-workers = {
-      description = "Karakeep Workers";
-      wantedBy = [ "multi-user.target" ];
-      after = [
-        "network.target"
-        "karakeep-init.service"
-      ];
-      partOf = [ "karakeep.service" ];
-      path = [
-        pkgs.monolith
-        pkgs.yt-dlp
-      ];
-      environment = karakeepEnv;
-      serviceConfig = {
-        User = "karakeep";
-        Group = "karakeep";
-        ExecStart = "${cfg.package}/lib/karakeep/start-workers";
-        StateDirectory = "karakeep";
-        EnvironmentFile = environmentFiles;
-        PrivateTmp = "yes";
+      services.karakeep.environmentFiles = [
+        "/var/lib/karakeep/settings.env"
+      ] ++ lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+
+      systemd.services.karakeep-init = {
+        description = "Initialize Karakeep Data";
+        wantedBy = [ "multi-user.target" ];
+        after = [ "network.target" ];
+        partOf = [ "karakeep.service" ];
+        path = [ pkgs.openssl ];
+        script = ''
+          umask 0077
+
+          if [ ! -f "$STATE_DIRECTORY/settings.env" ]; then
+            cat <<EOF >"$STATE_DIRECTORY/settings.env"
+          # Generated by NixOS Karakeep module
+          MEILI_MASTER_KEY=$(openssl rand -base64 36)
+          NEXTAUTH_SECRET=$(openssl rand -base64 36)
+          EOF
+          fi
+
+          export DATA_DIR="$STATE_DIRECTORY"
+          exec "${cfg.package}/lib/karakeep/migrate"
+        '';
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          User = "karakeep";
+          Group = "karakeep";
+          StateDirectory = "karakeep";
+          PrivateTmp = "yes";
+        };
       };
-    };
 
-    systemd.services.karakeep-web = {
-      description = "Karakeep Web";
-      wantedBy = [ "multi-user.target" ];
-      after = [
-        "network.target"
-        "karakeep-init.service"
-        "karakeep-workers.service"
-      ];
-      partOf = [ "karakeep.service" ];
-      environment = karakeepEnv;
-      serviceConfig = {
-        ExecStart = "${cfg.package}/lib/karakeep/start-web";
-        User = "karakeep";
-        Group = "karakeep";
-        StateDirectory = "karakeep";
-        EnvironmentFile = environmentFiles;
-        PrivateTmp = "yes";
+      systemd.services.karakeep-workers = {
+        description = "Karakeep Workers";
+        wantedBy = [ "multi-user.target" ];
+        after = [
+          "network.target"
+          "karakeep-init.service"
+        ];
+        partOf = [ "karakeep.service" ];
+        path = [
+          pkgs.monolith
+          pkgs.yt-dlp
+        ];
+        environment = cfg.extraEnvironment;
+        serviceConfig = {
+          User = "karakeep";
+          Group = "karakeep";
+          ExecStart = "${cfg.package}/lib/karakeep/start-workers";
+          StateDirectory = "karakeep";
+          EnvironmentFile = cfg.environmentFiles;
+          PrivateTmp = "yes";
+        };
       };
-    };
 
-    systemd.services.karakeep-browser = lib.mkIf cfg.browser.enable {
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-      partOf = [ "karakeep.service" ];
-      script = ''
-        export HOME="$CACHE_DIRECTORY"
-        exec ${cfg.browser.exe} \
-          --headless --no-sandbox --disable-gpu --disable-dev-shm-usage \
-          --remote-debugging-address=127.0.0.1 \
-          --remote-debugging-port=${toString cfg.browser.port} \
-          --hide-scrollbars \
-          --user-data-dir="$STATE_DIRECTORY"
-      '';
-      serviceConfig = {
-        Type = "simple";
-        Restart = "on-failure";
-
-        CacheDirectory = "karakeep-browser";
-        StateDirectory = "karakeep-browser";
-
-        DevicePolicy = "closed";
-        DynamicUser = true;
-        LockPersonality = true;
-        NoNewPrivileges = true;
-        PrivateDevices = true;
-        PrivateTmp = true;
-        PrivateUsers = true;
-        ProtectClock = true;
-        ProtectControlGroups = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectSystem = "strict";
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
+      systemd.services.karakeep-web = {
+        description = "Karakeep Web";
+        wantedBy = [ "multi-user.target" ];
+        after = [
+          "network.target"
+          "karakeep-init.service"
+          "karakeep-workers.service"
+        ];
+        partOf = [ "karakeep.service" ];
+        environment = cfg.extraEnvironment;
+        serviceConfig = {
+          ExecStart = "${cfg.package}/lib/karakeep/start-web";
+          User = "karakeep";
+          Group = "karakeep";
+          StateDirectory = "karakeep";
+          EnvironmentFile = cfg.environmentFiles;
+          PrivateTmp = "yes";
+        };
+      };
+
+      systemd.services.karakeep-browser = lib.mkIf cfg.browser.enable {
+        wantedBy = [ "multi-user.target" ];
+        after = [ "network.target" ];
+        partOf = [ "karakeep.service" ];
+        script = ''
+          export HOME="$CACHE_DIRECTORY"
+          exec ${cfg.browser.exe} \
+            --headless --no-sandbox --disable-gpu --disable-dev-shm-usage \
+            --remote-debugging-address=127.0.0.1 \
+            --remote-debugging-port=${toString cfg.browser.port} \
+            --hide-scrollbars \
+            --user-data-dir="$STATE_DIRECTORY"
+        '';
+        serviceConfig = {
+          Type = "simple";
+          Restart = "on-failure";
+
+          CacheDirectory = "karakeep-browser";
+          StateDirectory = "karakeep-browser";
+
+          DevicePolicy = "closed";
+          DynamicUser = true;
+          LockPersonality = true;
+          NoNewPrivileges = true;
+          PrivateDevices = true;
+          PrivateTmp = true;
+          PrivateUsers = true;
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectSystem = "strict";
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+        };
       };
     };
-  };
 
   meta = {
     maintainers = [ lib.maintainers.three ];
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e1447d74579e..5ee3437e7f83 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -774,6 +774,7 @@ in
   kanboard = runTest ./web-apps/kanboard.nix;
   kanidm = runTest ./kanidm.nix;
   kanidm-provisioning = runTest ./kanidm-provisioning.nix;
+  karakeep = runTest ./web-apps/karakeep.nix;
   karma = runTest ./karma.nix;
   kavita = runTest ./kavita.nix;
   kbd-setfont-decompress = runTest ./kbd-setfont-decompress.nix;
diff --git a/nixos/tests/web-apps/karakeep.nix b/nixos/tests/web-apps/karakeep.nix
new file mode 100644
index 000000000000..53f6bcfc7e08
--- /dev/null
+++ b/nixos/tests/web-apps/karakeep.nix
@@ -0,0 +1,37 @@
+{ lib, ... }:
+let
+  port = 3001;
+  host = "karakeep_server";
+in
+{
+  name = "karakeep";
+  meta.maintainers = with lib.maintainers; [ tetov ];
+
+  nodes = {
+    ${host} =
+      { config, pkgs, ... }:
+      {
+        networking.firewall.allowedTCPPorts = [ port ];
+
+        services.karakeep = {
+          enable = true;
+          extraEnvironment = {
+            HOST = host;
+            PORT = toString port;
+          };
+        };
+      };
+    client = { };
+  };
+
+  testScript = ''
+    import json
+
+    ${host}.wait_for_unit("karakeep-web")
+    client.wait_for_unit("default.target")
+
+    resp = json.loads(client.wait_until_succeeds("curl -sS -f http://${host}:${toString port}/api/health", timeout=300))
+
+    assert resp["status"] == "ok"
+  '';
+}
diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
index d901f1ad09e2..3fbffbc36c31 100644
--- a/pkgs/by-name/ka/karakeep/package.nix
+++ b/pkgs/by-name/ka/karakeep/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  nixosTests,
   fetchFromGitHub,
   nix-update-script,
   testers,
@@ -129,6 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests = {
+      karakeep = nixosTests.karakeep;
       version = testers.testVersion {
         package = finalAttrs.finalPackage;
         # remove hardcoded version if upstream syncs general version with cli
