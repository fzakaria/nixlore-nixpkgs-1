From: "Lucas Chaim" <lpchaim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] traefik: also substitute environment variables in dynamic config file
Date: Fri, 05 Jan 2024 17:17:32 +0000
Message-ID: <278965.patch.4543ad09a089@nixpkgs.nixlore.dev>
In-Reply-To: <278965@nixpkgs.nixlore.dev>
References: <278965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278965/commits/4543ad09a0893130e4e866b1cb1bbc435d8f3cc0
X-GitHub-Login: lpchaim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service previously only applied the substitutions to the static config file
---
 nixos/doc/manual/release-notes/rl-2405.section.md |  4 ++++
 nixos/modules/services/web-servers/traefik.nix    | 12 +++++++++---
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index d238e92271c5..74ebfdb9ef3f 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -128,6 +128,10 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
   existing process, but will need to start that process from gdb (so it is a
   child). Or you can set `boot.kernel.sysctl."kernel.yama.ptrace_scope"` to 0.
 
+- `services.traefik` now also processes the dynamic configuration file generated from `services.traefik.dynamicConfigOptions`
+  or `services.traefik.dynamicConfigFile` with `envsubst` and the provided `services.traefik.environmentFiles`. Previously,
+  that was only done to the static configuration file.
+
 - [Nginx virtual hosts](#opt-services.nginx.virtualHosts) using `forceSSL` or
   `globalRedirect` can now have redirect codes other than 301 through
   `redirectCode`.
diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index cc2c680b3342..67943015ca07 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -53,6 +53,10 @@ let
     if cfg.environmentFiles == []
     then staticConfigFile
     else "/run/traefik/config.toml";
+  finalDynamicConfigFile = 
+    if cfg.environmentFiles == []
+    then dynamicConfigFile
+    else "/run/traefik/dynamic_config.toml";
 in {
   options.services.traefik = {
     enable = mkEnableOption (lib.mdDoc "Traefik web server");
@@ -134,7 +138,7 @@ in {
       example = [ "/run/secrets/traefik.env" ];
       description = lib.mdDoc ''
         Files to load as environment file. Environment variables from this file
-        will be substituted into the static configuration file using envsubst.
+        will be substituted into the static and dynamic configuration files using envsubst.
       '';
     };
   };
@@ -151,10 +155,12 @@ in {
       serviceConfig = {
         EnvironmentFile = cfg.environmentFiles;
         ExecStartPre = lib.optional (cfg.environmentFiles != [])
-          (pkgs.writeShellScript "pre-start" ''
+          (pkgs.writeShellScript "pre-start" (''
             umask 077
             ${pkgs.envsubst}/bin/envsubst -i "${staticConfigFile}" > "${finalStaticConfigFile}"
-          '');
+          '' + lib.optionalString (finalDynamicConfigFile != null) ''
+            ${pkgs.envsubst}/bin/envsubst -i "${dynamicConfigFile}" > "${finalDynamicConfigFile}"
+          ''));
         ExecStart = "${cfg.package}/bin/traefik --configfile=${finalStaticConfigFile}";
         Type = "simple";
         User = "traefik";
