From: "Harsh Shandilya" <me@msfjarvis.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy: add environmentFile option
Date: Sat, 20 Jul 2024 19:55:35 +0000
Message-ID: <328733.patch.405f45475299@nixpkgs.nixlore.dev>
In-Reply-To: <328733@nixpkgs.nixlore.dev>
References: <328733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328733/commits/405f45475299060a2b455688f14c7ce9e97384ff
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/caddy/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
index 064a0c71b586..e3e1c0290c94 100644
--- a/nixos/modules/services/web-servers/caddy/default.nix
+++ b/nixos/modules/services/web-servers/caddy/default.nix
@@ -96,6 +96,15 @@ in
 
     package = mkPackageOption pkgs "caddy" { };
 
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/root/caddy-secrets.env";
+      description = ''
+        Environment file to inject e.g. secrets into the configuration.
+      '';
+    };
+
     dataDir = mkOption {
       type = types.path;
       default = "/var/lib/caddy";
@@ -366,6 +375,7 @@ in
         ExecStart = [ "" ''${cfg.package}/bin/caddy run ${runOptions} ${optionalString cfg.resume "--resume"}'' ];
         # Validating the configuration before applying it ensures we’ll get a proper error that will be reported when switching to the configuration
         ExecReload = [ "" ] ++ lib.optional cfg.enableReload "${lib.getExe cfg.package} reload ${runOptions} --force";
+        EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
         User = cfg.user;
         Group = cfg.group;
         ReadWritePaths = [ cfg.dataDir ];
