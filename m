From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] lib/modules: use new assertions/warnings format
Date: Mon, 16 Sep 2024 18:52:20 +0000
Message-ID: <342372.patch.f4c8651d4e12@nixpkgs.nixlore.dev>
In-Reply-To: <342372@nixpkgs.nixlore.dev>
References: <342372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342372/commits/f4c8651d4e12417530c0f7cacefc1e954d3e7ccb
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix                         | 47 ++++++++++++++-----------
 lib/tests/modules/doRename-warnings.nix | 27 ++++++++++++--
 2 files changed, 51 insertions(+), 23 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index a206ed6ed8e2..4c2d342f6ade 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1697,19 +1697,18 @@ let
           x:
           throw "The option `${showOption optionName}' can no longer be used since it's been removed. ${replacementInstructions}";
       });
-      config.assertions =
+      config.assertions = setAttrByPath (optionName ++ [ "removed" ]) (
         let
           opt = getAttrFromPath optionName options;
         in
-        [
-          {
-            assertion = !opt.isDefined;
-            message = ''
-              The option definition `${showOption optionName}' in ${showFiles opt.files} no longer has any effect; please remove it.
-              ${replacementInstructions}
-            '';
-          }
-        ];
+        {
+          assertion = !opt.isDefined;
+          message = ''
+            The option definition `${showOption optionName}' in ${showFiles opt.files} no longer has any effect; please remove it.
+            ${replacementInstructions}
+          '';
+        }
+      );
     };
 
   /**
@@ -1837,15 +1836,20 @@ let
       );
 
       config = {
-        warnings = filter (x: x != "") (
+        warnings = foldl' recursiveUpdate { } (
           map (
-            f:
-            let
-              val = getAttrFromPath f config;
-              opt = getAttrFromPath f options;
-            in
-            optionalString (val != "_mkMergedOptionModule")
-              "The option `${showOption f}' defined in ${showFiles opt.files} has been changed to `${showOption to}' that has a different type. Please read `${showOption to}' documentation and update your configuration accordingly."
+            path:
+            setAttrByPath (path ++ [ "mergedOption" ]) {
+              condition = (getAttrFromPath path config) != "_mkMergedOptionModule";
+              message =
+                let
+                  opt = getAttrFromPath path options;
+                in
+                ''
+                  The option `${showOption path}' defined in ${showFiles opt.files} has been changed to `${showOption to}' that has a different type.
+                  Please read `${showOption to}' documentation and update your configuration accordingly.
+                '';
+            }
           ) from
         );
       }
@@ -2050,9 +2054,10 @@ let
       );
       config = mkIf condition (mkMerge [
         (optionalAttrs (options ? warnings) {
-          warnings =
-            optional (warn && fromOpt.isDefined)
-              "The option `${showOption from}' defined in ${showFiles fromOpt.files} has been renamed to `${showOption to}'.";
+          warnings = setAttrByPath (from ++ [ "aliased" ]) {
+            condition = warn && fromOpt.isDefined;
+            message = "The option `${showOption from}' defined in ${showFiles fromOpt.files} has been renamed to `${showOption to}'.";
+          };
         })
         (
           if withPriority then
diff --git a/lib/tests/modules/doRename-warnings.nix b/lib/tests/modules/doRename-warnings.nix
index c0150ce4349c..7342d5807fb4 100644
--- a/lib/tests/modules/doRename-warnings.nix
+++ b/lib/tests/modules/doRename-warnings.nix
@@ -17,12 +17,35 @@
     })
   ];
   options = {
-    warnings = lib.mkOption { type = lib.types.listOf lib.types.str; };
+    warnings = lib.mkOption {
+      type =
+        let
+          checkedWarningItemType =
+            let
+              check = x: x ? condition && x ? message;
+            in
+            lib.types.addCheck (lib.types.attrsOf lib.types.anything) check;
+
+          nestedWarningAttrsType =
+            let
+              nestedWarningItemType = lib.types.either checkedWarningItemType (
+                lib.types.attrsOf nestedWarningItemType
+              );
+            in
+            nestedWarningItemType;
+        in
+        lib.types.submodule { freeformType = nestedWarningAttrsType; };
+    };
+
     c.d.e = lib.mkOption { };
     result = lib.mkOption { };
   };
   config = {
     a.b = 1234;
-    result = lib.concatStringsSep "%" config.warnings;
+    result =
+      let
+        warning = config.warnings.a.b.aliased;
+      in
+      lib.optionalString warning.condition warning.message;
   };
 }
