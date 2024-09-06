From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: add plainRedirectExtraConfig
Date: Fri, 06 Sep 2024 19:08:31 +0000
Message-ID: <340170.patch.7e58bfdf3819@nixpkgs.nixlore.dev>
In-Reply-To: <340170@nixpkgs.nixlore.dev>
References: <340170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340170/commits/7e58bfdf3819241915fc57f653f4d648e744823a
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a plainRedirectExtraConfig option to add lines verbatim to the
server block that is added when forceSSL is enabled.
---
 .../services/web-servers/nginx/default.nix    |  2 ++
 .../web-servers/nginx/vhost-options.nix       | 22 +++++++++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 553f1f1148a5..5a0cd0dec440 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -458,6 +458,8 @@ let
               return ${toString vhost.redirectCode} https://$host$request_uri;
             }
             ${acmeLocation}
+
+            ${vhost.plainRedirectExtraConfig}
           }
         ''}
 
diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index ac30a88c860f..6e5bbf3bbeae 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -320,6 +320,28 @@ with lib;
       '';
     };
 
+    plainRedirectExtraConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        These lines go to the end of the vhost that added when `forceSSL`
+        is enabled verbatim. This is the vhost that redirects all plain HTTP
+        traffic to HTTPS. For example, this option can be used to configure
+        configure logging for individual sites like so:
+        ```nix
+        forceSSL = true;
+        extraConfig = '''
+          error_log /var/log/nginx/example.com_error.log;
+          access_log /var/log/nginx/example.com_access.log;
+        ''';
+        plainRedirectExtraConfig = '''
+          error_log /var/log/nginx/example.com_error.log;
+          access_log /var/log/nginx/example.com_access.log;
+        ''';
+        ```
+      '';
+    };
+
     globalRedirect = mkOption {
       type = types.nullOr types.str;
       default = null;
