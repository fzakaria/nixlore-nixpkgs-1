From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.evalModules: init transformImport, allow users to preprocess imports
Date: Fri, 27 Sep 2024 13:08:49 +0000
Message-ID: <344874.patch.7698730df573@nixpkgs.nixlore.dev>
In-Reply-To: <344874@nixpkgs.nixlore.dev>
References: <344874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344874/commits/7698730df5734426353cc19b0baf749932298ef5
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 381480a1a073..cc9deb7c7013 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -98,6 +98,11 @@ let
                   args ? {}
                 , # This would be remove in the future, Prefer _module.check option instead.
                   check ? true
+                , # This function is used to transform imports.
+                  # It is mapped over all imports recursively and may transform the imported value.
+                  # Defaults to the identity function, which is a no-op.
+                  # Imports can also be filtered by returning `{}` Which is the no-op value.
+                  transformImport ? x: x
                 }:
     let
       withWarnings = x:
@@ -239,6 +244,11 @@ let
 
       merged =
         let collected = collectModules
+          # global Options
+          {
+            inherit transformImport;
+          }
+          # regular Arguments
           class
           (specialArgs.modulesPath or "")
           (regularModules ++ [ internalModule ])
@@ -342,7 +352,7 @@ let
   #
   # Collects all modules recursively through `import` statements, filtering out
   # all modules in disabledModules.
-  collectModules = class: let
+  collectModules = {transformImport}: class: let
 
       # Like unifyModuleSyntax, but also imports paths and calls functions if necessary
       loadModule = args: fallbackFile: fallbackKey: m:
@@ -409,8 +419,9 @@ let
           };
         in parentFile: parentKey: initialModules: args: collectResults (imap1 (n: x:
           let
+            finalImports = map transformImport module.imports;
             module = checkModule (loadModule args parentFile "${parentKey}:anon-${toString n}" x);
-            collectedImports = collectStructuredModules module._file module.key module.imports args;
+            collectedImports = collectStructuredModules module._file module.key finalImports args;
           in {
             key = module.key;
             module = module;
