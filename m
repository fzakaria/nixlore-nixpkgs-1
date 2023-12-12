From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lib/modules: Eliminate intermediate attrset defsFinal'
Date: Tue, 12 Dec 2023 08:39:16 +0000
Message-ID: <273737.patch.4b50c32ea4f5@nixpkgs.nixlore.dev>
In-Reply-To: <273737@nixpkgs.nixlore.dev>
References: <273737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273737/commits/4b50c32ea4f56ee0852d8bd6fb0907496a9ae869
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index a514c8c956b5..341cf51cb80d 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -807,7 +807,7 @@ let
 
     in warnDeprecation opt //
       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
-        inherit (res.defsFinal') highestPrio;
+        inherit (res) highestPrio;
         definitions = map (def: def.value) res.defsFinal;
         files = map (def: def.file) res.defsFinal;
         definitionsWithLocations = res.defsFinal;
@@ -855,11 +855,7 @@ let
       else {};
 
   in {
-    inherit defsFinal mergedValue isDefined optionalValue;
-    defsFinal' = {
-      inherit highestPrio;
-      values = defsFinal;
-    };
+    inherit defsFinal mergedValue isDefined optionalValue highestPrio;
   };
 
   /* Given a config set, expand mkMerge properties, and push down the
@@ -993,7 +989,7 @@ let
                   let merging = lib.mergeDefinitions (opt.loc ++ [k]) opt.type.nestedTypes.elemType v;
                   in {
                     value = merging.mergedValue;
-                    inherit (merging.defsFinal') highestPrio;
+                    inherit (merging) highestPrio;
                   })
                 defsByAttr;
 
