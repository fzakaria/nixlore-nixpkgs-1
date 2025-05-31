From: "Mohammad Rafiq" <rafiq@rrv.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/librechat: init module
Date: Sat, 31 May 2025 13:35:45 +0000
Message-ID: <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
In-Reply-To: <412668@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668/commits/d7fa95990fd890bbd17ca8361f5d4e4935512c75
X-GitHub-Login: rrvsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/librechat.nix | 188 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/librechat.nix                     |  30 +++
 pkgs/by-name/li/librechat/package.nix         |   4 +
 6 files changed, 226 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/librechat.nix
 create mode 100644 nixos/tests/librechat.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 9a236172dfe8..b9e467f90478 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -15,6 +15,8 @@
 - [gtklock](https://github.com/jovanlanik/gtklock), a GTK-based lockscreen for Wayland. Available as [programs.gtklock](#opt-programs.gtklock.enable).
 - [Chrysalis](https://github.com/keyboardio/Chrysalis), a graphical configurator for Kaleidoscope-powered keyboards. Available as [programs.chrysalis](#opt-programs.chrysalis.enable).
 
+- [LibreChat](https://www.librechat.ai/), open-source self-hostable ChatGPT clone with Agents and RAG APIs. Available as [services.librechat](#opt-services.librechat.enable).
+
 - [Pi-hole](https://pi-hole.net/), a DNS sinkhole for advertisements based on Dnsmasq. Available as [services.pihole-ftl](#opt-services.pihole-ftl.enable), and [services.pihole-web](#opt-services.pihole-web.enable) for the web GUI and API.
 
 - [FileBrowser](https://filebrowser.org/), a web application for managing and sharing files. Available as [services.filebrowser](#opt-services.filebrowser.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8b9c38d4ee71..7f8a1c2d1dd0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1592,6 +1592,7 @@
   ./services/web-apps/lanraragi.nix
   ./services/web-apps/lasuite-docs.nix
   ./services/web-apps/lemmy.nix
+  ./services/web-apps/librechat.nix
   ./services/web-apps/limesurvey.nix
   ./services/web-apps/mainsail.nix
   ./services/web-apps/mastodon.nix
diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
new file mode 100644
index 000000000000..67870b9318ca
--- /dev/null
+++ b/nixos/modules/services/web-apps/librechat.nix
@@ -0,0 +1,188 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.librechat;
+  format = pkgs.formats.yaml { };
+  configFile = format.generate "librechat.yaml" cfg.settings;
+  exportCredentials = n: _: ''export ${n}="$(${pkgs.systemd}/bin/systemd-creds cat ${n}_FILE)"'';
+  exportAllCredentials = vars: lib.concatStringsSep "\n" (lib.mapAttrsToList exportCredentials vars);
+  getLoadCredentialList = lib.mapAttrsToList (n: v: "${n}_FILE:${v}") cfg.credentials;
+in
+{
+  options.services.librechat = {
+    enable = lib.mkEnableOption "the LibreChat server";
+    package = lib.mkPackageOption pkgs "librechat" { };
+    openFirewall = lib.mkEnableOption null // {
+      description = "Whether to open the port in the firewall.";
+    };
+    dataDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/librechat";
+      example = "/persist/librechat";
+      description = "Absolute path for where the LibreChat server will use as its data directory to store logs, user uploads, and generated images.";
+    };
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 3080;
+      example = 2309;
+      description = "The value that will be passed to the PORT environment variable, telling LibreChat what to listen on.";
+    };
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "librechat";
+      example = "alice";
+      description = "The user to run the service as.";
+    };
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "librechat";
+      example = "users";
+      description = "The group to run the service as.";
+    };
+    credentials = lib.mkOption {
+      type = lib.types.attrsOf lib.types.path;
+      default = { };
+      example = {
+        CREDS_KEY = /run/secrets/creds_key;
+      };
+      description = "Environment variables which are loaded from the contents of files at a file paths, mainly used for secrets. See https://www.librechat.ai/docs/configuration/dotenv for a full list.";
+    };
+    env = lib.mkOption {
+      type =
+        with lib.types;
+        attrsOf (oneOf [
+          str
+          path
+          int
+          float
+        ]);
+      example = {
+        ALLOW_REGISTRATION = "true";
+        HOST = "0.0.0.0";
+        CONSOLE_JSON_STRING_LENGTH = 255;
+      };
+      default = { };
+      description = "Environment variables that will be set for the service. See https://www.librechat.ai/docs/configuration/dotenv for a full list.";
+    };
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = format.type;
+      };
+      default = { };
+      example = # nix
+        ''
+          {
+            version = "1.0.8";
+            cache = true;
+            interface = {
+              privacyPolicy = {
+                externalUrl = "https://librechat.ai/privacy-policy";
+                openNewTab = true;
+              };
+            };
+            endpoints = {
+              custom = [
+                {
+                  name = "OpenRouter";
+                  # Note that the following $ should be escaped with a backslash, not '''
+                  apiKey = "''${OPENROUTER_KEY}";
+                  baseURL = "https://openrouter.ai/api/v1";
+                  models = {
+                    default = ["meta-llama/llama-3-70b-instruct"];
+                    fetch = true;
+                  };
+                  titleConvo = true;
+                  titleModule = "meta-llama/llama-3-70b-instruct";
+                  dropParams = ["stop"];
+                  modelDisplayLabel = "OpenRouter";
+                }
+              ];
+            };
+          }
+        '';
+      description = "A free-form attribute set that will be written to librechat.yaml. You can use environment variables by wrapping them in \${}. Take care to escape the \$ character.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion =
+          (cfg.env ? CREDS_KEY || cfg.credentials ? CREDS_KEY)
+          && (cfg.env ? CREDS_IV || cfg.credentials ? CREDS_IV)
+          && (cfg.env ? JWT_SECRET || cfg.credentials ? JWT_SECRET)
+          && (cfg.env ? JWT_REFRESH_SECRET || cfg.credentials ? JWT_REFRESH_SECRET)
+          && (cfg.env ? MONGO_URI || cfg.credentials ? MONGO_URI);
+        message = "CREDS_KEY, CREDS_IV, JWT_SECRET, JWT_REFRESH_SECRET, and MONGO_URI must all be set in either env or credentials.";
+      }
+    ];
+    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.port;
+    systemd.tmpfiles.settings."10-librechat"."${cfg.dataDir}".d = {
+      mode = "0755";
+      inherit (cfg) user group;
+    };
+    systemd.services.librechat = {
+      wantedBy = [ "multi-user.target" ];
+      after = [ "tmpfiles.target" ];
+      description = "Open-source app for all your AI conversations, fully customizable and compatible with any AI provider";
+      environment = cfg.env // {
+        CONFIG_PATH = configFile;
+        PORT = builtins.toString cfg.port;
+      };
+      script = # sh
+        ''
+          ${exportAllCredentials cfg.credentials}
+          cd ${cfg.dataDir}
+          ${lib.getExe cfg.package}
+        '';
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        StateDirectory = builtins.baseNameOf cfg.dataDir;
+        WorkingDirectory = cfg.dataDir;
+        LoadCredential = getLoadCredentialList;
+        Restart = "on-failure";
+        RestartSec = 10;
+        CapabilityBoundingSet = "";
+        NoNewPrivileges = true;
+        PrivateUsers = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        UMask = "0077";
+      };
+    };
+    users.users.librechat = lib.mkIf (cfg.user == "librechat") {
+      name = "librechat";
+      isSystemUser = true;
+      group = "librechat";
+      description = "LibreChat server user";
+    };
+    users.groups.librechat = lib.mkIf (cfg.user == "librechat") { };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    rrvsh
+    niklaskorz
+  ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 552fb324db76..7cdb5220d37f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -747,6 +747,7 @@ in
   lightdm = runTest ./lightdm.nix;
   lighttpd = runTest ./lighttpd.nix;
   livekit = runTest ./networking/livekit.nix;
