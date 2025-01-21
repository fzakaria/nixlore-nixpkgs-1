From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.replaceVars.replaceVarsWith: fix
Date: Tue, 21 Jan 2025 19:14:21 +0000
Message-ID: <375620.patch.d07168dccb20@nixpkgs.nixlore.dev>
In-Reply-To: <375620@nixpkgs.nixlore.dev>
References: <375620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375620/commits/d07168dccb208dc9471c106589ef76c0175869f7
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This never worked properly, but it does now.
---
 pkgs/test/replace-vars/default.nix | 56 ++++++++++++++++++------------
 1 file changed, 34 insertions(+), 22 deletions(-)

diff --git a/pkgs/test/replace-vars/default.nix b/pkgs/test/replace-vars/default.nix
index 45d0ce52b7b0..7d9200a2cf08 100644
--- a/pkgs/test/replace-vars/default.nix
+++ b/pkgs/test/replace-vars/default.nix
@@ -11,7 +11,7 @@ let
   inherit (testers) testEqualContents testBuildFailure;
 
   mkTests =
-    callReplaceVars:
+    callReplaceVars: mkExpectation:
     lib.recurseIntoAttrs {
       succeeds = testEqualContents {
         assertion = "replaceVars-succeeds";
@@ -21,13 +21,15 @@ let
           brotherhood = "shared humanity";
         };
 
-        expected = builtins.toFile "expected" ''
-          All human beings are born free and are the same in dignity and rights.
-          They are endowed with reason and conscience and should act towards
-          one another in a spirit of shared humanity.
+        expected = mkExpectation (
+          builtins.toFile "source.txt" ''
+            All human beings are born free and are the same in dignity and rights.
+            They are endowed with reason and conscience and should act towards
+            one another in a spirit of shared humanity.
 
-            -- eroosevelt@humanrights.un.org
-        '';
+              -- eroosevelt@humanrights.un.org
+          ''
+        );
       };
 
       # There might eventually be a usecase for this, but it's not supported at the moment.
@@ -83,13 +85,15 @@ let
           brotherhood = null;
         };
 
-        expected = builtins.toFile "expected" ''
-          All human beings are born free and are the same in dignity and rights.
-          They are endowed with reason and conscience and should act towards
-          one another in a spirit of @brotherhood@.
+        expected = mkExpectation (
+          builtins.toFile "source.txt" ''
+            All human beings are born free and are the same in dignity and rights.
+            They are endowed with reason and conscience and should act towards
+            one another in a spirit of @brotherhood@.
 
-            -- eroosevelt@humanrights.un.org
-        '';
+              -- eroosevelt@humanrights.un.org
+          ''
+        );
       };
 
       fails-in-check-phase-with-exemption =
@@ -120,13 +124,21 @@ let
     };
 in
 {
-  replaceVars = mkTests replaceVars;
-  replaceVarsWith = mkTests (
-    src: replacements:
-    replaceVarsWith {
-      inherit src replacements;
-      dir = "bin";
-      isExecutable = true;
-    }
-  );
+  replaceVars = mkTests replaceVars lib.id;
+  replaceVarsWith =
+    mkTests
+      (
+        src: replacements:
+        replaceVarsWith {
+          inherit src replacements;
+          dir = "bin";
+          isExecutable = true;
+        }
+      )
+      (
+        file:
+        runCommand "expected" { inherit file; } ''
+          install -Dm755 "$file" "$out/bin/$(stripHash "$file")"
+        ''
+      );
 }
