From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] netbird: refactor module
Date: Wed, 06 Nov 2024 14:56:18 +0000
Message-ID: <354032.patch.541668348e77@nixpkgs.nixlore.dev>
In-Reply-To: <354032@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032/commits/541668348e7766f8411cfa48973b6313d1a1d22e
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/netbird/server.nix    | 51 ++++++++++---------
 pkgs/by-name/ne/netbird/package.nix           |  3 +-
 2 files changed, 29 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/services/networking/netbird/server.nix b/nixos/modules/services/networking/netbird/server.nix
index 78498102a452..7aee4b2e14c2 100644
--- a/nixos/modules/services/networking/netbird/server.nix
+++ b/nixos/modules/services/networking/netbird/server.nix
@@ -7,6 +7,7 @@ let
     mkIf
     mkOption
     optionalAttrs
+    mkMerge
     ;
 
   inherit (lib.types) str;
@@ -49,30 +50,32 @@ in
         managementServer = "https://${cfg.domain}";
       };
 
-      management = {
-        domain = mkDefault cfg.domain;
-        enable = mkDefault cfg.enable;
-        enableNginx = mkDefault cfg.enableNginx;
-      }
-      // (optionalAttrs cfg.coturn.enable rec {
-        turnDomain = cfg.domain;
-        turnPort = config.services.coturn.tls-listening-port;
-        # We cannot merge a list of attrsets so we have to redefine the whole list
-        settings = {
-          TURNConfig.Turns = mkDefault [
-            {
-              Proto = "udp";
-              URI = "turn:${turnDomain}:${builtins.toString turnPort}";
-              Username = "netbird";
-              Password =
-                if (cfg.coturn.password != null) then
-                  cfg.coturn.password
-                else
-                  { _secret = cfg.coturn.passwordFile; };
-            }
-          ];
-        };
-      });
+      management = mkMerge [
+        {
+          domain = mkDefault cfg.domain;
+          enable = mkDefault cfg.enable;
+          enableNginx = mkDefault cfg.enableNginx;
+        }
+        (mkIf cfg.coturn.enable rec {
+          turnDomain = cfg.domain;
+          turnPort = config.services.coturn.tls-listening-port;
+          # We cannot merge a list of attrsets so we have to redefine the whole list
+          settings = {
+            TURNConfig.Turns = mkDefault [
+              {
+                Proto = "udp";
+                URI = "turn:${turnDomain}:${builtins.toString turnPort}";
+                Username = "netbird";
+                Password =
+                  if (cfg.coturn.password != null) then
+                    cfg.coturn.password
+                  else
+                    { _secret = cfg.coturn.passwordFile; };
+              }
+            ];
+          };
+        })
+      ];
 
       signal = {
         domain = mkDefault cfg.domain;
diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
index 0d87b4816c6f..ee8e858fc7dd 100644
--- a/pkgs/by-name/ne/netbird/package.nix
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -166,7 +166,8 @@ buildGoModule (finalAttrs: {
       nazarewk
       saturn745
       loc
+      patrickdag
     ];
-    mainProgram = component.binaryName;
+     mainProgram = component.binaryName;
   };
 })
