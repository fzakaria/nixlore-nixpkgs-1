From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] lib/modules: add nested 'headError.message'
Date: Thu, 20 Mar 2025 11:42:44 +0000
Message-ID: <391544.patch.50bef1944874@nixpkgs.nixlore.dev>
In-Reply-To: <391544@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544/commits/50bef19448743f2bd8c304c355e99d86470d97a2
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should make headError extensible other information needs to be passed
This seems to improve performance slightly
---
 lib/modules.nix | 2 +-
 lib/types.nix   | 8 +++++---
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index d7125e60b8e5..bb16acac7e24 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1169,7 +1169,7 @@ let
           # check and merge share the same closure
           # .headError is either non-present null or an error describing string
           if checkedAndMerged.headError or null != null then
-            throw "A definition for option `${showOption loc}' is not of type `${type.description}'. TypeError: ${checkedAndMerged.headError}"
+            throw "A definition for option `${showOption loc}' is not of type `${type.description}'. TypeError: ${checkedAndMerged.headError.message}"
           else
             checkedAndMerged.value
         else if all (def: type.check def.value) defsFinal then
diff --git a/lib/types.nix b/lib/types.nix
index 40d0eb6c49f8..6b8386089eac 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -104,7 +104,7 @@ let
     let
       invalidDefs = filter (def: !check def.value) defs;
     in
-    if invalidDefs != [ ] then "Definition values: ${showDefs invalidDefs}" else null;
+    if invalidDefs != [ ] then { message = "Definition values: ${showDefs invalidDefs}"; } else null;
 
   outer_types = rec {
     isType = type: x: (x._type or "") == type;
@@ -1450,8 +1450,10 @@ let
                       valueMeta = {
                         inherit headError;
                       };
-                      headError = "The option `${showOption loc}` is neither a value of type `${t1.description}` nor `${t2.description}`, Definition values: ${showDefs defs}";
-                      value = null;
+                      headError = {
+                        message = "The option `${showOption loc}` is neither a value of type `${t1.description}` nor `${t2.description}`, Definition values: ${showDefs defs}";
+                      };
+                      value = abort "(t.merge.v2 defs).value must only be accessed when `.headError == null`. This is a bug in code that consumes a module system type.";
                     };
               in
               checkedAndMerged;
