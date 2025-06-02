From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] type/setWith: add suport for mkIf
Date: Mon, 02 Jun 2025 07:55:48 +0000
Message-ID: <413162.patch.1434636117d0@nixpkgs.nixlore.dev>
In-Reply-To: <413162@nixpkgs.nixlore.dev>
References: <413162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413162/commits/1434636117d0ab1d4b73ad3ba90684ef3f297a24
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 53 +++++++++++++++++++++++++++++++--------------------
 1 file changed, 32 insertions(+), 21 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 75835c0598ff..ef475f7d6848 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -764,22 +764,31 @@ let
             let
               # Attribute set for efficient key lookup
               removedKeys = lib.listToAttrs (
-                lib.concatLists (
+                lib.flatten (
                   lib.imap1 (
                     n: def:
                     if !isType "remove" def.value then
                       [ ]
                     else
-                      imap1 (m: singleDef: rec {
-                        name = toKey value;
-                        value =
-                          (mergeDefinitions (loc ++ [ "[definition ${toString n}-entry ${toString m}]" ]) elemType [
-                            {
-                              value = singleDef;
-                              file = def.file;
-                            }
-                          ]).mergedValue;
-                      }) def.value.value
+                      imap1 (
+                        m: singleDef:
+                        let
+                          optionalValue =
+                            (mergeDefinitions (loc ++ [ "[definition ${toString n}-entry ${toString m}]" ]) elemType [
+                              {
+                                value = singleDef;
+                                file = def.file;
+                              }
+                            ]).mergedValue;
+                        in
+                        if optionalValue ? value then
+                          {
+                            value = optionalValue.value;
+                            name = toKey optionalValue;
+                          }
+                        else
+                          [ ]
+                      ) def.value.value
                   ) defs
                 )
               );
@@ -794,16 +803,18 @@ let
                       imap1 (
                         m: singleDef:
                         let
-                          key =
-                            toKey
-                              (mergeDefinitions (loc ++ [ "[definition ${toString n}-entry ${toString m}]" ]) elemType [
-                                {
-                                  value = singleDef;
-                                  file = def.file;
-                                }
-                              ]).mergedValue;
+                          optionalValue =
+                            (mergeDefinitions (loc ++ [ "[definition ${toString n}-entry ${toString m}]" ]) elemType [
+                              {
+                                value = singleDef;
+                                file = def.file;
+                              }
+                            ]).optionalValue;
+                          key = toKey optionalValue.value;
                         in
-                        if removedKeys ? ${key} then
+                        if !optionalValue ? value then
+                          { }
+                        else if removedKeys ? ${key} then
                           { }
                         else
                           {
@@ -1282,7 +1293,7 @@ let
           allModules =
             defs:
             map (
-              { value, file }:
+              { value, file, ... }:
               if isAttrs value && shorthandOnlyDefinesConfig then
                 {
                   _file = file;
