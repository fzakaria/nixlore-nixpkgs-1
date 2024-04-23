From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] fixup! testers.testVersion: add parameter and executable parameters
Date: Tue, 23 Apr 2024 15:12:58 +0000
Message-ID: <306307.patch.adfc87780db6@nixpkgs.nixlore.dev>
In-Reply-To: <306307@nixpkgs.nixlore.dev>
References: <306307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306307/commits/adfc87780db6f9e1f6ac825257917c88b6952ac9
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/testers.chapter.md   |  2 +-
 pkgs/build-support/testers/default.nix | 38 ++++++++++++++------------
 2 files changed, 22 insertions(+), 18 deletions(-)

diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index 9735cd4b5973..6440f63b5e6f 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -88,7 +88,7 @@ A common usage of the `version` attribute is to specify `version = "v${version}"
 ```
 
 By default, the executable name is derived from the package's `meta.mainProgram` or, failing that, `pname` or `name`. It can be explicitly declared using the `executable` parameter.
-The command ran to test the version can be fully customised via the `command` parameter. This voids the effect of `executable` and `parameter`.
+The command ran to test the version can be fully customised via the `command` parameter, which is incompatible with `executable` and `parameter`.
 The version check only succeeds if the command ran exits with exit code 0. The `exitCode` parameter can be customised in case the program returns a different exit code when ran with the version parameter.
 
 :::
diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index ce58ea6a348c..663215e8f109 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -62,28 +62,32 @@
       command ? "${executable} ${parameter}",
       version ? package.version,
       exitCode ? 0,
-    }: runCommand "${package.name}-test-version" { nativeBuildInputs = [ package ]; meta.timeout = 60; } ''
-      set +e
-      output=$(${command} 2>&1)
-      exitCode=$?
-      set -e
+    }@args:
+    if args ? command && (args ? executable || args ? parameter) then
+      throw "testers.testVersion's `command` is incompatible with `executable` and `parameter`"
+    else
+      runCommand "${package.name}-test-version" { nativeBuildInputs = [ package ]; meta.timeout = 60; } ''
+        set +e
+        output=$(${command} 2>&1)
+        exitCode=$?
+        set -e
 
-      if [ $exitCode == ${toString exitCode} ]; then
-        if grep -Fw -- "${version}" - <<< "$output"; then
-          echo "$output" > $out
+        if [ $exitCode == ${toString exitCode} ]; then
+          if grep -Fw -- "${version}" - <<< "$output"; then
+            echo "$output" > $out
+          else
+            echo "Version string '${version}' not found!" >&2
+            echo "The output was:" >&2
+            echo "$output" >&2
+            exit 1
+          fi
         else
-          echo "Version string '${version}' not found!" >&2
-          echo "The output was:" >&2
+          echo -n ${lib.escapeShellArg command} >&2
+          echo " returned a non-zero exit code." >&2
           echo "$output" >&2
           exit 1
         fi
-      else
-        echo -n ${lib.escapeShellArg command} >&2
-        echo " returned a non-zero exit code." >&2
-        echo "$output" >&2
-        exit 1
-      fi
-    '';
+      '';
 
   # See doc/builders/testers.chapter.md or
   # https://nixos.org/manual/nixpkgs/unstable/#tester-invalidateFetcherByDrvHash
