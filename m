From: "nhnn" <nhnn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/simplesamlphp: init module
Date: Thu, 18 Apr 2024 20:06:11 +0000
Message-ID: <305132.patch.16e903fdd886@nixpkgs.nixlore.dev>
In-Reply-To: <305132@nixpkgs.nixlore.dev>
References: <305132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305132/commits/16e903fdd886a16b4fde08f7f274b36d30a66338
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-apps/simplesamlphp.nix       | 122 ++++++++++++++++++
 2 files changed, 123 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/simplesamlphp.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9fc036f9213a..8dd8883ee19f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1394,6 +1394,7 @@
   ./services/web-apps/selfoss.nix
   ./services/web-apps/shiori.nix
   ./services/web-apps/silverbullet.nix
+  ./services/web-apps/simplesamlphp.nix
   ./services/web-apps/slskd.nix
   ./services/web-apps/snipe-it.nix
   ./services/web-apps/sogo.nix
diff --git a/nixos/modules/services/web-apps/simplesamlphp.nix b/nixos/modules/services/web-apps/simplesamlphp.nix
new file mode 100644
index 000000000000..3761efbafb57
--- /dev/null
+++ b/nixos/modules/services/web-apps/simplesamlphp.nix
@@ -0,0 +1,122 @@
+{ config
+, lib
+, pkgs
+, ...
+}:
+let
+  cfg = config.services.simplesamlphp;
+
+  format = pkgs.formats.php { finalVariable = "$config"; };
+
+  phpPackage = pkgs.php.withExtensions (
+    { enabled
+    , all
+    }: with all;
+    [
+      xml
+      mbstring
+    ]
+    ++ enabled
+  );
+
+  genSSPConfigForOpts = opts: pkgs.runCommand "simplesamlphp-config" {} ''
+    mkdir $out
+    cp ${format.generate "config.php" opts.settings} $out/config.php
+    cp ${format.generate "authsources.php" opts.authSources} $out/authsources.php
+  '';
+in
+{
+  meta = {
+    maintainers = with lib.maintainers; [ nhnn ];
+  };
+
+  options.services.simplesamlphp = with lib; mkOption {
+    type = types.attrsOf (lib.types.submodule ({ config, ...}: {
+      options = {
+        package = mkPackageOption pkgs "simplesamlphp" { };
+        configureNginx = mkOption {
+          type = types.bool;
+          default = true;
+          description = "Configure nginx as a reverse proxy for SimpleSAMLphp.";
+        };
+        localDomain = mkOption {
+          type = types.str;
+          description = "The domain serving your SimpleSAMLphp instance. This option modifies only /saml";
+        };
+        settings = mkOption {
+          type = lib.types.submodule {
+            freeformType = format.type;
+            options = {
+              baseurlpath = mkOption {
+                type = types.str;
+                example = "https://filesender.example.com/saml/";
+                description = "URL where SimpleSAMLphp can be reached.";
+              };
+            };
+          };
+          default = { };
+          description = ''
+            Configuration options used by SimpleSAMLphp.
+            See [](https://simplesamlphp.org/docs/stable/simplesamlphp-install)
+            for available options.
+          '';
+        };
+
+        authSources = mkOption {
+          type = with types; format.type;
+          default = { };
+          description = ''
+            Auth sources options used by SimpleSAMLphp.
+          '';
+        };
+
+        libDir = mkOption {
+          type = types.str;
+          readOnly = true;
+          description = ''
+            Path to the SimpleSAMLphp library directory.
+          '';
+        };
+        configDir = mkOption {
+          type = types.str;
+          readOnly = true;
+          description = ''
+            Path to the SimpleSAMLphp config directory.
+          '';
+        };
+      };
+      config = {
+        libDir = "${config.package}/share/php/simplesamlphp/";
+        configDir = "${genSSPConfigForOpts config}";
+      };
+    }));
+    default = {};
+    description = "Instances of SimpleSAMLphp. <name> should refer to valid phpfpm instance.";
+  };
+
+  config = {
+    services.phpfpm.pools = lib.mapAttrs (phpfpmName: opts: {
+      phpEnv.SIMPLESAMLPHP_CONFIG_DIR = "${genSSPConfigForOpts opts}";
+    }) cfg;
+
+    services.nginx.virtualHosts = lib.mapAttrs' (phpfpmName: opts: let
+    in
+      lib.nameValuePair opts.localDomain (lib.mkIf opts.configureNginx {
+        locations."^~ /saml/" = {
+          alias = "${opts.package}/share/php/simplesamlphp/www/";
+          extraConfig = ''
+              location ~ ^(?<prefix>/saml)(?<phpfile>.+?\.php)(?<pathinfo>/.*)?$ {
+                include ${pkgs.nginx}/conf/fastcgi.conf;
+                fastcgi_split_path_info  ^(.+\.php)(/.+)$;
+                fastcgi_pass  unix:${config.services.phpfpm.pools.${phpfpmName}.socket};
+                fastcgi_intercept_errors on;
+                fastcgi_param SCRIPT_FILENAME $document_root$phpfile;
+                fastcgi_param SCRIPT_NAME /saml$phpfile;
+                fastcgi_param PATH_INFO $pathinfo if_not_empty;
+            }
+          '';
+          };
+      })
+    ) cfg;
+  };
+}
