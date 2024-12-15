From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] replaceVarsWith: fix checkPhase with dir set
Date: Sun, 15 Dec 2024 12:22:07 +0000
Message-ID: <365347.patch.321bd31b6064@nixpkgs.nixlore.dev>
In-Reply-To: <365347@nixpkgs.nixlore.dev>
References: <365347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365347/commits/321bd31b60641009ac87e1b934d6bfde1f4c1d9e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../replace-vars/replace-vars-with.nix        |   6 +-
 pkgs/test/replace-vars/default.nix            | 203 ++++++++++--------
 2 files changed, 112 insertions(+), 97 deletions(-)

diff --git a/pkgs/build-support/replace-vars/replace-vars-with.nix b/pkgs/build-support/replace-vars/replace-vars-with.nix
index 90ccf508f7ba..14a1e6a8e1e3 100644
--- a/pkgs/build-support/replace-vars/replace-vars-with.nix
+++ b/pkgs/build-support/replace-vars/replace-vars-with.nix
@@ -111,9 +111,9 @@ let
       in
       ''
         runHook preCheck
-        if grep -Pqe ${regex} "$out"; then
-          echo The following look like unsubstituted Nix identifiers that remain in "$out":
-          grep -Poe ${regex} "$out"
+        if grep -Pqe ${regex} "$target"; then
+          echo The following look like unsubstituted Nix identifiers that remain in "$target":
+          grep -Poe ${regex} "$target"
           echo Use the more precise '`substitute`' function if this check is in error.
           exit 1
         fi
diff --git a/pkgs/test/replace-vars/default.nix b/pkgs/test/replace-vars/default.nix
index 115836ba22ed..45d0ce52b7b0 100644
--- a/pkgs/test/replace-vars/default.nix
+++ b/pkgs/test/replace-vars/default.nix
@@ -1,117 +1,132 @@
 {
   replaceVars,
+  replaceVarsWith,
   emptyDirectory,
   emptyFile,
+  lib,
   runCommand,
   testers,
 }:
 let
   inherit (testers) testEqualContents testBuildFailure;
