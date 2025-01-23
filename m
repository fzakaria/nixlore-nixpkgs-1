From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] racket: fix failure to find executable
Date: Thu, 23 Jan 2025 03:15:54 +0000
Message-ID: <375992.patch.3a8ef07df707@nixpkgs.nixlore.dev>
In-Reply-To: <375992@nixpkgs.nixlore.dev>
References: <375992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375992/commits/3a8ef07df70750437bf783c1448379369f7d9d25
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #377763.
---
 .../interpreters/racket/default.nix           |  9 +++
 .../racket/patches/force-cs-variant.patch     | 12 ++++
 .../racket/tests/get-version-and-variant.nix  | 58 ++++++++++++-------
 3 files changed, 59 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/development/interpreters/racket/patches/force-cs-variant.patch

diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
index 2f624f400611..45ee63f0ec7e 100644
--- a/pkgs/development/interpreters/racket/default.nix
+++ b/pkgs/development/interpreters/racket/default.nix
@@ -60,6 +60,15 @@ minimal.overrideAttrs (
       wrapGAppsHook3
     ];
 
+    patches = prevAttrs.patches or [ ] ++ [
+      /*
+        Hardcode variant detection because nixpkgs wraps the Racket binary making it
+        fail to detect its variant at runtime.
+        https://github.com/NixOS/nixpkgs/issues/114993#issuecomment-812951247
+      */
+      ./patches/force-cs-variant.patch
+    ];
+
     preBuild =
       let
         libPaths = makeLibPaths finalAttrs.buildInputs;
diff --git a/pkgs/development/interpreters/racket/patches/force-cs-variant.patch b/pkgs/development/interpreters/racket/patches/force-cs-variant.patch
new file mode 100644
index 000000000000..52bb537a1f06
--- /dev/null
+++ b/pkgs/development/interpreters/racket/patches/force-cs-variant.patch
@@ -0,0 +1,12 @@
+--- old/collects/setup/variant.rkt
++++ new/collects/setup/variant.rkt
+@@ -7,7 +7,8 @@
+ (provide variant-suffix
+          script-variant?)
+
+-(define plain-variant
++(define plain-variant 'cs)
++#;(define plain-variant
+   (delay/sync
+    (cond
+      [(cross-installation?)
diff --git a/pkgs/development/interpreters/racket/tests/get-version-and-variant.nix b/pkgs/development/interpreters/racket/tests/get-version-and-variant.nix
index c81cb7719380..870542f8f6c0 100644
--- a/pkgs/development/interpreters/racket/tests/get-version-and-variant.nix
+++ b/pkgs/development/interpreters/racket/tests/get-version-and-variant.nix
@@ -1,27 +1,45 @@
-{ runCommandLocal, racket }:
+{
+  lib,
+  runCommandLocal,
+  racket,
+}:
 
 runCommandLocal "racket-test-get-version-and-variant"
   {
     nativeBuildInputs = [ racket ];
   }
-  ''
-    expectation="${racket.version}"
+  (
+    lib.concatLines (
+      builtins.map
+        (
+          { expectation, output }:
+          ''
+            expectation="${expectation}"
 
-    output="$(racket -e '(display (version))')"
+            output="${output}"
 
-    if test "$output" != "$expectation"; then
-        echo "output mismatch: expected ''${expectation}, but got ''${output}"
-        exit 1
-    fi
-
-    expectation="cs"
-
-    output="$(racket -e '(require launcher/launcher) (display (current-launcher-variant))')"
-
-    if test "$output" != "$expectation"; then
-        echo "output mismatch: expected ''${expectation}, but got ''${output}"
-        exit 1
-    fi
-
-    touch $out
-  ''
+            if test "$output" != "$expectation"; then
+                echo "output mismatch: expected ''${expectation}, but got ''${output}"
+                exit 1
+            fi
+          ''
+        )
+        [
+          {
+            expectation = racket.version;
+            output = "$(racket -e '(display (version))')";
+          }
+          {
+            expectation = "cs";
+            output = "$(racket -e '(require launcher/launcher) (display (current-launcher-variant))')";
+          }
+          {
+            expectation = "${lib.getExe racket}";
+            output = "$(racket -e '(require compiler/find-exe) (display (find-exe))')";
+          }
+        ]
+    )
+    + ''
+      touch $out
+    ''
+  )
