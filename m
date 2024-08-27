From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/56] nixos/services.strongswan-swanctl: remove `with lib;`
Date: Tue, 27 Aug 2024 19:58:39 +0000
Message-ID: <337780.patch.47cf2184eceb@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/47cf2184eceb0fe802225ae2e7cdb18519f27232
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/strongswan-swanctl/module.nix  | 16 ++++----
 .../strongswan-swanctl/param-constructors.nix | 37 +++++++++----------
 .../strongswan-swanctl/param-lib.nix          | 25 ++++++-------
 3 files changed, 35 insertions(+), 43 deletions(-)

diff --git a/nixos/modules/services/networking/strongswan-swanctl/module.nix b/nixos/modules/services/networking/strongswan-swanctl/module.nix
index e6b5f6ffdeaf..42fa70ffe882 100644
--- a/nixos/modules/services/networking/strongswan-swanctl/module.nix
+++ b/nixos/modules/services/networking/strongswan-swanctl/module.nix
@@ -1,6 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
 with (import ./param-lib.nix lib);
 
 let
@@ -11,12 +9,12 @@ let
   swanctlParams = import ./swanctl-params.nix lib;
 in  {
   options.services.strongswan-swanctl = {
-    enable = mkEnableOption "strongswan-swanctl service";
+    enable = lib.mkEnableOption "strongswan-swanctl service";
 
-    package = mkPackageOption pkgs "strongswan" { };
+    package = lib.mkPackageOption pkgs "strongswan" { };
 
-    strongswan.extraConfig = mkOption {
-      type = types.str;
+    strongswan.extraConfig = lib.mkOption {
+      type = lib.types.str;
       default = "";
       description = ''
         Contents of the `strongswan.conf` file.
@@ -24,8 +22,8 @@ in  {
     };
 
     swanctl = paramsToOptions swanctlParams;
-    includes = mkOption {
-      type = types.listOf types.path;
+    includes = lib.mkOption {
+      type = lib.types.listOf lib.types.path;
       default = [];
       description = ''
         Extra configuration files to include in the swanctl configuration. This can be used to provide secret values from outside the nix store.
@@ -33,7 +31,7 @@ in  {
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     assertions = [
       { assertion = !config.services.strongswan.enable;
diff --git a/nixos/modules/services/networking/strongswan-swanctl/param-constructors.nix b/nixos/modules/services/networking/strongswan-swanctl/param-constructors.nix
index cb4ef1079016..6793a87943a8 100644
--- a/nixos/modules/services/networking/strongswan-swanctl/param-constructors.nix
+++ b/nixos/modules/services/networking/strongswan-swanctl/param-constructors.nix
@@ -38,17 +38,14 @@
 # value -> string but a function from a value to an attribute set:
 # { "${name}" = string }. This allows parameters to change the attribute
 # name like in the previous example.
-
 lib:
-
-with lib;
 with (import ./param-lib.nix lib);
 
 rec {
   mkParamOfType = type: strongswanDefault: description: {
     _type = "param";
-    option = mkOption {
-      type = types.nullOr type;
+    option = lib.mkOption {
+      type = lib.types.nullOr type;
       default = null;
       description = documentDefault description strongswanDefault;
     };
@@ -71,12 +68,12 @@ rec {
 
   single = f: name: value: { ${name} = f value; };
 
-  mkStrParam = mkParamOfType types.str;
+  mkStrParam = mkParamOfType lib.types.str;
   mkOptionalStrParam = mkStrParam null;
 
-  mkEnumParam = values: mkParamOfType (types.enum values);
+  mkEnumParam = values: mkParamOfType (lib.types.enum values);
 
-  mkIntParam = mkParamOfType types.int;
+  mkIntParam = mkParamOfType lib.types.int;
   mkOptionalIntParam = mkIntParam null;
 
   # We should have floats in Nix...
@@ -92,8 +89,8 @@ rec {
 
   mkYesNoParam = strongswanDefault: description: {
     _type = "param";
-    option = mkOption {
-      type = types.nullOr types.bool;
+    option = lib.mkOption {
+      type = lib.types.nullOr lib.types.bool;
       default = null;
       description = documentDefault description strongswanDefault;
     };
@@ -107,22 +104,22 @@ rec {
 
   mkSepListParam = sep: strongswanDefault: description: {
     _type = "param";
-    option = mkOption {
-      type = types.nullOr (types.listOf types.str);
+    option = lib.mkOption {
+      type = lib.types.nullOr (lib.types.listOf lib.types.str);
       default = null;
       description = documentDefault description strongswanDefault;
     };
     render = single (value: concatStringsSep sep value);
   };
 
-  mkAttrsOfParams = params: mkAttrsOf params (types.submodule { options = paramsToOptions params; });
+  mkAttrsOfParams = params: mkAttrsOf params (lib.types.submodule { options = paramsToOptions params; });
 
   mkAttrsOfParam = param: mkAttrsOf param param.option.type;
 
   mkAttrsOf = param: option: description: {
     _type = "param";
-    option = mkOption {
-      type = types.attrsOf option;
+    option = lib.mkOption {
+      type = lib.types.attrsOf option;
       default = { };
       description = description;
     };
@@ -130,14 +127,14 @@ rec {
   };
 
   mkPrefixedAttrsOfParams =
-    params: mkPrefixedAttrsOf params (types.submodule { options = paramsToOptions params; });
+    params: mkPrefixedAttrsOf params (lib.types.submodule { options = paramsToOptions params; });
 
   mkPrefixedAttrsOfParam = param: mkPrefixedAttrsOf param param.option.type;
 
   mkPrefixedAttrsOf = p: option: description: {
     _type = "param";
-    option = mkOption {
-      type = types.attrsOf option;
+    option = lib.mkOption {
+      type = lib.types.attrsOf option;
       default = { };
       description = description;
     };
@@ -151,8 +148,8 @@ rec {
 
   mkPostfixedAttrsOfParams = params: description: {
     _type = "param";
-    option = mkOption {
-      type = types.attrsOf (types.submodule { options = paramsToOptions params; });
+    option = lib.mkOption {
+      type = lib.types.attrsOf (lib.types.submodule { options = paramsToOptions params; });
       default = { };
       description = description;
     };
diff --git a/nixos/modules/services/networking/strongswan-swanctl/param-lib.nix b/nixos/modules/services/networking/strongswan-swanctl/param-lib.nix
index 1619cb6cf089..8c7d7bf65f41 100644
--- a/nixos/modules/services/networking/strongswan-swanctl/param-lib.nix
+++ b/nixos/modules/services/networking/strongswan-swanctl/param-lib.nix
@@ -1,7 +1,4 @@
 lib:
-
-with lib;
-
 rec {
   paramsToConf = cfg: ps: mkConf 0 (paramsToRenderedStrings cfg ps);
 
@@ -20,7 +17,7 @@ rec {
   #   }''
   mkConf =
     indent: ps:
-    concatMapStringsSep "\n" (
+    lib.concatMapStringsSep "\n" (
       name:
       let
         value = ps.${name};
@@ -28,14 +25,14 @@ rec {
       in
       indentation
       + (
-        if isAttrs value then
+        if lib.isAttrs value then
           "${name} {\n" + mkConf (indent + 2) value + "\n" + indentation + "}"
         else
           "${name} = ${value}"
       )
-    ) (attrNames ps);
+    ) (lib.attrNames ps);
 
-  replicate = n: c: concatStrings (builtins.genList (_x: c) n);
+  replicate = n: c: lib.concatStrings (builtins.genList (_x: c) n);
 
   # `paramsToRenderedStrings cfg ps` converts the NixOS configuration `cfg`
   # (typically the "config" argument of a NixOS module) and the set of
@@ -48,18 +45,18 @@ rec {
       (mapParamsRecursive (
         path: name: param:
         let
-          value = attrByPath path null cfg;
+          value = lib.attrByPath path null cfg;
         in
-        optionalAttrs (value != null) (param.render name value)
+        lib.optionalAttrs (value != null) (param.render name value)
       ) ps)
     );
 
   filterEmptySets =
     set:
-    filterAttrs (n: v: (v != null)) (
-      mapAttrs (
+    lib.filterAttrs (n: v: (v != null)) (
+      lib.mapAttrs (
         name: value:
-        if isAttrs value then
+        if lib.isAttrs value then
           let
             value' = filterEmptySets value;
           in
@@ -80,7 +77,7 @@ rec {
         let
           g =
             name: value:
-            if isAttrs value && cond value then
+            if lib.isAttrs value && cond value then
               { ${name} = recurse (path ++ [ name ]) value; }
             else
               f (path ++ [ name ]) name value;
@@ -89,7 +86,7 @@ rec {
     in
     recurse [ ] set;
 
-  mapAttrs'' = f: set: foldl' (a: b: a // b) { } (map (attr: f attr set.${attr}) (attrNames set));
+  mapAttrs'' = f: set: lib.foldl' (a: b: a // b) { } (map (attr: f attr set.${attr}) (lib.attrNames set));
 
   # Extract the options from the given set of parameters.
   paramsToOptions = ps: mapParamsRecursive (_path: name: param: { ${name} = param.option; }) ps;
