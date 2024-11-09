From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lib/modules: Minor performance optimisation
Date: Sat, 09 Nov 2024 10:23:00 +0000
Message-ID: <354738.patch.14f4431d123b@nixpkgs.nixlore.dev>
In-Reply-To: <354738@nixpkgs.nixlore.dev>
References: <354738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354738/commits/14f4431d123be35ed23e49c23b3e3332b2dd4996
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Johannes Kirschbauer <hsjobeki@gmail.com>
---
 lib/modules.nix | 31 +++++++++++++++++++------------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 2294585723ba..f5b8af0e9858 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -763,17 +763,24 @@ let
               };
             };
 
-          mergedType' =
-            if mergedType ? functor.wrappedDeprecationMessage then
-              addDeprecatedWrapped mergedType
-            else
-              mergedType;
-
           typeSet =
-            if (bothHave "type") && typesMergeable then
-              { type = mergedType'; }
-            else if opt.options ? type && opt.options.type ? functor.wrappedDeprecationMessage then
-              { type = addDeprecatedWrapped opt.options.type; }
+            if opt.options ? type then
+              if res ? type then
+                if typesMergeable then
+                  {
+                    type =
+                      if mergedType ? functor.wrappedDeprecationMessage then
+                        addDeprecatedWrapped mergedType
+                      else
+                        mergedType;
+                  }
+                else
+                  # Keep in sync with the same error below!
+                  throw "The option `${showOption loc}' in `${opt._file}' is already declared in ${showFiles res.declarations}."
+              else if opt.options.type ? functor.wrappedDeprecationMessage then
+                { type = addDeprecatedWrapped opt.options.type; }
+              else
+                {}
             else
               {};
 
@@ -782,9 +789,9 @@ let
       if bothHave "default" ||
          bothHave "example" ||
          bothHave "description" ||
-         bothHave "apply" ||
-         (bothHave "type" && (! typesMergeable))
+         bothHave "apply"
       then
+        # Keep in sync with the same error above!
         throw "The option `${showOption loc}' in `${opt._file}' is already declared in ${showFiles res.declarations}."
       else
         let
