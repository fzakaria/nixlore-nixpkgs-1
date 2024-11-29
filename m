From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: Rename with nested attr paths
Date: Fri, 29 Nov 2024 13:01:22 +0000
Message-ID: <360121.patch.8d96dd56f2fb@nixpkgs.nixlore.dev>
In-Reply-To: <360121@nixpkgs.nixlore.dev>
References: <360121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360121/commits/8d96dd56f2fb87ecff2f791a82bf12012ec696b7
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix                              | 82 ++++++++++++++++++-
 lib/modules.nix                               | 43 ++++++++--
 lib/options.nix                               |  5 ++
 .../monitoring/prometheus/xmpp-alerts.nix     |  5 +-
 4 files changed, 123 insertions(+), 12 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 3001e4ec93b5..e47453c297db 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -4,7 +4,7 @@
 { lib }:
 
 let
-  inherit (builtins) head length;
+  inherit (builtins) head length typeOf;
   inherit (lib.trivial) oldestSupportedReleaseIsAtLeast mergeAttrs warn warnIf;
   inherit (lib.strings) concatStringsSep concatMapStringsSep escapeNixIdentifier sanitizeDerivationName;
   inherit (lib.lists) filter foldr foldl' concatMap elemAt all partition groupBy take foldl;
@@ -81,6 +81,34 @@ rec {
     in
       attrByPath' 0 set;
 
+  attrByPathSet =
+    let
+      errorSuffix = "but should be either null (to end the path) or an single-valued attribute set (for another path element)";
+    in
+    attrPath:
+    default:
+    set:
+    let
+      recurse = path: p: s:
+        if isAttrs p then
+          let
+            names = attrNames p;
+            name = head names;
+          in
+          if lib.length names != 1 then
+            throw "lib.attrsets.attrByPathSet: Path at ${showAttrPath path} is an attribute set with ${toString (length names)} attributes, ${errorSuffix}"
+          else if s ? ${name} then
+            recurse (path ++ [ name ]) p.${name} s.${name}
+          else
+            default
+        else if isNull p then
+          s
+        else
+          throw "lib.attrsets.attrByPathSet: Path at ${showAttrPath path} is a ${typeOf p}, ${errorSuffix}"
+        ;
+    in
+      recurse [] attrPath set;
+
   /**
     Return if an attribute from nested attribute set exists.
 
@@ -147,6 +175,33 @@ rec {
     in
       hasAttrByPath' 0 e;
 
+  hasAttrByPathSet =
+    let
+      errorSuffix = "but should be either null (to end the path) or an single-valued attribute set (for another path element)";
+    in
+    attrPath:
+    set:
+    let
+      recurse = path: p: s:
+        if isAttrs p then
+          let
+            names = attrNames p;
+            name = head names;
+          in
+          if lib.length names != 1 then
+            throw "lib.attrsets.hasAttrByPathSet: Path at ${showAttrPath path} is an attribute set with ${toString (length names)} attributes, ${errorSuffix}"
+          else if s ? ${name} then
+            recurse (path ++ [ name ]) p.${name} s.${name}
+          else
+            false
+        else if isNull p then
+          true
+        else
+          throw "lib.attrsets.hasAttrByPathSet: Path at ${showAttrPath path} is a ${typeOf p}, ${errorSuffix}"
+        ;
+    in
+      recurse [] attrPath set;
+
   /**
     Return the longest prefix of an attribute path that refers to an existing attribute in a nesting of attribute sets.
 
@@ -273,6 +328,26 @@ rec {
         else { ${elemAt attrPath n} = atDepth (n + 1); };
     in atDepth 0;
 
+  setAttrByPathSet =
+    let
+      errorSuffix = "but should be either null (to end the path) or an single-valued attribute set (for another path element)";
+    in
+    attrPath:
+    value:
+    if isAttrs attrPath then
+      let
+        names = attrNames attrPath;
+        name = head names;
+      in
+      if lib.length names != 1 then
+        throw "lib.attrsets.setAttrByPathSet: Path at ${showAttrPath attrPath} is an attribute set with ${toString (length names)} attributes, ${errorSuffix}"
+      else
+        { ${name} = setAttrByPathSet attrPath.${name} value; }
+    else if isNull attrPath then
+      value
+    else
+      throw "lib.attrsets.setAttrByPathSet: Path at ${showAttrPath attrPath} is a ${typeOf attrPath}, ${errorSuffix}";
+
   /**
     Like `attrByPath`, but without a default value. If it doesn't find the
     path it will throw an error.
@@ -321,6 +396,11 @@ rec {
     set:
     attrByPath attrPath (abort ("cannot find attribute `" + concatStringsSep "." attrPath + "'")) set;
 
+  getAttrFromPathSet =
+    attrPath:
+    set:
+    attrByPathSet attrPath (abort ("cannot find attribute `" + concatStringsSep "." attrPath + "'")) set;
+
   /**
     Map each attribute in the given set and merge them into a new attribute set.
 
diff --git a/lib/modules.nix b/lib/modules.nix
index 855ffaf25ed8..ecd670bcf418 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -6,6 +6,7 @@ let
     all
     any
     attrByPath
+    attrByPathSet
     attrNames
     catAttrs
     concatLists
@@ -16,6 +17,7 @@ let
     foldl'
     functionArgs
     getAttrFromPath
+    getAttrFromPathSet
     genericClosure
     head
     id
@@ -38,6 +40,7 @@ let
     reverseList sort
     seq
     setAttrByPath
+    setAttrByPathSet
     substring
     throwIfNot
     trace
@@ -1335,17 +1338,39 @@ let
     # ```
     condition ? true
   }:
+    let
+      get = p:
+        if isAttrs p then
+          getAttrFromPathSet p
+        else
+          getAttrFromPath p;
+      get' = p:
+        if isAttrs p then
+          attrByPathSet p
+        else
+          attrByPath p;
+      set = p:
+        if isAttrs p then
+          setAttrByPathSet p
+        else
+          setAttrByPath p;
+      show = p:
+        if isAttrs p then
+          showOptionPathSet
+        else
+          showOption;
+    in
     { config, options, ... }:
     let
-      fromOpt = getAttrFromPath from options;
-      toOf = attrByPath to
-        (abort "Renaming error: option `${showOption to}' does not exist.");
-      toType = let opt = attrByPath to {} options; in opt.type or (types.submodule {});
+      fromOpt = get from options;
+      toOf = get' to
+        (abort "Renaming error: option `${show to}' does not exist.");
+      toType = let opt = get' to {} options; in opt.type or (types.submodule {});
     in
     {
-      options = setAttrByPath from (mkOption {
+      options = set from (mkOption {
         inherit visible;
-        description = "Alias of {option}`${showOption to}`.";
+        description = "Alias of {option}`${show to}`.";
         apply = x: use (toOf config);
       } // optionalAttrs (toType != null) {
         type = toType;
@@ -1353,11 +1378,11 @@ let
       config = mkIf condition (mkMerge [
         (optionalAttrs (options ? warnings) {
           warnings = optional (warn && fromOpt.isDefined)
-            "The option `${showOption from}' defined in ${showFiles fromOpt.files} has been renamed to `${showOption to}'.";
+            "The option `${show from}' defined in ${showFiles fromOpt.files} has been renamed to `${show to}'.";
         })
         (if withPriority
-          then mkAliasAndWrapDefsWithPriority (setAttrByPath to) fromOpt
-          else mkAliasAndWrapDefinitions (setAttrByPath to) fromOpt)
+          then mkAliasAndWrapDefsWithPriority (set to) fromOpt
+          else mkAliasAndWrapDefinitions (set to) fromOpt)
       ]);
     };
 
diff --git a/lib/options.nix b/lib/options.nix
index 4f75da5ad51a..8a900b45af03 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -435,6 +435,11 @@ rec {
          then part
          else lib.strings.escapeNixIdentifier part;
     in (concatStringsSep ".") (map escapeOptionPart parts);
+
+  showOptionPathSet =
+    set:
+    "TODO";
+
   showFiles = files: concatStringsSep " and " (map (f: "`${f}'") files);
 
   showDefs = defs: concatMapStrings (def:
diff --git a/nixos/modules/services/monitoring/prometheus/xmpp-alerts.nix b/nixos/modules/services/monitoring/prometheus/xmpp-alerts.nix
index f3f553cd8642..a05ea5fd420a 100644
--- a/nixos/modules/services/monitoring/prometheus/xmpp-alerts.nix
+++ b/nixos/modules/services/monitoring/prometheus/xmpp-alerts.nix
@@ -10,8 +10,9 @@ in
 {
   imports = [
     (mkRenamedOptionModule
-      [ "services" "prometheus" "xmpp-alerts" "configuration" ]
-      [ "services" "prometheus" "xmpp-alerts" "settings" ])
+      { services.prometheus.xmpp-alerts.configuration = null; }
+      { services.prometheus.xmpp-alerts.settings = null; }
+    )
   ];
 
   options.services.prometheus.xmpp-alerts = {
