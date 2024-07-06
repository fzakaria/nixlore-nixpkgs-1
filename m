From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scripts/update: Set nix-update-script by default
Date: Sat, 06 Jul 2024 16:17:29 +0000
Message-ID: <325074.patch.cd3fa01ae370@nixpkgs.nixlore.dev>
In-Reply-To: <325074@nixpkgs.nixlore.dev>
References: <325074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325074/commits/cd3fa01ae3709ec0188d2b230c6b07bdfb1c6987
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/update.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/maintainers/scripts/update.nix b/maintainers/scripts/update.nix
index 6ff8596e678e..9cecfc6f5788 100755
--- a/maintainers/scripts/update.nix
+++ b/maintainers/scripts/update.nix
@@ -88,7 +88,7 @@ let
   /* Recursively find all packages in `pkgs` with updateScript matching given predicate.
    */
   packagesWithUpdateScriptMatchingPredicate = cond:
-    packagesWith (path: pkg: builtins.hasAttr "updateScript" pkg && cond path pkg);
+    packagesWith (path: pkg: !(builtins.hasAttr "updateScript" pkg && pkg.updateScript == null) && cond path pkg);
 
   /* Recursively find all packages in `pkgs` with updateScript by given maintainer.
    */
@@ -120,7 +120,7 @@ let
       if pathContent == null then
         builtins.throw "Attribute path `${path}` does not exist."
       else
-        packagesWithPath prefix (path: pkg: builtins.hasAttr "updateScript" pkg)
+        packagesWithPath prefix (path: pkg: !(builtins.hasAttr "updateScript" pkg && pkg.updateScript == null))
                        pathContent;
 
   /* Find a package under `path` in `pkgs` and require that it has an updateScript.
@@ -131,8 +131,8 @@ let
     in
       if package == null then
         builtins.throw "Package with an attribute name `${path}` does not exist."
-      else if ! builtins.hasAttr "updateScript" package then
-        builtins.throw "Package with an attribute name `${path}` does not have a `passthru.updateScript` attribute defined."
+      else if builtins.hasAttr "updateScript" package && package.updateScript == null then
+        builtins.throw "Package with an attribute name `${path}` has `passthru.updateScript` set to null."
       else
         { attrPath = path; inherit package; };
 
@@ -188,13 +188,15 @@ let
 
   /* Transform a matched package into an object for update.py.
    */
-  packageData = { package, attrPath }: {
+  packageData = { package, attrPath }: let
+    packageUpdateScript = package.updateScript or (pkgs.nix-update-script { });
+  in {
     name = package.name;
     pname = lib.getName package;
     oldVersion = lib.getVersion package;
-    updateScript = map builtins.toString (lib.toList (package.updateScript.command or package.updateScript));
-    supportedFeatures = package.updateScript.supportedFeatures or [];
-    attrPath = package.updateScript.attrPath or attrPath;
+    updateScript = map builtins.toString (lib.toList (packageUpdateScript.command or packageUpdateScript));
+    supportedFeatures = packageUpdateScript.supportedFeatures or [];
+    attrPath = packageUpdateScript.attrPath or attrPath;
   };
 
   /* JSON file with data for update.py.
