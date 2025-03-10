From: "toborwinner" <102221758+ToborWinner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.modules: simplified logic in zipAttrsWith and minor cleanup
Date: Mon, 10 Mar 2025 16:56:16 +0000
Message-ID: <388748.patch.ff9b3598e6ce@nixpkgs.nixlore.dev>
In-Reply-To: <388748@nixpkgs.nixlore.dev>
References: <388748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388748/commits/ff9b3598e6ce7e9fbd4f0cc8a61cfab9b300003d
X-GitHub-Login: ToborWinner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 935ef4baabad..8e6c6249f61c 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -320,7 +320,6 @@ let
         prefix ? [],
         }:
           evalModules (evalModulesArgs // {
-            inherit class;
             modules = regularModules ++ modules;
             specialArgs = evalModulesArgs.specialArgs or {} // specialArgs;
             prefix = extendArgs.prefix or evalModulesArgs.prefix or [];
@@ -335,8 +334,7 @@ let
         options = checked options;
         config = checked (removeAttrs config [ "_module" ]);
         _module = checked (config._module);
-        inherit extendModules type;
-        class = class;
+        inherit extendModules type class;
       };
     in result;
 
@@ -602,7 +600,7 @@ let
       # an attrset 'name' => list of submodules that declare ‘name’.
       declsByName =
         zipAttrsWith
-          (n: concatLists)
+          (n: v: v)
           (map
             (module: let subtree = module.options; in
               if !(isAttrs subtree) then
@@ -614,7 +612,7 @@ let
               else
                 mapAttrs
                   (n: option:
-                    [{ inherit (module) _file; pos = unsafeGetAttrPos n subtree; options = option; }]
+                    { inherit (module) _file; pos = unsafeGetAttrPos n subtree; options = option; }
                   )
                   subtree
               )
@@ -657,12 +655,12 @@ let
       # extract the definitions for each loc
       rawDefinitionsByName =
         zipAttrsWith
-          (n: concatLists)
+          (n: v: v)
           (map
             (module:
               mapAttrs
                 (n: value:
-                  [{ inherit (module) file; inherit value; }]
+                  { inherit (module) file; inherit value; }
                 )
                 module.config
             )
