From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] format
Date: Wed, 26 Mar 2025 09:32:32 +0000
Message-ID: <393345.patch.30c57d53bcba@nixpkgs.nixlore.dev>
In-Reply-To: <393345@nixpkgs.nixlore.dev>
References: <393345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393345/commits/30c57d53bcba05f37eaebea761c25f81fcd6371e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/service/portable/lib.nix | 46 ++++++++++---------
 1 file changed, 24 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/system/service/portable/lib.nix b/nixos/modules/system/service/portable/lib.nix
index 5e5b8b662b68..0529f81f8561 100644
--- a/nixos/modules/system/service/portable/lib.nix
+++ b/nixos/modules/system/service/portable/lib.nix
@@ -3,29 +3,31 @@ let
   inherit (lib) concatLists mapAttrsToList showOption;
 in
 rec {
-  flattenMapServicesConfigToList = f: loc: config:
+  flattenMapServicesConfigToList =
+    f: loc: config:
     f loc config
-    ++ concatLists
-        (mapAttrsToList
-          (k: v:
-            flattenMapServicesConfigToList
-              f
-              (loc ++ ["services" k])
-              v)
-          config.services);
+    ++ concatLists (
+      mapAttrsToList (
+        k: v:
+        flattenMapServicesConfigToList f (
+          loc
+          ++ [
+            "services"
+            k
+          ]
+        ) v
+      ) config.services
+    );
 
-  getWarnings =
-    flattenMapServicesConfigToList
-      (loc: config:
-        map (msg: "in ${showOption loc}: ${msg}") config.warnings);
+  getWarnings = flattenMapServicesConfigToList (
+    loc: config: map (msg: "in ${showOption loc}: ${msg}") config.warnings
+  );
 
-  getAssertions =
-    flattenMapServicesConfigToList
-      (loc: config:
-        map
-          (ass: {
-            message = "in ${showOption loc}: ${ass.message}";
-            assertion = ass.assertion;
-          })
-          config.assertions);
+  getAssertions = flattenMapServicesConfigToList (
+    loc: config:
+    map (ass: {
+      message = "in ${showOption loc}: ${ass.message}";
+      assertion = ass.assertion;
+    }) config.assertions
+  );
 }
