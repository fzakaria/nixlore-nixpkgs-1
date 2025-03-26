From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] testers.testEqualContents: Fix diffoscope false positive
Date: Wed, 26 Mar 2025 12:05:13 +0000
Message-ID: <393381.patch.36eba9ca9e1d@nixpkgs.nixlore.dev>
In-Reply-To: <393381@nixpkgs.nixlore.dev>
References: <393381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393381/commits/36eba9ca9e1df847d5fbff20f466d4d0c4fc0619
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/393375
---
 pkgs/build-support/testers/default.nix      | 35 ++++++++++++++++++---
 pkgs/build-support/testers/test/default.nix | 13 ++++++++
 2 files changed, 44 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index ee1c91eece87..22cbb065e4f3 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -54,7 +54,9 @@
   } ''
     echo "Checking:"
     printf '%s\n' "$assertion"
-    if ! diffoscope --no-progress --text-color=always --exclude-directory-metadata=no -- "$actual" "$expected"
+    # --exclude-directory-metadata=yes: This reports false positives such as the internal directory sizes,
+    # so we work around this by excluding the directory metadata, and then checking the executable bits later.
+    if ! diffoscope --no-progress --text-color=always --exclude-directory-metadata=yes -- "$actual" "$expected"
     then
       echo
       echo 'Contents must be equal, but were not!'
@@ -62,11 +64,36 @@
       echo "+: expected,   at $expected"
       echo "-: unexpected, at $actual"
       false
+    fi
+
+    if [ -d "$expected" ] && [ -d "$actual" ]
+    then
+      (cd "$expected"; find . -type f -executable) | sort > expected-executables
+      (cd "$actual"; find . -type f -executable) | sort > actual-executables
+      if ! diff -U0 actual-executables expected-executables --color=always
+      then
+        echo
+        echo "Contents must be equal, but some files' executable bits don't match."
+        echo
+        echo "+: make this file executable in the actual contents"
+        echo "-: make this file non-executable in the actual contents"
+        false
+      fi
     else
-      echo "expected $expected and actual $actual match."
-      echo OK
-      touch -- "$out"
+      if [ -f "$expected" ] && [ -f "$actual" ] \
+        && (([ -x "$expected" ] && ! [ -x "$actual" ]) \
+          || (! [ -x "$expected" ] && [ -x "$actual" ]))
+      then
+        echo
+        echo "Contents must be equal, but the executable bit doesn't match."
+        echo "The file executable bits must match for NAR-style equality."
+        false
+      fi
     fi
+
+    echo "expected $expected and actual $actual match."
+    echo 'OK'
+    touch -- $out
   '';
 
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-testEqualArrayOrMap
diff --git a/pkgs/build-support/testers/test/default.nix b/pkgs/build-support/testers/test/default.nix
index fbcf6c0cad7d..feb6cfcc3b73 100644
--- a/pkgs/build-support/testers/test/default.nix
+++ b/pkgs/build-support/testers/test/default.nix
@@ -289,6 +289,19 @@ lib.recurseIntoAttrs {
       }
     );
 
+    unequalExe2 = testers.testBuildFailure (
+      testers.testEqualContents {
+        assertion = "Different file mode bits are not recognized as equal";
+        expected = runCommand "expected" { } ''
+          touch -- "$out"
+        '';
+        actual = runCommand "actual" { } ''
+          touch -- "$out"
+          chmod a+x -- "$out"
+        '';
+      }
+    );
+
     unequalExeInDir = testers.testBuildFailure (
       testers.testEqualContents {
         assertion = "Different file mode bits are not recognized as equal in directory";
