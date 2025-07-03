From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: Expose the freeform results readonly via '_module.freeformConfig'
Date: Thu, 03 Jul 2025 13:32:22 +0000
Message-ID: <390952.c3032284986@nixpkgs.nixlore.dev>
In-Reply-To: <390952@nixpkgs.nixlore.dev>
References: <390952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390952#issuecomment-3032284986
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After discussing this with @hsjobeki in a call today, we discovered that this PR currently doesn't work well for @hsjobeki's usecase, because while the freeform definitions would be exposed, the priorities of individual attributes would have to be recalculated outside the module evaluation. This would notably also be a problem for standard non-freeform options with nested priorities.

Instead, the `valueMeta` direction from https://github.com/NixOS/nixpkgs/pull/391544 allows this PR to work better because each merge (no matter how deep it occurs), can expose more detailed merge results, which could then be used for the freeform type merge as well, like this:

```patch
diff --git a/lib/modules.nix b/lib/modules.nix
index 4691018c68a0..611f6e46aac9 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -226,6 +226,10 @@ let
             '';
           };
 
+          _module.freeformMerged = mkOption {
+            internal = true;
+            visible = false;
+            readOnly = true;
+            type = types.raw;
+          };
+
           _module.specialArgs = mkOption {
             readOnly = true;
             internal = true;
@@ -242,6 +246,8 @@ let
             moduleType = type;
           };
           _module.specialArgs = specialArgs;
+
+          _module.freeformMerged = freeformMerged;
         };
       };
 
@@ -266,21 +272,26 @@ let
 
       options = merged.matchedOptions;
 
+      # For definitions that have an associated option
+      declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
+
+      freeformDefs = map (def: {
+        file = def.file;
+        value = setAttrByPath def.prefix def.value;
+      }) merged.unmatchedDefns;
+
+      freeformMerged = declaredConfig._module.freeformType.merge.v2 {
+        loc = prefix;
+        defs = freeformDefs;
+      };
+
       config =
         let
 
-          # For definitions that have an associated option
-          declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
 
           # If freeformType is set, this is for definitions that don't have an associated option
           freeformConfig =
-            let
-              defs = map (def: {
-                file = def.file;
-                value = setAttrByPath def.prefix def.value;
-              }) merged.unmatchedDefns;
-            in
-            if defs == [ ] then { } else declaredConfig._module.freeformType.merge prefix defs;
+            # Probably can be simplified with freeformMerged.isDefined or so?
+            if freeformDefs == [ ] then { } else freeformMerged.value;
 
         in
         if declaredConfig._module.freeformType == null then
diff --git a/lib/types.nix b/lib/types.nix
index 35171b28c799..07fa9d03e88b 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -852,6 +852,7 @@ let
                     v.optionalValue.value
                 ) evals;
                 valueMeta.attrs = mapAttrs (n: v: v.checkedAndMerged.valueMeta) evals;
+                valueMeta.evals = evals;
               };
           };
 

```
