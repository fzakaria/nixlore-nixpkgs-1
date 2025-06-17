From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: add support for environment variables
Date: Tue, 17 Jun 2025 08:34:40 +0000
Message-ID: <417467.r2934693360@nixpkgs.nixlore.dev>
In-Reply-To: <417467@nixpkgs.nixlore.dev>
References: <417467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417467#pullrequestreview-2934693360
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

GitHub doesn't let me suggest that with the suggest changes feature, so I will send it as a patch.

How about this? I think this is a bit cleaner.

Also, please don't request ofborg to test renovate, it will do that automatically :)

```patch
diff --git a/nixos/modules/services/misc/renovate.nix b/nixos/modules/services/misc/renovate.nix
index 3b899dbf29..5539f17db4 100644
--- a/nixos/modules/services/misc/renovate.nix
+++ b/nixos/modules/services/misc/renovate.nix
@@ -62,7 +62,15 @@
       default = { };
     };
     environment = mkOption {
-      type = with types; attrsOf (either str int);
+      type =
+        with types;
+        attrsOf (
+          nullOr (oneOf [
+            str
+            path
+            package
+          ])
+        );
       description = ''
         Extra environment variables to export to the Renovate process
         from the systemd unit configuration.
@@ -102,9 +110,15 @@
   };
 
   config = mkIf cfg.enable {
-    services.renovate.settings = {
-      cacheDir = "/var/cache/renovate";
-      baseDir = "/var/lib/renovate";
+    services.renovate = {
+      settings = {
+        cacheDir = "/var/cache/renovate";
+        baseDir = "/var/lib/renovate";
+      };
+      environment = {
+        RENOVATE_CONFIG_FILE = generateConfig "renovate-config.json" cfg.settings;
+        HOME = "/var/lib/renovate";
+      };
     };
 
     systemd.services.renovate = {
@@ -116,6 +130,7 @@
         config.systemd.package
         pkgs.git
       ] ++ cfg.runtimePackages;
+      inherit (cfg) environment;
 
       serviceConfig = {
         User = "renovate";
@@ -160,14 +175,6 @@
         )}
         exec ${lib.escapeShellArg (lib.getExe cfg.package)}
       '';
-
-      environment = lib.mkMerge [
-        cfg.environment
-        {
-          RENOVATE_CONFIG_FILE = generateConfig "renovate-config.json" cfg.settings;
-          HOME = "/var/lib/renovate";
-        }
-      ];
     };
   };
 }
```
