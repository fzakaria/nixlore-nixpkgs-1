From: "Mike Kusold" <kusold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/thelounge: Allow loading configuration values from Environment Variables
Date: Fri, 11 Jul 2025 05:54:00 +0000
Message-ID: <424230.patch.dae485742e83@nixpkgs.nixlore.dev>
In-Reply-To: <424230@nixpkgs.nixlore.dev>
References: <424230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424230/commits/dae485742e834b3ee40697bfa43c3eb83d59de28
X-GitHub-Login: kusold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This expands The Lounge's config.js to parse `$${MY_ENV_VAR}` as `process.env.MY_ENV_VAR`. This is especially handy if you need to set the ldap bind user's `rootPassword`.
---
 .../modules/services/networking/thelounge.nix | 42 ++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
index a8104c2e1b88..3dee77804ac6 100644
--- a/nixos/modules/services/networking/thelounge.nix
+++ b/nixos/modules/services/networking/thelounge.nix
@@ -11,7 +11,35 @@ let
   cfg = config.services.thelounge;
   dataDir = "/var/lib/thelounge";
   configJsData =
-    "module.exports = " + builtins.toJSON ({ inherit (cfg) public port; } // cfg.extraConfig);
+    let
+      configObj = {
+        inherit (cfg) public port;
+      } // cfg.extraConfig;
+    in
+    ''
+      module.exports = (() => {
+        const config = ${builtins.toJSON configObj};
+
+        // Helper function to process environment variable references
+        const processEnvVars = (obj) => {
+          if (typeof obj !== 'object' || obj === null) return obj;
+
+          Object.keys(obj).forEach(key => {
+            if (typeof obj[key] === 'string') {
+              // Replace $${VARIABLE_NAME} with the environment variable value
+              obj[key] = obj[key].replace(/\$\$\{([A-Za-z0-9_]+)\}/g, (match, envVar) => {
+                return process.env[envVar] || "";
+              });
+            } else if (typeof obj[key] === 'object' && obj[key] !== null) {
+              processEnvVars(obj[key]);
+            }
+          });
+          return obj;
+        };
+
+        return processEnvVars(config);
+      })();
+    '';
   pluginManifest = {
     dependencies = builtins.listToAttrs (
       builtins.map (pkg: {
@@ -85,9 +113,20 @@ in
         The options defined here will be merged to the default configuration file.
         Note: In case of duplicate configuration, options from {option}`extraConfig` have priority.
 
+        You can read Environment Variables from your config by using `$${MY_ENV_VAR}`.
+
         Documentation: <https://thelounge.chat/docs/server/configuration>
       '';
     };
+    envFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/etc/thelounge/env";
+      description = ''
+        Path to file containing environment variables for The Lounge.
+        Useful for sensitive configuration like LDAP passwords.
+      '';
+    };
 
     plugins = mkOption {
       default = [ ];
@@ -118,6 +157,7 @@ in
         User = "thelounge";
         StateDirectory = baseNameOf dataDir;
         ExecStart = "${getExe cfg.package} start";
+        EnvironmentFile = mkIf (cfg.envFile != null) cfg.envFile;
       };
     };
 
