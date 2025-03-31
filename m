From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/modules: Reject extra attributes on properties
Date: Mon, 31 Mar 2025 09:19:12 +0000
Message-ID: <394852.patch.eb7abf50028b@nixpkgs.nixlore.dev>
In-Reply-To: <394852@nixpkgs.nixlore.dev>
References: <394852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394852/commits/eb7abf50028b84fa9d136cc779bd922a60a9ea14
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... because they would be ignored, and their presence is probably
a user mistake.

This reduces our forward compatibility, but I doubt that we need
any here, and I doubt that the forward compatibility behavior
should be anything other than an error anyway.
---
 lib/modules.nix | 50 +++++++++++++++++++++++++++----------------------
 1 file changed, 28 insertions(+), 22 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 935ef4baabad..cf6cb5dd92dd 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -999,15 +999,15 @@ let
 
     : 1\. Function argument
   */
-  pushDownProperties = cfg:
-    if cfg._type or "" == "merge" then
-      concatMap pushDownProperties cfg.contents
-    else if cfg._type or "" == "if" then
-      map (mapAttrs (n: v: mkIf cfg.condition v)) (pushDownProperties cfg.content)
-    else if cfg._type or "" == "override" then
-      map (mapAttrs (n: v: mkOverride cfg.priority v)) (pushDownProperties cfg.content)
-    else # FIXME: handle mkOrder?
-      [ cfg ];
+  pushDownProperties =
+    let
+      matchProperties = {
+        "merge" = { _type, contents }: concatMap pushDownProperties contents;
+        "if" = { _type, condition, content }: map (mapAttrs (n: v: mkIf condition v)) (pushDownProperties content);
+        "override" = { _type, priority, content }: map (mapAttrs (n: v: mkOverride priority v)) (pushDownProperties content);
+      };
+    in
+      cfg: (matchProperties.${cfg._type or ""} or (cfg: [ cfg ])) cfg;
 
   /**
     Given a config value, expand mkMerge properties, and discharge
@@ -1027,19 +1027,25 @@ let
 
     : 1\. Function argument
   */
-  dischargeProperties = def:
-    if def._type or "" == "merge" then
-      concatMap dischargeProperties def.contents
-    else if def._type or "" == "if" then
-      if isBool def.condition then
-        if def.condition then
-          dischargeProperties def.content
-        else
-          [ ]
-      else
-        throw "‘mkIf’ called with a non-Boolean condition"
-    else
-      [ def ];
+  dischargeProperties =
+    let
+      matchProperties = {
+        "merge" =
+          # Handle mkMerge attributes (error if unknown attributes are present)
+          { _type, contents }: concatMap dischargeProperties contents;
+        "if" =
+          # Handle mkIf attributes (error if unknown attributes are present)
+          { _type, condition, content }:
+          if isBool condition then
+            if condition then
+              dischargeProperties content
+            else
+              [ ]
+          else
+            throw "‘mkIf’ called with a non-Boolean condition";
+      };
+    in
+      def: (matchProperties.${def._type or ""} or (def: [ def ])) def;
 
   /**
     Given a list of config values, process the mkOverride properties,
