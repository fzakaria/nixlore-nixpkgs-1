From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests/nextcloud: add test for webserver
Date: Sun, 23 Feb 2025 17:33:26 +0000
Message-ID: <384565.patch.8dca898a9971@nixpkgs.nixlore.dev>
In-Reply-To: <384565@nixpkgs.nixlore.dev>
References: <384565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384565/commits/8dca898a997100ed873b38d482fe9f631c0c740e
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nextcloud/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
index 568440150b23..672acd4a22a7 100644
--- a/nixos/tests/nextcloud/default.nix
+++ b/nixos/tests/nextcloud/default.nix
@@ -84,20 +84,21 @@ let
     '';
   };
 
-  genTests = version:
+  genTests = version: webserver:
     let
       testBase.imports = [
         baseModule
         {
           nodes.nextcloud = { pkgs, ... }: {
             services.nextcloud.package = pkgs.${"nextcloud${toString version}"};
+            services.nextcloud.webserver = webserver;
           };
         }
       ];
 
       callNextcloudTest = path:
         let
-          name = "${removeSuffix ".nix" (baseNameOf path)}${toString version}";
+          name = "${removeSuffix ".nix" (baseNameOf path)}-${webserver}-${toString version}";
         in nameValuePair name (import path {
           inherit system pkgs testBase;
           name = "nextcloud-${name}";
@@ -110,4 +111,10 @@ let
       ./with-objectstore.nix
     ];
 in
-listToAttrs (concatMap genTests [ 29 30 ])
+listToAttrs (concatMap
+  (version: concatMap
+    (webserver: genTests version webserver)
+    [ "nginx" "caddy" ]
+  )
+  [ 29 30 ]
+)