-in
-{
-  # Success case for `replaceVars`.
-  replaceVars = testEqualContents {
-    assertion = "replaceVars";
-    actual = replaceVars ./source.txt {
-      free = "free";
-      "equal in" = "are the same in";
-      brotherhood = "shared humanity";
-    };
 
-    expected = builtins.toFile "expected" ''
-      All human beings are born free and are the same in dignity and rights.
-      They are endowed with reason and conscience and should act towards
-      one another in a spirit of shared humanity.
+  mkTests =
+    callReplaceVars:
+    lib.recurseIntoAttrs {
+      succeeds = testEqualContents {
+        assertion = "replaceVars-succeeds";
+        actual = callReplaceVars ./source.txt {
+          free = "free";
+          "equal in" = "are the same in";
+          brotherhood = "shared humanity";
+        };
 
-        -- eroosevelt@humanrights.un.org
-    '';
-  };
+        expected = builtins.toFile "expected" ''
+          All human beings are born free and are the same in dignity and rights.
+          They are endowed with reason and conscience and should act towards
+          one another in a spirit of shared humanity.
 
-  # There might eventually be a usecase for this, but it's not supported at the moment.
-  replaceVars-fails-on-directory =
-    runCommand "replaceVars-fails" { failed = testBuildFailure (replaceVars emptyDirectory { }); }
-      ''
-        grep -e "ERROR: file.*empty-directory.*does not exist" $failed/testBuildFailure.log
-        touch $out
-      '';
+            -- eroosevelt@humanrights.un.org
+        '';
+      };
 
-  replaceVars-fails-in-build-phase =
-    runCommand "replaceVars-fails"
-      { failed = testBuildFailure (replaceVars emptyFile { not-found = "boo~"; }); }
-      ''
-        grep -e "ERROR: pattern @not-found@ doesn't match anything in file.*empty-file" $failed/testBuildFailure.log
-        touch $out
-      '';
+      # There might eventually be a usecase for this, but it's not supported at the moment.
+      fails-on-directory =
+        runCommand "replaceVars-fails" { failed = testBuildFailure (callReplaceVars emptyDirectory { }); }
+          ''
+            grep -e "ERROR: file.*empty-directory.*does not exist" $failed/testBuildFailure.log
+            touch $out
+          '';
 
-  replaceVars-fails-in-check-phase =
-    runCommand "replaceVars-fails"
-      {
-        failed =
-          let
-            src = builtins.toFile "source.txt" ''
-              Header.
-              before @whatIsThis@ middle @It'sOdd2Me@ after.
-              @cannot detect due to space@
-              Trailer.
-            '';
-          in
-          testBuildFailure (replaceVars src { });
-      }
-      ''
-        grep -e "unsubstituted Nix identifiers.*source.txt" $failed/testBuildFailure.log
-        grep -F "@whatIsThis@" $failed/testBuildFailure.log
-        grep -F "@It'sOdd2Me@" $failed/testBuildFailure.log
-        grep -F 'more precise `substitute` function' $failed/testBuildFailure.log
+      fails-in-build-phase =
+        runCommand "replaceVars-fails"
+          { failed = testBuildFailure (callReplaceVars emptyFile { not-found = "boo~"; }); }
+          ''
+            grep -e "ERROR: pattern @not-found@ doesn't match anything in file.*empty-file" $failed/testBuildFailure.log
+            touch $out
+          '';
 
-        # Shouldn't see irrelevant details.
-        ! grep -q -E -e "Header|before|middle|after|Trailer" $failed/testBuildFailure.log
+      fails-in-check-phase =
+        runCommand "replaceVars-fails"
+          {
+            failed =
+              let
+                src = builtins.toFile "source.txt" ''
+                  Header.
+                  before @whatIsThis@ middle @It'sOdd2Me@ after.
+                  @cannot detect due to space@
+                  Trailer.
+                '';
+              in
+              testBuildFailure (callReplaceVars src { });
+          }
+          ''
+            grep -e "unsubstituted Nix identifiers.*source.txt" $failed/testBuildFailure.log
+            grep -F "@whatIsThis@" $failed/testBuildFailure.log
+            grep -F "@It'sOdd2Me@" $failed/testBuildFailure.log
+            grep -F 'more precise `substitute` function' $failed/testBuildFailure.log
 
-        # Shouldn't see the "cannot detect" version.
-        ! grep -q -F "cannot detect due to space" $failed/testBuildFailure.log
+            # Shouldn't see irrelevant details.
+            ! grep -q -E -e "Header|before|middle|after|Trailer" $failed/testBuildFailure.log
 
-        touch $out
-      '';
+            # Shouldn't see the "cannot detect" version.
+            ! grep -q -F "cannot detect due to space" $failed/testBuildFailure.log
 
-  replaceVars-succeeds-with-exemption = testEqualContents {
-    assertion = "replaceVars-succeeds-with-exemption";
-    actual = replaceVars ./source.txt {
-      free = "free";
-      "equal in" = "are the same in";
-      brotherhood = null;
-    };
+            touch $out
+          '';
 
-    expected = builtins.toFile "expected" ''
-      All human beings are born free and are the same in dignity and rights.
-      They are endowed with reason and conscience and should act towards
-      one another in a spirit of @brotherhood@.
+      succeeds-with-exemption = testEqualContents {
+        assertion = "replaceVars-succeeds";
+        actual = callReplaceVars ./source.txt {
+          free = "free";
+          "equal in" = "are the same in";
+          brotherhood = null;
+        };
 
-        -- eroosevelt@humanrights.un.org
-    '';
-  };
+        expected = builtins.toFile "expected" ''
+          All human beings are born free and are the same in dignity and rights.
+          They are endowed with reason and conscience and should act towards
+          one another in a spirit of @brotherhood@.
 
-  replaceVars-fails-in-check-phase-with-exemption =
-    runCommand "replaceVars-fails-with-exemption"
-      {
-        failed =
-          let
-            src = builtins.toFile "source.txt" ''
-              @a@
-              @b@
-              @c@
-            '';
-          in
-          testBuildFailure (
-            replaceVars src {
-              a = "a";
-              b = null;
-            }
-          );
-      }
-      ''
-        grep -e "unsubstituted Nix identifiers.*source.txt" $failed/testBuildFailure.log
-        grep -F "@c@" $failed/testBuildFailure.log
-        ! grep -F "@b@" $failed/testBuildFailure.log
+            -- eroosevelt@humanrights.un.org
+        '';
+      };
 
-        touch $out
-      '';
+      fails-in-check-phase-with-exemption =
+        runCommand "replaceVars-fails"
+          {
+            failed =
+              let
+                src = builtins.toFile "source.txt" ''
+                  @a@
+                  @b@
+                  @c@
+                '';
+              in
+              testBuildFailure (
+                callReplaceVars src {
+                  a = "a";
+                  b = null;
+                }
+              );
+          }
+          ''
+            grep -e "unsubstituted Nix identifiers.*source.txt" $failed/testBuildFailure.log
+            grep -F "@c@" $failed/testBuildFailure.log
+            ! grep -F "@b@" $failed/testBuildFailure.log
+
+            touch $out
+          '';
+    };
+in
+{
+  replaceVars = mkTests replaceVars;
+  replaceVarsWith = mkTests (
+    src: replacements:
+    replaceVarsWith {
+      inherit src replacements;
+      dir = "bin";
+      isExecutable = true;
+    }
+  );
 }
