From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] nixos/environment: remove `with lib;`
Date: Sun, 18 Aug 2024 13:15:30 +0000
Message-ID: <335603.patch.21d7a61b1ad0@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/21d7a61b1ad02a75f382486f64d5a06562626eff
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/system-environment.nix | 25 +++++++++------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/config/system-environment.nix b/nixos/modules/config/system-environment.nix
index 3fd4ac730ab9..ef49701fb492 100644
--- a/nixos/modules/config/system-environment.nix
+++ b/nixos/modules/config/system-environment.nix
@@ -1,9 +1,6 @@
 # This module defines a system-wide environment that will be
 # initialised by pam_env (that is, not only in shells).
 { config, lib, options, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.environment;
@@ -14,7 +11,7 @@ in
 
   options = {
 
-    environment.sessionVariables = mkOption {
+    environment.sessionVariables = lib.mkOption {
       default = {};
       description = ''
         A set of environment variables used in the global environment.
@@ -35,8 +32,8 @@ in
       inherit (options.environment.variables) type apply;
     };
 
-    environment.profileRelativeSessionVariables = mkOption {
-      type = types.attrsOf (types.listOf types.str);
+    environment.profileRelativeSessionVariables = lib.mkOption {
+      type = lib.types.attrsOf (lib.types.listOf lib.types.str);
       example = { PATH = [ "/bin" ]; MANPATH = [ "/man" "/share/man" ]; };
       description = ''
         Attribute set of environment variable used in the global
@@ -63,8 +60,8 @@ in
   config = {
     environment.etc."pam/environment".text = let
       suffixedVariables =
-        flip mapAttrs cfg.profileRelativeSessionVariables (envVar: suffixes:
-          flip concatMap cfg.profiles (profile:
+        lib.flip lib.mapAttrs cfg.profileRelativeSessionVariables (envVar: suffixes:
+          lib.flip lib.concatMap cfg.profiles (profile:
             map (suffix: "${profile}${suffix}") suffixes
           )
         );
@@ -72,15 +69,15 @@ in
       # We're trying to use the same syntax for PAM variables and env variables.
       # That means we need to map the env variables that people might use to their
       # equivalent PAM variable.
-      replaceEnvVars = replaceStrings ["$HOME" "$USER"] ["@{HOME}" "@{PAM_USER}"];
+      replaceEnvVars = lib.replaceStrings ["$HOME" "$USER"] ["@{HOME}" "@{PAM_USER}"];
 
       pamVariable = n: v:
-        ''${n}   DEFAULT="${concatStringsSep ":" (map replaceEnvVars (toList v))}"'';
+        ''${n}   DEFAULT="${lib.concatStringsSep ":" (map replaceEnvVars (lib.toList v))}"'';
 
       pamVariables =
-        concatStringsSep "\n"
-        (mapAttrsToList pamVariable
-        (zipAttrsWith (n: concatLists)
+        lib.concatStringsSep "\n"
+        (lib.mapAttrsToList pamVariable
+        (lib.zipAttrsWith (n: lib.concatLists)
           [
             # Make sure security wrappers are prioritized without polluting
             # shell environments with an extra entry. Sessions which depend on
@@ -89,7 +86,7 @@ in
             # environment from a shell.
             { PATH = [ config.security.wrapperDir ]; }
 
-            (mapAttrs (n: toList) cfg.sessionVariables)
+            (lib.mapAttrs (n: lib.toList) cfg.sessionVariables)
             suffixedVariables
           ]));
     in ''
