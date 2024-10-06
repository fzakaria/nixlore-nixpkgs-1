From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] nixos/tests/searx: drop dummy wolframalpha api key
Date: Sun, 06 Oct 2024 02:01:27 +0000
Message-ID: <346777.patch.a4c2474f619c@nixpkgs.nixlore.dev>
In-Reply-To: <346777@nixpkgs.nixlore.dev>
References: <346777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346777/commits/a4c2474f619c28e4cab7974958f7ce24a7e715e5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/searx.nix | 49 ++++++++++++++++++-------------------------
 1 file changed, 20 insertions(+), 29 deletions(-)

diff --git a/nixos/tests/searx.nix b/nixos/tests/searx.nix
index 69dd5b1b37f1..6cbc878df2c8 100644
--- a/nixos/tests/searx.nix
+++ b/nixos/tests/searx.nix
@@ -10,39 +10,31 @@
   };
 
   # basic setup: searx running the built-in webserver
-  nodes.base =
-    { ... }:
-    {
-      services.searx = {
-        enable = true;
-        environmentFile = pkgs.writeText "secrets" ''
-          WOLFRAM_API_KEY  = sometoken
-          SEARX_SECRET_KEY = somesecret
-        '';
+  nodes.base = {
+    services.searx = {
+      enable = true;
+      environmentFile = pkgs.writeText "secrets" ''
+        SEARX_SECRET_KEY = somesecret
+      '';
 
-        settings = {
-          engines = [
-            {
-              name = "wolframalpha";
-              api_key = "@WOLFRAM_API_KEY@";
-              engine = "wolframalpha_api";
-            }
-            {
-              name = "startpage";
-              shortcut = "start";
-            }
-          ];
-          plugins = { };
-          server = {
-            port = "8080";
-            bind_address = "0.0.0.0";
-            secret_key = "@SEARX_SECRET_KEY@";
-          };
+      settings = {
+        engines = [
+          {
+            name = "startpage";
+            shortcut = "start";
+          }
+        ];
+        plugins = { };
+        server = {
+          port = "8080";
+          bind_address = "0.0.0.0";
+          secret_key = "@SEARX_SECRET_KEY@";
         };
       };
-
     };
 
+  };
+
   # fancy setup: run in uWSGI and use nginx as proxy
   nodes.fancy =
     { config, lib, ... }:
@@ -87,7 +79,6 @@
 
     with subtest("Environment variables have been substituted"):
         base.succeed("grep -q somesecret /run/searx/settings.yml")
-        base.succeed("grep -q sometoken /run/searx/settings.yml")
         base.copy_from_vm("/run/searx/settings.yml")
 
     with subtest("Basic setup is working"):
