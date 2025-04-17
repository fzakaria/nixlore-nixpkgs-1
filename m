From: "Joschua Kesper" <jokesper@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.modules: Allow `imports = mkIf [ ... ]`
Date: Thu, 17 Apr 2025 17:30:58 +0000
Message-ID: <399527.patch.bacdf6c72122@nixpkgs.nixlore.dev>
In-Reply-To: <399527@nixpkgs.nixlore.dev>
References: <399527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399527/commits/bacdf6c7212251f44b6a0039502593030a2eea39
X-GitHub-Login: jokesper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed (apart from completeness) if modules, which are
conditionally included, include other modules.
---
 lib/modules.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 19d260f2337d..39c655798502 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -474,7 +474,8 @@ let
             n: x:
             let
               module = checkModule (loadModule args parentFile "${parentKey}:anon-${toString n}" x);
-              collectedImports = collectStructuredModules module._file module.key module.imports args;
+              imports = concatLists (pushDownProperties module.imports);
+              collectedImports = collectStructuredModules module._file module.key imports args;
             in
             {
               key = module.key;
@@ -1162,6 +1163,16 @@ let
     optionalValue = if isDefined then { value = mergedValue; } else { };
   };
 
+  # map elements of list or attribute set
+  mapAny =
+    f: x:
+    if isAttrs x then
+      mapAttrs (n: f) x
+    else if isList x then
+      map f x
+    else
+      throw "Cannot map over ${x} using `mapAny`.";
+
   /**
     Given a config set, expand mkMerge properties, and push down the
     other properties into the children.  The result is a list of
@@ -1189,9 +1200,9 @@ let
     if cfg._type or "" == "merge" then
       concatMap pushDownProperties cfg.contents
     else if cfg._type or "" == "if" then
-      map (mapAttrs (n: v: mkIf cfg.condition v)) (pushDownProperties cfg.content)
+      map (mapAny (v: mkIf cfg.condition v)) (pushDownProperties cfg.content)
     else if cfg._type or "" == "override" then
-      map (mapAttrs (n: v: mkOverride cfg.priority v)) (pushDownProperties cfg.content)
+      map (mapAny (v: mkOverride cfg.priority v)) (pushDownProperties cfg.content)
     # FIXME: handle mkOrder?
     else
       [ cfg ];
