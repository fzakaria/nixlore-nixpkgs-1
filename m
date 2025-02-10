From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/caddy: validate config on build by default
Date: Mon, 10 Feb 2025 13:14:01 +0000
Message-ID: <380894.patch.baf722f18d41@nixpkgs.nixlore.dev>
In-Reply-To: <380894@nixpkgs.nixlore.dev>
References: <380894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380894/commits/baf722f18d41e5bbf5c6479e60036f96f321f600
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/caddy/default.nix    | 28 +++++++++++++------
 nixos/tests/caddy.nix                         | 16 +++++++++++
 2 files changed, 36 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
index 9518e145c8c4..c79fdb4059db 100644
--- a/nixos/modules/services/web-servers/caddy/default.nix
+++ b/nixos/modules/services/web-servers/caddy/default.nix
@@ -53,15 +53,18 @@ let
           ${concatMapStringsSep "\n" mkVHostConf virtualHosts}
         '';
 
-        Caddyfile-formatted = pkgs.runCommand "Caddyfile-formatted" { } ''
-          mkdir -p $out
-          cp --no-preserve=mode ${Caddyfile}/Caddyfile $out/Caddyfile
-          ${lib.getExe cfg.package} fmt --overwrite $out/Caddyfile
-        '';
+        Caddyfile-formatted =
+          pkgs.runCommand "Caddyfile-formatted" { nativeBuildInputs = [ cfg.package ]; }
+            ''
+              mkdir -p $out
+              cp --no-preserve=mode ${Caddyfile}/Caddyfile $out/Caddyfile
+              caddy fmt --overwrite $out/Caddyfile
+              ${lib.optionalString cfg.validateConfigFile ''
+                caddy adapt --adapter caddyfile --config $out/Caddyfile
+              ''}
+            '';
       in
-      "${
-        if pkgs.stdenv.buildPlatform == pkgs.stdenv.hostPlatform then Caddyfile-formatted else Caddyfile
-      }/Caddyfile";
+      "${Caddyfile-formatted}/Caddyfile";
 
   etcConfigFile = "caddy/caddy_config";
 
@@ -376,6 +379,15 @@ in
         [here](https://caddyserver.com/docs/caddyfile/concepts#environment-variables)
       '';
     };
+
+    validateConfigFile = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Enforce Caddy configuration validation during build.
+        Will not work if you provide your own configuration via `services.caddy.configFile` or use `services.caddy.settings`.
+      '';
+    };
   };
 
   # implementation
diff --git a/nixos/tests/caddy.nix b/nixos/tests/caddy.nix
index 500c9d7d94d1..18439dbac6a3 100644
--- a/nixos/tests/caddy.nix
+++ b/nixos/tests/caddy.nix
@@ -89,6 +89,16 @@ import ./make-test-python.nix (
               '';
             };
           };
+          specialisation.invalid-config-fail.configuration = {
+            services.caddy = {
+              validateConfigFile = false;
+              extraConfig = ''
+                not-a-real-directive {
+                  this-should-fail
+                }
+              '';
+            };
+          };
         };
     };
 
@@ -101,6 +111,7 @@ import ./make-test-python.nix (
         multipleHostnames = "${nodes.webserver.system.build.toplevel}/specialisation/multiple-hostnames";
         rfc42Config = "${nodes.webserver.system.build.toplevel}/specialisation/rfc42";
         withPluginsConfig = "${nodes.webserver.system.build.toplevel}/specialisation/with-plugins";
+        invalidConfigFail = "${nodes.webserver.system.build.toplevel}/specialisation/invalid-config-fail";
       in
       ''
         url = "http://localhost/example.html"
@@ -150,6 +161,11 @@ import ./make-test-python.nix (
             )
             webserver.wait_for_open_port(80)
             webserver.succeed("curl http://localhost | grep caddy")
+
+        with subtest("invalid config fails to switch to, as validation was not enforced"):
+            webserver.fail(
+                "${invalidConfigFail}/bin/switch-to-configuration test >&2"
+            )
       '';
   }
 )
