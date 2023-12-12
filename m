From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib.mergeDefinitions: Reduce the number of envs
Date: Tue, 12 Dec 2023 08:39:13 +0000
Message-ID: <273737.patch.4befb46ac455@nixpkgs.nixlore.dev>
In-Reply-To: <273737@nixpkgs.nixlore.dev>
References: <273737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273737/commits/4befb46ac4555c4837f26f0e30a651feb93f94e6
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 44 ++++++++++++++++++++++----------------------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 64939a1eae81..22f6c6f48e05 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -817,28 +817,21 @@ let
       };
 
   # Merge definitions of a value of a given type.
-  mergeDefinitions = loc: type: defs: rec {
-    defsFinal' =
-      let
-        # Process mkMerge and mkIf properties.
-        defs' = concatMap (m:
-          map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
-        ) defs;
-
-        # Process mkOverride properties.
-        defs'' = filterOverrides' defs';
-
-        # Sort mkOrder properties.
-        defs''' =
-          # Avoid sorting if we don't have to.
-          if any (def: def.value._type or "" == "order") defs''.values
-          then sortProperties defs''.values
-          else defs''.values;
-      in {
-        values = defs''';
-        inherit (defs'') highestPrio;
-      };
-    defsFinal = defsFinal'.values;
+  mergeDefinitions = loc: type: defs: let
+    # Process mkOverride properties.
+    defs' = filterOverrides' (
+      # Process mkMerge and mkIf properties.
+      concatMap (m:
+        map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
+      ) defs
+    );
+
+    # Sort mkOrder properties.
+    defsFinal =
+      # Avoid sorting if we don't have to.
+      if any (def: def.value._type or "" == "order") defs'.values
+      then sortProperties defs'.values
+      else defs'.values;
 
     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
     mergedValue =
@@ -856,6 +849,13 @@ let
     optionalValue =
       if isDefined then { value = mergedValue; }
       else {};
+
+  in {
+    inherit defsFinal mergedValue isDefined optionalValue;
+    defsFinal' = {
+      inherit (defs') highestPrio;
+      values = defsFinal;
+    };
   };
 
   /* Given a config set, expand mkMerge properties, and push down the
