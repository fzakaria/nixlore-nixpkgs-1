From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gamemode: use listsAsDuplicateKeys for settings
Date: Mon, 30 Sep 2024 23:24:45 +0000
Message-ID: <345121.c2384400645@nixpkgs.nixlore.dev>
In-Reply-To: <345121@nixpkgs.nixlore.dev>
References: <345121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345121#issuecomment-2384400645
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, if there was an option for inis to just disable merging non-lists as a list, I think that would work. If the user manually makes something that's not supposed to be set multiple times into a list, then that's their fault. I think this patch would work; I can include it into this PR (along with some tests) if desired.
```diff
diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index c99144d93519..a4cb572cd958 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -106,78 +106,87 @@ rec {
   # the ini formats share a lot of code
   inherit (
     let
       singleIniAtom = nullOr (oneOf [ bool int float str ]) // {
         description = "INI atom (null, bool, int, float or string)";
       };
-      iniAtom = { listsAsDuplicateKeys, listToValue }:
-        if listsAsDuplicateKeys then
-          coercedTo singleIniAtom lib.singleton (listOf singleIniAtom) // {
+      iniAtom = { listsAsDuplicateKeys, listToValue, mergeAsList }:
+        let coerce = if mergeAsList then lib.singleton else lib.id;
+        in if listsAsDuplicateKeys then
+          coercedTo singleIniAtom coerce (listOf singleIniAtom) // {
             description = singleIniAtom.description + " or a list of them for duplicate keys";
           }
         else if listToValue != null then
-          coercedTo singleIniAtom lib.singleton (nonEmptyListOf singleIniAtom) // {
+          coercedTo singleIniAtom coerce (nonEmptyListOf singleIniAtom) // {
             description = singleIniAtom.description + " or a non-empty list of them";
           }
         else
           singleIniAtom;
-      iniSection = { listsAsDuplicateKeys, listToValue }@args:
+      iniSection = { listsAsDuplicateKeys, listToValue, mergeAsList }@args:
         attrsOf (iniAtom args) // {
           description = "section of an INI file (attrs of " + (iniAtom args).description + ")";
         };
 
       maybeToList = listToValue: if listToValue != null then lib.mapAttrs (key: val: if lib.isList val then listToValue val else val) else lib.id;
     in {
       ini = {
         # Represents lists as duplicate keys
         listsAsDuplicateKeys ? false,
         # Alternative to listsAsDuplicateKeys, converts list to non-list
         # listToValue :: [IniAtom] -> IniAtom
         listToValue ? null,
+        # Merge multiple instances of the same key into a list
+        mergeAsList ? null,
         ...
         }@args:
         assert listsAsDuplicateKeys -> listToValue == null;
-        {
+        assert mergeAsList != null -> (listsAsDuplicateKeys || listToValue != null);
+        let mergeAsList = mergeAsList == null || mergeAsList;
+        in {
 
-        type = lib.types.attrsOf (iniSection { listsAsDuplicateKeys = listsAsDuplicateKeys; listToValue = listToValue; });
+        type = lib.types.attrsOf (iniSection { inherit listsAsDuplicateKeys listToValue mergeAsList; });
 
         generate = name: value:
           lib.pipe value
           [
             (lib.mapAttrs (_: maybeToList listToValue))
-            (lib.generators.toINI (removeAttrs args ["listToValue"]))
+            (lib.generators.toINI (removeAttrs args ["listToValue" "mergeAsList"]))
             (pkgs.writeText name)
           ];
       };
 
       iniWithGlobalSection = {
         # Represents lists as duplicate keys
         listsAsDuplicateKeys ? false,
         # Alternative to listsAsDuplicateKeys, converts list to non-list
         # listToValue :: [IniAtom] -> IniAtom
         listToValue ? null,
+        # Merge multiple instances of the same key into a list
+        mergeAsList ? null,
         ...
         }@args:
         assert listsAsDuplicateKeys -> listToValue == null;
-        {
+        assert mergeAsList != null -> (listsAsDuplicateKeys || listToValue != null);
+        let mergeAsList = mergeAsList == null || mergeAsList;
+        in {
           type = lib.types.submodule {
             options = {
               sections = lib.mkOption rec {
-                type = lib.types.attrsOf (iniSection { listsAsDuplicateKeys = listsAsDuplicateKeys; listToValue = listToValue; });
+                type = lib.types.attrsOf (iniSection { inherit listsAsDuplicateKeys listToValue mergeAsList; });
                 default = {};
                 description = type.description;
               };
               globalSection = lib.mkOption rec {
-                type = iniSection { listsAsDuplicateKeys = listsAsDuplicateKeys; listToValue = listToValue; };
+                type = iniSection { inherit listsAsDuplicateKeys listToValue mergeAsList; };
                 default = {};
                 description = "global " + type.description;
               };
             };
           };
           generate = name: { sections ? {}, globalSection ? {}, ... }:
-            pkgs.writeText name (lib.generators.toINIWithGlobalSection (removeAttrs args ["listToValue"])
+            pkgs.writeText name (lib.generators.toINIWithGlobalSection (removeAttrs args ["listToValue" "mergeAsList"])
             {
               globalSection = maybeToList listToValue globalSection;
               sections = lib.mapAttrs (_: maybeToList listToValue) sections;
             });
         };
 
```
(I tried to attach it as a .patch or a .diff, but GitHub wouldn't let me)
