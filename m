From: "Matt Christ" <matt@christ.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/freshrss: easier nginx vhost configuration
Date: Mon, 14 Oct 2024 23:18:50 +0000
Message-ID: <348643.patch.80c6a3436a42@nixpkgs.nixlore.dev>
In-Reply-To: <348643@nixpkgs.nixlore.dev>
References: <348643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348643/commits/80c6a3436a4286aafe7c0b65b1a61889d63168a3
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch simplifies configuring the nginx virtualHost used by
freshrss, by exposing a new services.freshrss.nginx.virtualHost
option.

Additionally, the services.freshrss.virtualHost option is renamed to
services.freshrss.hostname and virtualHost deprecated to avoid
confusion with the new nginx.virtualHost option and to make this
module more consistent with other modules that provide a
nginx.virtualHost option.
---
 nixos/modules/services/web-apps/freshrss.nix | 89 ++++++++++++++------
 nixos/tests/all-tests.nix                    |  1 +
 nixos/tests/freshrss-nginx.nix               | 33 ++++++++
 pkgs/servers/web-apps/freshrss/default.nix   |  2 +-
 4 files changed, 98 insertions(+), 27 deletions(-)
 create mode 100644 nixos/tests/freshrss-nginx.nix

diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
index 9a6556676597..c04e7f33c80d 100644
--- a/nixos/modules/services/web-apps/freshrss.nix
+++ b/nixos/modules/services/web-apps/freshrss.nix
@@ -130,16 +130,40 @@ in
       example = "/mnt/freshrss";
     };
 
