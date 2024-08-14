From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] (minor formatting)
Date: Wed, 14 Aug 2024 17:55:21 +0000
Message-ID: <334680.patch.39d7c8fa1c7e@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680/commits/39d7c8fa1c7e716e680a43400d50910dbfb4bbeb
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types/record.nix | 38 +++++++++++++++++++-------------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/lib/types/record.nix b/lib/types/record.nix
index 7b90723351af..c67491d85c78 100644
--- a/lib/types/record.nix
+++ b/lib/types/record.nix
@@ -58,23 +58,22 @@ let
           );
           requiredFieldValues = mapAttrs (
             fieldName: fieldOption:
-            builtins.addErrorContext ("while evaluating the field `${fieldName}' of option `${showOption loc}'")
-              (
-                (mergeDefinitions (loc ++ [ fieldName ]) fieldOption.type (
-                  data.${fieldName} or [ ]
-                  ++ (
-                    if fieldOption ? default then
-                      [
-                        {
-                          value = fieldOption.default;
-                          file = "the default value of option ${showOption loc}";
-                        }
-                      ]
-                    else
-                      [ ]
-                  )
-                )).mergedValue
-              )
+            builtins.addErrorContext "while evaluating the field `${fieldName}' of option `${showOption loc}'" (
+              (mergeDefinitions (loc ++ [ fieldName ]) fieldOption.type (
+                data.${fieldName} or [ ]
+                ++ (
+                  if fieldOption ? default then
+                    [
+                      {
+                        value = fieldOption.default;
+                        file = "the default value of option ${showOption loc}";
+                      }
+                    ]
+                  else
+                    [ ]
+                )
+              )).mergedValue
+            )
           ) fields;
           extraData = removeAttrs data (attrNames fields);
         in
@@ -87,12 +86,13 @@ let
           requiredFieldValues
           // mapAttrs (
             fieldName: fieldDefs:
-            builtins.addErrorContext (
+            builtins.addErrorContext
               "while evaluating the wildcard field `${fieldName}' of option `${showOption loc}'"
-            ) ((mergeDefinitions (loc ++ [ fieldName ]) wildcard.type fieldDefs).mergedValue)
+              ((mergeDefinitions (loc ++ [ fieldName ]) wildcard.type fieldDefs).mergedValue)
           ) extraData;
       nestedTypes = fields // {
         # potential collision with `_wildcard` field
+        # TODO: should we prevent fields from having a wildcard?
         _wildcard = wildcard;
       };
     };
