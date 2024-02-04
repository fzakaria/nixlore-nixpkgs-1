From: =?utf-8?q?Erin=E2=80=84Yuki=E2=80=89Schlarb?= <erin-dev@ninetailed.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/dovecot: Avoid adding the `sieve_extensions`, `sieve_plugins` & `sieve_global_extensions` to the Dovecot plugin settings
Date: Sun, 04 Feb 2024 00:13:47 +0000
Message-ID: <286184.patch.9ca0f65b9e19@nixpkgs.nixlore.dev>
In-Reply-To: <286184@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184/commits/9ca0f65b9e195d589507d26892f1db991a09ed77
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting these values to empty (the default) clears the defaults which causes
Sieve script execution to become pretty useless. Also adds the ability to use
`null` with any option to force the entire option to be omitted from the
generated Dovecot configuration.
---
 nixos/modules/services/mail/dovecot.nix | 65 +++++++++++++++----------
 1 file changed, 38 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index 353dc723ca23..546361a17e01 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -3,10 +3,10 @@
 let
   inherit (lib) attrValues concatMapStringsSep concatStrings concatStringsSep
     flatten imap1 isBool isDerivation isInt isList isPath isString
-    literalExpression mapAttrsToList mkEnableOption mkIf mkOption
+    literalExpression mapAttrsToList mkEnableOption mkIf mkMerge mkOption
     mkChangedOptionModule mkRemovedOptionModule optional optionalAttrs
     optionalString singleton types mkRenamedOptionModule nameValuePair
-    mapAttrs' listToAttrs filter;
+    mapAttrs' listToAttrs filter filterAttrs;
   inherit (lib.generators) toPretty;
   inherit (lib.lists) findFirstIndex length sublist reverseList;
   inherit (lib.strings) escape match splitString;
@@ -84,7 +84,7 @@ let
   toDovecotKeyValue = indent: settings:
     concatStringsSep "\n" (mapAttrsToList (
       name: value: "${indent}${name} = ${mkDovecotValue value}"
-    ) settings);
+    ) (filterAttrs (n: v: v != null) settings));
 
   sieveScriptSettings = mapAttrs' (to: _: nameValuePair "sieve_${to}" "${stateDir}/sieve/${to}") cfg.sieve.scripts;
   imapSieveMailboxSettings = listToAttrs (flatten (imap1 (idx: el:
@@ -481,31 +481,31 @@ in
           let
             singleValueType = types.oneOf [ types.bool types.int types.str types.package ];
           in
-          types.attrsOf (types.oneOf [ singleValueType (types.listOf singleValueType) ]);
+          types.attrsOf (types.nullOr (types.either singleValueType (types.listOf singleValueType)));
         options = {
           sieve_plugins = mkOption {
-            default = [];
+            default = null;
             example = [ "sieve_extprograms" ];
             description = "Sieve plugins to load";
-            type = types.listOf types.str;
+            type = types.nullOr (types.listOf types.str);
           };
 
           sieve_extensions = mkOption {
-            default = [];
+            default = null;
             description = "Sieve extensions to enable in user scripts";
             example = [ "+notify" "+imapflags" "+vnd.dovecot.filter" ];
-            type = types.listOf types.str;
+            type = types.nullOr (types.listOf types.str);
           };
 
           sieve_global_extensions = mkOption {
-            default = [];
+            default = null;
             example = [ "+vnd.dovecot.environment" ];
             description = "Sieve extensions to enable in global scripts";
-            type = types.listOf types.str;
+            type = types.nullOr (types.listOf types.str);
           };
 
           sieve_pipe_bin_dir = mkOption {
-            default = sievePipeBinScriptDirectory;
+            default = null;
             defaultText = "Directory containing the scripts defined in {option}`services.dovecot2.sieve.pipeBins`.";
             example = "/etc/dovecot/sieve-pipe";
             description = ''
@@ -515,7 +515,7 @@ in
               recommended to add items to the
               {option}`services.dovecot2.sieve.pipeBins` list instead.
             '';
-            type = types.either types.path types.package;
+            type = types.nullOr (types.either types.path types.package);
           };
         };
       };
@@ -528,12 +528,22 @@ in
       description = ''
         Plugin settings for dovecot in general, e.g. `sieve`, `sieve_default`, etc.
 
-        Some of the other knobs of this module will influence by default the plugin settings, but you
-        can still override any plugin settings.
+        Some of the other knobs of this module will influence by default the
+        plugin settings, but you can still override any plugin settings.
+
+        If you override a plugin setting, its value is cleared and you generally
+        have to copy over the defaults set by Dovecot in addition to the values
+        you want to set. For some settings (like `sieve_extensions`) it is
+        possible to avoid copying over the default by specifying a relative
+        value (such as `[ "+notify" ]`) however.
 
-        If you override a plugin setting, its value is cleared and you have to copy over the defaults.
+        Plugin settings containing `null` are omitted from the generated
+        configuration. This can be used to force a setting to the default value
+        set by Dovecot, even its value would otherwise be set to some other
+        value by a NixOS module.
 
-        See https://doc.dovecot.org/settings/plugin/ for an incomplete list of all allowed settings.
+        See https://doc.dovecot.org/settings/plugin/ for an incomplete list of
+        all allowed settings.
       '';
     };
 
@@ -641,17 +651,18 @@ in
         perProtocol.imap.enable = [ "imap_quota" ];
       };
 
-      pluginSettings = (lib.mapAttrs (n: lib.mkDefault) (
-        sieveScriptSettings // imapSieveMailboxSettings
-      )) // {
-        sieve_global_extensions = lib.mkBefore (
-          optional (cfg.sieve.pipeBins != []) "+vnd.dovecot.pipe"
-        );
-        sieve_plugins = lib.mkBefore (
-          optional (cfg.imapsieve.mailbox != []) "sieve_imapsieve"
-          ++ optional (cfg.sieve.pipeBins != []) "sieve_extprograms"
-        );
-      };
+      pluginSettings = mkMerge [
+        sieveScriptSettings
+        imapSieveMailboxSettings
+        (mkIf (cfg.sieve.pipeBins != []) {
+          sieve_plugins = [ "sieve_extprograms" ];
+          sieve_global_extensions =  [ "+vnd.dovecot.pipe" ];
+          sieve_pipe_bin_dir = sievePipeBinScriptDirectory;
+        })
+        (mkIf (cfg.imapsieve.mailbox != []) {
+          sieve_plugins = [ "sieve_imapsieve" ];
+        })
+      ];
     };
 
     users.users = {
