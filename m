From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql: add doc/man outputChecks for all versions
Date: Fri, 03 Jan 2025 20:41:31 +0000
Message-ID: <370714.patch.cb4b0fd769d0@nixpkgs.nixlore.dev>
In-Reply-To: <370714@nixpkgs.nixlore.dev>
References: <370714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370714/commits/cb4b0fd769d03b38c3ecf9e4f3a4c398dfecfa84
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See a0919c7eeda731b1f8e2948d9feebb4ad9b89aab for rationale.
---
 pkgs/servers/sql/postgresql/generic.nix | 81 ++++++++++++-------------
 1 file changed, 39 insertions(+), 42 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 2effd687e8e4..db3c8c3339e5 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -146,52 +146,49 @@ let
         "lib"
         "man"
       ];
-      outputChecks =
-        {
-          out = {
-            disallowedReferences = [
-              "dev"
-              "doc"
-              "man"
-            ];
-            disallowedRequisites = [
-              stdenv'.cc
-              llvmPackages.llvm.out
-            ] ++ (map lib.getDev (builtins.filter (drv: drv ? "dev") finalAttrs.buildInputs));
-          };
+      outputChecks = {
+        out = {
+          disallowedReferences = [
+            "dev"
+            "doc"
+            "man"
+          ];
+          disallowedRequisites = [
+            stdenv'.cc
+            llvmPackages.llvm.out
+          ] ++ (map lib.getDev (builtins.filter (drv: drv ? "dev") finalAttrs.buildInputs));
+        };
 
-          lib = {
-            disallowedReferences = [
-              "out"
-              "dev"
-              "doc"
-              "man"
-            ];
-            disallowedRequisites = [
-              stdenv'.cc
-              llvmPackages.llvm.out
-            ] ++ (map lib.getDev (builtins.filter (drv: drv ? "dev") finalAttrs.buildInputs));
-          };
-        }
-        // lib.optionalAttrs (atLeast "14" && olderThan "15") {
-          # TODO: Make this unconditional via staging because of number of rebuilds.
-          doc = {
-            disallowedReferences = [
-              "out"
-              "dev"
-              "man"
-            ];
-          };
+        lib = {
+          disallowedReferences = [
+            "out"
+            "dev"
+            "doc"
+            "man"
+          ];
+          disallowedRequisites = [
+            stdenv'.cc
+            llvmPackages.llvm.out
+          ] ++ (map lib.getDev (builtins.filter (drv: drv ? "dev") finalAttrs.buildInputs));
+        };
 
-          man = {
-            disallowedReferences = [
-              "out"
-              "dev"
-              "doc"
-            ];
-          };
+        doc = {
+          disallowedReferences = [
+            "out"
+            "dev"
+            "man"
+          ];
         };
 
+        man = {
+          disallowedReferences = [
+            "out"
+            "dev"
+            "doc"
+          ];
+        };
+      };
+
       strictDeps = true;
 
       buildInputs =
