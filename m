From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] use lib.optional
Date: Wed, 14 Aug 2024 17:55:22 +0000
Message-ID: <334680.patch.c21e79a34b25@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680/commits/c21e79a34b252f694baae547743e43219cc32e3a
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types/record.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/lib/types/record.nix b/lib/types/record.nix
index c67491d85c78..d6b710b73023 100644
--- a/lib/types/record.nix
+++ b/lib/types/record.nix
@@ -7,6 +7,7 @@ let
     removeAttrs
     attrNames
     showOption
+    optional
     mergeDefinitions
     mkOptionType
     isAttrs
@@ -61,17 +62,11 @@ let
             builtins.addErrorContext "while evaluating the field `${fieldName}' of option `${showOption loc}'" (
               (mergeDefinitions (loc ++ [ fieldName ]) fieldOption.type (
                 data.${fieldName} or [ ]
-                ++ (
-                  if fieldOption ? default then
-                    [
-                      {
-                        value = fieldOption.default;
-                        file = "the default value of option ${showOption loc}";
-                      }
-                    ]
-                  else
-                    [ ]
-                )
+                # FIXME: isn't this handled by `mergeDefinitions` already?
+                ++ optional (fieldOption ? default) {
+                  value = fieldOption.default;
+                  file = "the default value of option ${showOption loc}";
+                }
               )).mergedValue
             )
           ) fields;
