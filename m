From: "ibizaman" <ibizapeanut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] add configuration generation for jackett
Date: Fri, 19 Jul 2024 16:06:42 +0000
Message-ID: <328472.patch.3d3499c72cc0@nixpkgs.nixlore.dev>
In-Reply-To: <328472@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472/commits/3d3499c72cc06befb222470cf94cee52711f9fb4
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/jackett.nix | 67 ++++++++++++++++++++++++-
 nixos/tests/jackett.nix                 | 42 +++++++++++++---
 2 files changed, 99 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/misc/jackett.nix b/nixos/modules/services/misc/jackett.nix
index a843f400b031..af7b0dc85553 100644
--- a/nixos/modules/services/misc/jackett.nix
+++ b/nixos/modules/services/misc/jackett.nix
@@ -1,10 +1,11 @@
-{ config, pkgs, lib, ... }:
+{ config, pkgs, lib, utils, ... }:
 
 with lib;
 
 let
   cfg = config.services.jackett;
 
+  settingsFormat = pkgs.formats.json {};
 in
 {
   options = {
@@ -44,6 +45,60 @@ in
       };
 
       package = mkPackageOption pkgs "jackett" { };
+
+      settings = mkOption {
+        description = "Settings for Jackett";
+        default = {};
+        type = types.submodule {
+          freeformType = settingsFormat.type;
+          options = {
+            APIKey = mkOption {
+              type = types.outOfBand;
+              description = "Secret API Key.";
+            };
+            FlareSolverrUrl = mkOption {
+              type = types.nullOr lib.types.str;
+              description = "FlareSolverr endpoint.";
+              default = null;
+            };
+            OmdbApiKey = mkOption {
+              type = types.nullOr types.outOfBand;
+              description = "Open Movie Database API Key.";
+              default = null;
+            };
+            ProxyType = mkOption {
+              type = types.enum [ "-1" "0" "1" "2" ];
+              default = "-1";
+              description = ''
+                -1 = disabled
+                0 = HTTP
+                1 = SOCKS4
+                2 = SOCKS5
+                '';
+            };
+            ProxyUrl = mkOption {
+              type = types.nullOr lib.types.str;
+              description = "URL of the proxy. Ignored if ProxyType is set to -1";
+              default = null;
+            };
+            ProxyPort = mkOption {
+              type = types.nullOr lib.types.port;
+              description = "Port of the proxy. Ignored if ProxyType is set to -1";
+              default = null;
+            };
+            AllowExternal = mkOption {
+              type = types.bool;
+              description = "Allow external unprotected connection. Enable this if behind a reverse proxy that provides authentication.";
+              default = false;
+            };
+            UpdateDisabled = mkOption {
+              type = types.bool;
+              description = "Disable updates. Updates are done through NixOS so enabling them serves no purpose.";
+              default = true;
+            };
+          };
+        };
+      };
     };
   };
 
@@ -61,9 +116,17 @@ in
         Type = "simple";
         User = cfg.user;
         Group = cfg.group;
-        ExecStart = "${cfg.package}/bin/Jackett --NoUpdates --Port ${toString cfg.port} --DataFolder '${cfg.dataDir}'";
+        ExecStart = "${cfg.package}/bin/Jackett --NoUpdates --DataFolder '${cfg.dataDir}'";
         Restart = "on-failure";
       };
+
+      preStart = utils.genConfigOutOfBand {
+        config = cfg.settings // {
+          Port = cfg.port;
+        };
+        configLocation = "${cfg.dataDir}/ServerConfig.json";
+        generator = utils.genConfigOutOfBandFormatAdapter settingsFormat;
+      };
     };
 
     networking.firewall = mkIf cfg.openFirewall {
diff --git a/nixos/tests/jackett.nix b/nixos/tests/jackett.nix
index 4e65cb61d17a..01831c7b9624 100644
--- a/nixos/tests/jackett.nix
+++ b/nixos/tests/jackett.nix
@@ -1,8 +1,13 @@
 import ./make-test-python.nix ({ lib, ... }:
 
 let
-  jackettPort = 9117;
-in {
+  # Change port to make sure the variable is used correctly.
+  jackettPort = 9000;
+  # Needs to be >=20 characters.
+  apiKey = "01234567890123456789";
+in
+
+{
   name = "jackett";
   meta.maintainers = with lib.maintainers; [ etu ];
 
@@ -10,12 +15,33 @@ in {
     { pkgs, ... }: {
       services.jackett.enable = true;
       services.jackett.port = jackettPort;
+      services.jackett.settings.APIKey._secret = pkgs.writeText "APIKey" apiKey;
     };
 
-  testScript = ''
-    machine.start()
-    machine.wait_for_unit("jackett.service")
-    machine.wait_for_open_port(${toString jackettPort})
-    machine.succeed("curl --fail http://localhost:${toString jackettPort}/")
-  '';
+  testScript = { nodes, ... }:
+    let
+      cfg = nodes.machine.services.jackett;
+      settings = cfg.settings;
+
+      endpoint = "http://localhost:${toString jackettPort}";
+    in
+      ''
+        machine.start()
+        machine.wait_for_unit("jackett.service")
+        machine.wait_for_open_port(${toString jackettPort})
+
+        with subtest("can reach root endpoint"):
+            machine.succeed("curl --fail ${endpoint}")
+
+        with subtest("can reach health endpoint"):
+            machine.succeed("curl --fail ${endpoint}/health")
+
+        with subtest("can reach login endpoint"):
+            machine.succeed("curl --fail ${endpoint}/UI/Login")
+
+        with subtest("API key in config"):
+            config = machine.succeed("cat ${cfg.dataDir}/ServerConfig.json")
+            if "${apiKey}" not in config:
+                raise Exception(f"Unexpected API Key. Want '${apiKey}', got '{config}'")
+      '';
 })
