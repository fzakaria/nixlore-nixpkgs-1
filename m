From: "Sergei Maximov" <s.b.maximov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/v2ray: pass the config to the service as a credential
Date: Fri, 30 Aug 2024 13:42:35 +0000
Message-ID: <338404.patch.21cb7e30a509@nixpkgs.nixlore.dev>
In-Reply-To: <338404@nixpkgs.nixlore.dev>
References: <338404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338404/commits/21cb7e30a5091a80577ba9e080eff2746e6ae799
X-GitHub-Login: smaximov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `config.services.v2ray.configFile` points to a file which is not
world-readable (e.g., it belongs to and can be readable by `root` only),
the service would fail to start with the following error:

> Failed to start: main/commands: failed to load config: \[/etc/v2ray/config.json\] > fail to load /etc/v2ray/config.json: open /etc/v2ray/config.json: permission denied

This can happen, for example, if you use tools like agenix/ragenix ([1])
to decrypt config files stored in a Git repo encrypted:

    config = {
      # ...
      age.secrets = {
        v2ray = {
          file = ../../secrets/v2ray/server.age;
          mode = "400";
        };
      };
      # ...
      services.v2ray = {
        enable = true;
        configFile = config.age.secrets.v2ray.path;
      };
      # ...
    };

Agenix would decrypt `../../secrets/v2ray/server.age` using the private
SSH keys on that machine on system activation and mount them to a well-
known path (exposed as `config.age.secrets.v2ray.path`). In this
example, the decrypted file would be readable by `root` only.

Since the systemd service is started with a dynamically allocated user
([2]), it cannot read the config file and fails.

In this commit I utilize service credentials ([3]) (namely,
`LoadCredential=`) to pass the config file to the service, which allows
the dynamic service user to be able to read it.

[1]: https://github.com/ryantm/agenix
[2]: https://github.com/NixOS/nixpkgs/blob/b956c2f42a5d0c9fbbfd8b2a9cf3bb5f0a6fcf41/pkgs/tools/networking/v2ray/default.nix#L45
[3]: https://systemd.io/CREDENTIALS/
---
 nixos/modules/services/networking/v2ray.nix | 95 ++++++++++++---------
 1 file changed, 57 insertions(+), 38 deletions(-)

diff --git a/nixos/modules/services/networking/v2ray.nix b/nixos/modules/services/networking/v2ray.nix
index 2ee931177b69..98964a57fa30 100644
--- a/nixos/modules/services/networking/v2ray.nix
+++ b/nixos/modules/services/networking/v2ray.nix
@@ -1,4 +1,9 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 
 with lib;
 
@@ -35,14 +40,14 @@ with lib;
         type = types.nullOr (types.attrsOf types.unspecified);
         default = null;
         example = {
-          inbounds = [{
-            port = 1080;
-            listen = "127.0.0.1";
-            protocol = "http";
-          }];
-          outbounds = [{
-            protocol = "freedom";
-          }];
+          inbounds = [
+            {
+              port = 1080;
+              listen = "127.0.0.1";
+              protocol = "http";
+            }
+          ];
+          outbounds = [ { protocol = "freedom"; } ];
         };
         description = ''
           The configuration object.
@@ -56,35 +61,49 @@ with lib;
 
   };
 
-  config = let
-    cfg = config.services.v2ray;
-    configFile = if cfg.configFile != null
-      then cfg.configFile
-      else pkgs.writeTextFile {
-        name = "v2ray.json";
-        text = builtins.toJSON cfg.config;
-        checkPhase = ''
-          ${cfg.package}/bin/v2ray test -c $out
-        '';
+  config =
+    let
+      cfg = config.services.v2ray;
+      configFile =
+        if cfg.configFile != null then
+          cfg.configFile
+        else
+          pkgs.writeTextFile {
+            name = "v2ray.json";
+            text = builtins.toJSON cfg.config;
+            checkPhase = ''
+              ${cfg.package}/bin/v2ray test -c $out
+            '';
+          };
+
+    in
+    mkIf cfg.enable {
+      assertions = [
+        {
+          assertion = (cfg.configFile == null) != (cfg.config == null);
+          message = "Either but not both `configFile` and `config` should be specified for v2ray.";
+        }
+      ];
+
+      environment.etc."v2ray/config.json".source = configFile;
+
+      systemd.packages = [ cfg.package ];
+
+      systemd.services.v2ray = {
+        restartTriggers = [ config.environment.etc."v2ray/config.json".source ];
+
+        # Workaround: https://github.com/NixOS/nixpkgs/issues/81138
+        wantedBy = [ "multi-user.target" ];
+
+        serviceConfig = {
+          # Pass the config file to the service as a credential (https://systemd.io/CREDENTIALS/)
+          # to ensure the service's dynamic user can read the config (which may not be world-readable).
+          LoadCredential = "config.json:${configFile}";
+          ExecStart = [
+            "" # Clear the upstream definition
+            "${cfg.package}/bin/v2ray run -config %d/config.json"
+          ];
+        };
       };
-
-  in mkIf cfg.enable {
-    assertions = [
-      {
-        assertion = (cfg.configFile == null) != (cfg.config == null);
-        message = "Either but not both `configFile` and `config` should be specified for v2ray.";
-      }
-    ];
-
-    environment.etc."v2ray/config.json".source = configFile;
-
-    systemd.packages = [ cfg.package ];
-
-    systemd.services.v2ray = {
-      restartTriggers = [ config.environment.etc."v2ray/config.json".source ];
-
-      # Workaround: https://github.com/NixOS/nixpkgs/issues/81138
-      wantedBy = [ "multi-user.target" ];
     };
-  };
 }
