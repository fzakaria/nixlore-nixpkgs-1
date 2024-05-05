From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nginx: move sendfile to virtualHost to allow it easily be disabled when http2 is enabled
Date: Sun, 05 May 2024 22:08:17 +0000
Message-ID: <309392.patch.91fca5ef1568@nixpkgs.nixlore.dev>
In-Reply-To: <309392@nixpkgs.nixlore.dev>
References: <309392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309392/commits/91fca5ef1568dafe40293d7ebcf9e46c5c5d4ca0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise we would run into regressions when enabling kTLS
https://mailman.nginx.org/pipermail/nginx-devel/2021-December/014601.html
https://mailman.nginx.org/pipermail/nginx-devel/2021-December/014603.html
---
 nixos/modules/services/web-servers/nginx/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 08fab09e1e55..8d45892ffb3d 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -170,7 +170,6 @@ let
 
       ${optionalString cfg.recommendedOptimisation ''
         # optimisation
-        sendfile on;
         tcp_nopush on;
         tcp_nodelay on;
         keepalive_timeout 65;
@@ -373,11 +372,16 @@ let
           ''}
         '';
 
+        # sendfile works well with kTLS/SSL_sendfile() from openssl but not with http2
+        # https://mailman.nginx.org/pipermail/nginx-devel/2021-December/014601.html
+        # https://mailman.nginx.org/pipermail/nginx-devel/2021-December/014603.html
+        sendfile = lib.optionalString (cfg.recommendedOptimisation && !(hasSSL && vhost.http2)) "sendfile on;";
+
       in ''
         ${optionalString vhost.forceSSL ''
           server {
             ${concatMapStringsSep "\n" listenString redirectListen}
-
+            ${sendfile}
             server_name ${vhost.serverName} ${concatStringsSep " " vhost.serverAliases};
 
             location / {
