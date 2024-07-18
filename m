From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] test.testers: add failing tests for testers.testEqualContents
Date: Thu, 18 Jul 2024 15:45:40 +0000
Message-ID: <328208.patch.b63136687006@nixpkgs.nixlore.dev>
In-Reply-To: <328208@nixpkgs.nixlore.dev>
References: <328208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328208/commits/b63136687006c38e1cc5ea9c57a9466379eea9f1
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change adds tests for tests.testEqualContents to demonstrate that
the current implementation is failing in some cases.
---
 pkgs/build-support/testers/test/default.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/testers/test/default.nix b/pkgs/build-support/testers/test/default.nix
index a815fe63e416..ae7bbe810fa9 100644
--- a/pkgs/build-support/testers/test/default.nix
+++ b/pkgs/build-support/testers/test/default.nix
@@ -99,19 +99,35 @@ lib.recurseIntoAttrs {
   };
 
   testEqualContents = lib.recurseIntoAttrs {
-    happy = testers.testEqualContents {
+    equalDir = testers.testEqualContents {
       assertion = "The same directory contents at different paths are recognized as equal";
       expected = runCommand "expected" {} ''
         mkdir -p $out/c
         echo a >$out/a
         echo b >$out/b
         echo d >$out/c/d
+        echo e >$out/e
+        chmod a+x $out/e
       '';
       actual = runCommand "actual" {} ''
         mkdir -p $out/c
         echo a >$out/a
         echo b >$out/b
         echo d >$out/c/d
+        echo e >$out/e
+        chmod a+x $out/e
+      '';
+    };
+
+    equalExe = testers.testEqualContents {
+      assertion = "The same executable file contents at different paths are recognized as equal";
+      expected = runCommand "expected" { } ''
+        echo test >$out
+        chmod a+x $out
+      '';
+      actual = runCommand "actual" { } ''
+        echo test >$out
+        chmod a+x $out
       '';
     };
 