+  librechat = runTest ./librechat.nix;
   limesurvey = runTest ./limesurvey.nix;
   limine = import ./limine { inherit runTest; };
   listmonk = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./listmonk.nix { };
diff --git a/nixos/tests/librechat.nix b/nixos/tests/librechat.nix
new file mode 100644
index 000000000000..cb22c5c84ae4
--- /dev/null
+++ b/nixos/tests/librechat.nix
@@ -0,0 +1,30 @@
+{
+  name = "librechat";
+
+  nodes.machine = {
+    # Run this test with NIXPKGS_ALLOW_UNFREE=1
+    services.mongodb.enable = true;
+    services.librechat = {
+      enable = true;
+      env = {
+        # The following were randomly generated with https://www.librechat.ai/toolkit/creds_generator
+        CREDS_KEY = "6d6deb03cdfb27ea454f6b9ddd42494bdce4af25d50d8aee454ddce583690cc5";
+        CREDS_IV = "7c09a571f65ac793611685cc9ab1dbe7";
+        JWT_SECRET = "29c4dc7f7de15306accf5eddb4cb8a70eb233d9fba4301f8f47f14c8c047ac81";
+        JWT_REFRESH_SECRET = "f2c1685561f2f570b3e7955df267b5c602ee099f14dc5caa0dacc320580ea180";
+        MONGO_URI = "mongodb://localhost:27017";
+      };
+    };
+  };
+
+  testScript = ''
+    machine.start()
+
+    machine.wait_for_unit("librechat.service")
+    machine.wait_for_open_port(3080)
+
+    machine.succeed("curl --fail http://localhost:3080/")
+
+    machine.shutdown()
+  '';
+}
diff --git a/pkgs/by-name/li/librechat/package.nix b/pkgs/by-name/li/librechat/package.nix
index ba5b361880a9..1194c07d547b 100644
--- a/pkgs/by-name/li/librechat/package.nix
+++ b/pkgs/by-name/li/librechat/package.nix
@@ -6,6 +6,7 @@
   node-gyp,
   vips,
   nix-update-script,
+  nixosTests,
 }:
 
 buildNpmPackage rec {
@@ -61,6 +62,9 @@ buildNpmPackage rec {
         "^v(\\d+\\.\\d+\\.\\d+)$"
       ];
     };
+    tests = {
+      inherit (nixosTests) librechat;
+    };
   };
 
   meta = {
