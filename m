From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/eval: support "10.rebuild-${kernel}: 1" labels
Date: Sun, 19 Jan 2025 00:45:13 +0000
Message-ID: <374922.patch.a226f13211ff@nixpkgs.nixlore.dev>
In-Reply-To: <374922@nixpkgs.nixlore.dev>
References: <374922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374922/commits/a226f13211ffedd597ac8bc44766ac8f4b8af946
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should restore the old behavior of ofborg
---
 ci/eval/compare/utils.nix | 59 ++++++++++++++++++++++-----------------
 1 file changed, 34 insertions(+), 25 deletions(-)

diff --git a/ci/eval/compare/utils.nix b/ci/eval/compare/utils.nix
index 04ac4f6e6162..8d707fbedbdd 100644
--- a/ci/eval/compare/utils.nix
+++ b/ci/eval/compare/utils.nix
@@ -182,36 +182,45 @@ rec {
     Turns
       {
         linux = 56;
-        darwin = 8;
+        darwin = 1;
       }
     into
       [
+        "10.rebuild-darwin: 1"
         "10.rebuild-darwin: 1-10"
         "10.rebuild-linux: 11-100"
       ]
   */
-  getLabels = lib.mapAttrsToList (
-    kernel: rebuildCount:
-    let
-      number =
-        if rebuildCount == 0 then
-          "0"
-        else if rebuildCount <= 10 then
-          "1-10"
-        else if rebuildCount <= 100 then
-          "11-100"
-        else if rebuildCount <= 500 then
-          "101-500"
-        else if rebuildCount <= 1000 then
-          "501-1000"
-        else if rebuildCount <= 2500 then
-          "1001-2500"
-        else if rebuildCount <= 5000 then
-          "2501-5000"
-        else
-          "5001+";
-
-    in
-    "10.rebuild-${kernel}: ${number}"
-  );
+  getLabels =
+    rebuildCountByKernel:
+    lib.concatLists (
+      lib.mapAttrsToList (
+        kernel: rebuildCount:
+        let
+          numbers =
+            if rebuildCount == 0 then
+              [ "0" ]
+            else if rebuildCount == 1 then
+              [
+                "1"
+                "1-10"
+              ]
+            else if rebuildCount <= 10 then
+              [ "1-10" ]
+            else if rebuildCount <= 100 then
+              [ "11-100" ]
+            else if rebuildCount <= 500 then
+              [ "101-500" ]
+            else if rebuildCount <= 1000 then
+              [ "501-1000" ]
+            else if rebuildCount <= 2500 then
+              [ "1001-2500" ]
+            else if rebuildCount <= 5000 then
+              [ "2501-5000" ]
+            else
+              [ "5001+" ];
+        in
+        lib.forEach numbers (number: "10.rebuild-${kernel}: ${number}")
+      ) rebuildCountByKernel
+    );
 }
