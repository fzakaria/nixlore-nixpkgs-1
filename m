From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/healthchecks: add settingsFile option
Date: Fri, 24 May 2024 09:18:19 +0000
Message-ID: <314173.rc1613159749@nixpkgs.nixlore.dev>
In-Reply-To: <314173.rc1612994633@nixpkgs.nixlore.dev>
References: <314173@nixpkgs.nixlore.dev> <314173.rc1612994633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314173#discussion_r1613159749
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -120,11 +132,6 @@ in
>              apply = lib.concatStringsSep ",";
>            };
>  
> -          SECRET_KEY_FILE = mkOption {

you can use `types.nullOr types.path` there and `types.attrsOf (types.nullOr types.str)` for the submodule instead, and filter nulls out where `environment` variable is set in let block in line 14.

this is how I would do
diff
```diff
diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
index 37d1a24f7eb6..c05bee04ac2a 100644
--- a/nixos/modules/services/web-apps/healthchecks.nix
+++ b/nixos/modules/services/web-apps/healthchecks.nix
@@ -11,7 +11,7 @@ let
   environment = {
     PYTHONPATH = pkg.pythonPath;
     STATIC_ROOT = cfg.dataDir + "/static";
-  } // cfg.settings;
+  } // lib.filterAttrs (_: v: !builtins.isNull v) cfg.settings;
 
   environmentFile = pkgs.writeText "healthchecks-environment" (lib.generators.toKeyValue { } environment);
 
@@ -120,7 +120,7 @@ in
         If the same variable is set in both `settings` and `settingsFile` the value from `settingsFile` has priority.
       '';
       type = types.submodule (settings: {
-        freeformType = types.attrsOf types.str;
+        freeformType = types.attrsOf (types.nullOr types.str);
         options = {
           ALLOWED_HOSTS = lib.mkOption {
             type = types.listOf types.str;
@@ -129,6 +129,12 @@ in
             apply = lib.concatStringsSep ",";
           };
 
+          SECRET_KEY_FILE = mkOption {
+            type = types.nullOr types.path;
+            description = "Path to a file containing the secret key.";
+            default = null;
+          };
+
           DEBUG = mkOption {
             type = types.bool;
             default = false;
```
