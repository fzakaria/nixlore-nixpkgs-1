From: "Martin Messer" <martin.messer@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] elasticsearch module: add elastic8 compatibility and enhance postStart check for server availability
Date: Fri, 05 Jul 2024 11:14:38 +0000
Message-ID: <324787.patch.3ec33e747361@nixpkgs.nixlore.dev>
In-Reply-To: <324787@nixpkgs.nixlore.dev>
References: <324787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324787/commits/3ec33e747361871492dc366a4d9c96332800289a
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/search/elasticsearch.nix | 31 ++++++++++++++++---
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
index db19e47493a6..e3d2499c18df 100644
--- a/nixos/modules/services/search/elasticsearch.nix
+++ b/nixos/modules/services/search/elasticsearch.nix
@@ -5,7 +5,7 @@ with lib;
 let
   cfg = config.services.elasticsearch;
 
-  es7 = builtins.compareVersions cfg.package.version "7" >= 0;
+  es7 = builtins.compareVersions cfg.package.version "7" >= 0 && builtins.compareVersions cfg.package.version "8" < 0;
 
   esConfig = ''
     network.host: ${cfg.listenAddress}
@@ -211,10 +211,31 @@ in
         if [ "$(id -u)" = 0 ]; then chown -R elasticsearch:elasticsearch ${cfg.dataDir}; fi
       '';
       postStart = ''
-        # Make sure elasticsearch is up and running before dependents
-        # are started
-        while ! ${pkgs.curl}/bin/curl -sS -f http://${cfg.listenAddress}:${toString cfg.port} 2>/dev/null; do
-          sleep 1
+        # In elastic 8 we can't just  curl the api, because we might have no access to the instance, because security is enabled.
+        # We check whether we get a success http status code or an empty return from the server or an unauthorized access http status code.
+        while true; do
+          case "$(${pkgs.curl}/bin/curl -sS -f http://${cfg.listenAddress}:${toString cfg.port} -o /dev/null -w "%{exitcode},%{http_code}" 2> /dev/null)" in
+            0,* )
+              # Successful connected
+              break
+              ;;
+            22,401 )
+              # The connection was established, but we are not allowed to get an answer
+              # due to missing creadentials -> the service is running, but we cant obtain the requested page
+              # most likely if security is enabled, but xpack..security.http.ssl is disabled (ssl is provided by an
+              # other service)
+              break
+              ;;
+            52,* )
+              # empty response from server (see man curl for details)
+              # An empty response means, that an http request is sent to an https endpoint, and the server
+              # has dropped the request -> successful, because the service is available
+              break
+              ;;
+            *)
+              sleep 1
+              ;;
+          esac
         done
       '';
     };
