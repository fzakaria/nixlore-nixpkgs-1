From: "Daniel Coonce" <1077480+coonce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nagios: use correct CGI cfg when web enabled
Date: Tue, 16 Jan 2024 02:29:44 +0000
Message-ID: <281255.patch.9c2682dfe856@nixpkgs.nixlore.dev>
In-Reply-To: <281255@nixpkgs.nixlore.dev>
References: <281255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281255/commits/9c2682dfe85680ce1fc493ba9a6221cd3ad0d068
X-GitHub-Login: coonce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix issue where main_config_file is set to null in nagios.cgi.conf if
enableWebInterface = true and mainConfigFile is auto-generated. Also,
enable php since the web root of nagios uses index.php.
---
 nixos/modules/services/monitoring/nagios.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/monitoring/nagios.nix b/nixos/modules/services/monitoring/nagios.nix
index 07134b58b90e..8f9784bf24c6 100644
--- a/nixos/modules/services/monitoring/nagios.nix
+++ b/nixos/modules/services/monitoring/nagios.nix
@@ -57,7 +57,7 @@ let
   # Plain configuration for the Nagios web-interface with no
   # authentication.
   nagiosCGICfgFile = pkgs.writeText "nagios.cgi.conf" ''
-    main_config_file=${cfg.mainConfigFile}
+    main_config_file=${nagiosCfgFile}
     use_authentication=0
     url_html_path=${urlPath}
   '';
@@ -76,6 +76,7 @@ let
     <Directory "${pkgs.nagios}/share">
       Options None
       Require all granted
+      DirectoryIndex index.html index.php
     </Directory>
   '';
 
@@ -214,11 +215,14 @@ in
       };
     };
 
-    services.httpd.virtualHosts = lib.optionalAttrs cfg.enableWebInterface {
-      ${cfg.virtualHost.hostName} = lib.mkMerge [
-        cfg.virtualHost
-        { extraConfig = extraHttpdConfig; }
-      ];
+    services.httpd = lib.optionalAttrs cfg.enableWebInterface {
+      enablePHP = true;
+      virtualHosts = {
+        ${cfg.virtualHost.hostName} = lib.mkMerge [
+          cfg.virtualHost
+          { extraConfig = extraHttpdConfig; }
+        ];
+      };
     };
   };
 }
