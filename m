From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nginx: remove custom HTTP_ header from recommendedUwsgiSettings
Date: Sun, 06 Oct 2024 01:58:40 +0000
Message-ID: <346776.patch.2ad694fff9ed@nixpkgs.nixlore.dev>
In-Reply-To: <346776@nixpkgs.nixlore.dev>
References: <346776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346776/commits/2ad694fff9ed8ccaaca963dad229bda4f517f579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`uwsgi_pass` uses the uwsgi protocol instead of the HTTP protocol
(that's what `proxy_pass` is for). Also, the source IP is already
derived from the REMOTE_ADDR param that's specified by the uwsgi
defaults from nginx, similarily to how it's done for fcgi.

Hence, removing that since it seems not necessary (and perhaps even
wrong).
---
 nixos/modules/services/web-servers/nginx/default.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 22ee5a7a04db..f42bac4d9487 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -102,14 +102,6 @@ let
     proxy_set_header        X-Forwarded-Host $host;
     proxy_set_header        X-Forwarded-Server $host;
   '';
-  recommendedUwsgiConfig = pkgs.writeText "nginx-recommended-uwsgi_param-headers.conf" ''
-    uwsgi_param             HTTP_HOST $host;
-    uwsgi_param             HTTP_X_REAL_IP $remote_addr;
-    uwsgi_param             HTTP_X_FORWARDED_FOR $proxy_add_x_forwarded_for;
-    uwsgi_param             HTTP_X_FORWARDED_PROTO $scheme;
-    uwsgi_param             HTTP_X_FORWARDED_HOST $host;
-    uwsgi_param             HTTP_X_FORWARDED_SERVER $host;
-  '';
 
   proxyCachePathConfig = concatStringsSep "\n" (mapAttrsToList (name: proxyCachePath: ''
     proxy_cache_path ${concatStringsSep " " [
@@ -252,7 +244,6 @@ let
         uwsgi_read_timeout      ${cfg.uwsgiTimeout};
         uwsgi_param             HTTP_CONNECTION "";
         include ${cfg.package}/conf/uwsgi_params;
-        include ${recommendedUwsgiConfig};
       ''}
 
       ${optionalString (cfg.mapHashBucketSize != null) ''
@@ -477,7 +468,7 @@ let
       ${optionalString (config.return != null) "return ${toString config.return};"}
       ${config.extraConfig}
       ${optionalString (config.proxyPass != null && config.recommendedProxySettings) "include ${recommendedProxyConfig};"}
-      ${optionalString (config.uwsgiPass != null && config.recommendedUwsgiSettings) "include ${cfg.package}/conf/uwsgi_params; include ${recommendedUwsgiConfig};"}
+      ${optionalString (config.uwsgiPass != null && config.recommendedUwsgiSettings) "include ${cfg.package}/conf/uwsgi_params;"}
       ${mkBasicAuth "sublocation" config}
     }
   '') (sortProperties (mapAttrsToList (k: v: v // { location = k; }) locations)));