-    virtualHost = mkOption {
+    nginx.virtualHost = mkOption {
+      type = types.submodule (import ../web-servers/nginx/vhost-options.nix);
+      example = literalExpression ''
+        {
+          forceSSL = true;
+          sslCertificateKey = "/etc/ssl/freshrss.key";
+          sslCertificate = "/etc/ssl/freshrss.crt";
+        }
+      '';
+      default = { };
+      description = ''
+        Nginx configuration can be done by adapting `services.nginx.virtualHosts.<name>`.
+        See [](#opt-services.nginx.virtualHosts) for further information.
+      '';
+    };
+
+    hostname = mkOption {
       type = types.nullOr types.str;
       default = "freshrss";
       description = ''
         Name of the nginx virtualhost to use and setup. If null, do not setup any virtualhost.
-        You may need to configure the virtualhost further through services.nginx.virtualHosts.<virtualhost>,
+        You may need to configure the virtualhost further through [](#opt-services.freshrss.nginx.virtualHost),
         for example to enable SSL.
       '';
     };
 
+    virtualHost = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        Deprecated: use services.freshrss.hostname instead.
+      '';
+    };
+
     pool = mkOption {
       type = types.str;
       default = poolName;
@@ -206,33 +230,46 @@ in
           '';
         }
       ];
+      warnings = flatten [
+        (optional (cfg.virtualHost != null) ''
+          The option services.freshrss.virtualHost is deprecated, please use
+          services.freshrss.hostname instead.
+        '')
+      ];
       # Set up a Nginx virtual host.
-      services.nginx = mkIf (cfg.virtualHost != null) {
-        enable = true;
-        virtualHosts.${cfg.virtualHost} = {
-          root = "${cfg.package}/p";
-
-          # php files handling
-          # this regex is mandatory because of the API
-          locations."~ ^.+?\.php(/.*)?$".extraConfig = ''
-            fastcgi_pass unix:${config.services.phpfpm.pools.${cfg.pool}.socket};
-            fastcgi_split_path_info ^(.+\.php)(/.*)$;
-            # By default, the variable PATH_INFO is not set under PHP-FPM
-            # But FreshRSS API greader.php need it. If you have a “Bad Request” error, double check this var!
-            # NOTE: the separate $path_info variable is required. For more details, see:
-            # https://trac.nginx.org/nginx/ticket/321
-            set $path_info $fastcgi_path_info;
-            fastcgi_param PATH_INFO $path_info;
-            include ${pkgs.nginx}/conf/fastcgi_params;
-            include ${pkgs.nginx}/conf/fastcgi.conf;
-          '';
+      services.nginx =
+        let
+          hostname = if cfg.hostname != null then cfg.hostname else cfg.virtualHost;
+        in
+        mkIf (hostname != null) {
+          enable = true;
+          virtualHosts.${hostname} = mkMerge [
+            {
+              root = mkForce "${cfg.package}/p";
 
-          locations."/" = {
-            tryFiles = "$uri $uri/ index.php";
-            index = "index.php index.html index.htm";
-          };
+              # php files handling
+              # this regex is mandatory because of the API
+              locations."~ ^.+?\.php(/.*)?$".extraConfig = ''
+                fastcgi_pass unix:${config.services.phpfpm.pools.${cfg.pool}.socket};
+                fastcgi_split_path_info ^(.+\.php)(/.*)$;
+                # By default, the variable PATH_INFO is not set under PHP-FPM
+                # But FreshRSS API greader.php need it. If you have a “Bad Request” error, double check this var!
+                # NOTE: the separate $path_info variable is required. For more details, see:
+                # https://trac.nginx.org/nginx/ticket/321
+                set $path_info $fastcgi_path_info;
+                fastcgi_param PATH_INFO $path_info;
+                include ${pkgs.nginx}/conf/fastcgi_params;
+                include ${pkgs.nginx}/conf/fastcgi.conf;
+              '';
+
+              locations."/" = {
+                tryFiles = "$uri $uri/ index.php";
+                index = "index.php index.html index.htm";
+              };
+            }
+            cfg.nginx.virtualHost
+          ];
         };
-      };
 
       # Set up phpfpm pool
       services.phpfpm.pools = mkIf (cfg.pool == poolName) {
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8ddcc779ea90..23b9712cdfc3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -359,6 +359,7 @@ in {
   freshrss-pgsql = handleTest ./freshrss-pgsql.nix {};
   freshrss-http-auth = handleTest ./freshrss-http-auth.nix {};
   freshrss-none-auth = handleTest ./freshrss-none-auth.nix {};
+  freshrss-nginx = handleTest ./freshrss-nginx.nix {};
   frigate = handleTest ./frigate.nix {};
   frp = handleTest ./frp.nix {};
   frr = handleTest ./frr.nix {};
diff --git a/nixos/tests/freshrss-nginx.nix b/nixos/tests/freshrss-nginx.nix
new file mode 100644
index 000000000000..682c38ef4c19
--- /dev/null
+++ b/nixos/tests/freshrss-nginx.nix
@@ -0,0 +1,33 @@
+import ./make-test-python.nix (
+  { lib, pkgs, ... }:
+  {
+    name = "freshrss";
+    meta.maintainers = with lib.maintainers; [ mattchrist ];
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        services.freshrss = {
+          enable = true;
+          baseUrl = "http://localhost";
+          passwordFile = pkgs.writeText "password" "secret";
+          dataDir = "/srv/freshrss";
+          nginx.virtualHost = {
+            listen = [
+              {
+                addr = "127.0.0.1";
+                port = 8081;
+              }
+            ];
+          };
+        };
+      };
+
+    testScript = ''
+      machine.wait_for_unit("multi-user.target")
+      machine.wait_for_open_port(8081)
+      response = machine.succeed("curl -vvv -s -H 'Host: freshrss' http://127.0.0.1:8081/i/")
+      assert '<title>Login · FreshRSS</title>' in response, "Login page didn't load successfully"
+    '';
+  }
+)
diff --git a/pkgs/servers/web-apps/freshrss/default.nix b/pkgs/servers/web-apps/freshrss/default.nix
index c018b0c505a9..f86e852e8b60 100644
--- a/pkgs/servers/web-apps/freshrss/default.nix
+++ b/pkgs/servers/web-apps/freshrss/default.nix
@@ -41,7 +41,7 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   passthru.tests = {
-    inherit (nixosTests) freshrss-sqlite freshrss-pgsql freshrss-http-auth freshrss-none-auth freshrss-extensions;
+    inherit (nixosTests) freshrss-sqlite freshrss-pgsql freshrss-http-auth freshrss-none-auth freshrss-extensions freshrss-nginx;
   };
 
   meta = with lib; {
