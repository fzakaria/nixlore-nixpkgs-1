From: "Joschua Kesper" <jokesper@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.modules: Properly handle `mkIf` on toplevel in modules
Date: Thu, 17 Apr 2025 17:30:56 +0000
Message-ID: <399527.patch.d0657ee642e0@nixpkgs.nixlore.dev>
In-Reply-To: <399527@nixpkgs.nixlore.dev>
References: <399527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399527/commits/d0657ee642e0b25793c1f20ef82406d91ba6f65e
X-GitHub-Login: jokesper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This wasn't broken, but we simply skipped the

  else if m._type == "if" || m._type == "override" then

branch and did it instead in `unifyModuleSyntax`.

Since we want to change the branch, we want to make sure
it is always called correctly.
---
 lib/modules.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 290b9ce0b698..7134e4b9ebdf 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -25,6 +25,7 @@ let
     isFunction
     oldestSupportedReleaseIsAtLeast
     isList
+    isPath
     isString
     length
     mapAttrs
@@ -375,7 +376,7 @@ let
       loadModule =
         args: fallbackFile: fallbackKey: m:
         if isFunction m then
-          unifyModuleSyntax fallbackFile fallbackKey (applyModuleArgs fallbackKey m args)
+          loadModule args fallbackFile fallbackKey (applyModuleArgs fallbackKey m args)
         else if isAttrs m then
           if m._type or "module" == "module" then
             unifyModuleSyntax fallbackFile fallbackKey m
@@ -400,10 +401,10 @@ let
             ];
           in
           throw "Module imports can't be nested lists. Perhaps you meant to remove one level of lists? Definitions: ${showDefs defs}"
+        else if isPath m || isString m then
+          loadModule args (toString m) (toString m) (import m)
         else
-          unifyModuleSyntax (toString m) (toString m) (
-            applyModuleArgsIfFunction (toString m) (import m) args
-          );
+          throw "module ${fallbackFile} (${fallbackKey}) does not look like a module.";
 
       checkModule =
         if class != null then
