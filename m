From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meson: fix build for pypy
Date: Sat, 20 Jul 2024 18:01:44 +0000
Message-ID: <328711.patch.b9ce0acebe54@nixpkgs.nixlore.dev>
In-Reply-To: <328711@nixpkgs.nixlore.dev>
References: <328711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328711/commits/b9ce0acebe5437c591f04d21f319290113c691d1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meson/package.nix | 45 ++++++++++++++++++++++++-------
 1 file changed, 36 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index bdefa68e0390..6545e96e952b 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -1,9 +1,9 @@
 {
   lib,
   stdenv,
+  buildPackages,
   fetchFromGitHub,
   installShellFiles,
-  coreutils,
   libblocksruntime,
   llvmPackages,
   ninja,
@@ -13,6 +13,25 @@
   zlib,
 }:
 
+let
+  # Meson relies heavily on Python executable being named python3 for tests, so
+  # we give it a wrapper that executes appropriate executable.
+  pythonWrapper = buildPackages.writeCBin "python3" ''
+    #include <assert.h>
+    #include <errno.h>
+    #include <stdio.h>
+    #include <string.h>
+    #include <unistd.h>
+    const char* argv0 = "${python3.executable}";
+    int main(int argc, char *argv[]) {
+      assert(argc > 0);
+      argv[0] = argv0;
+      execvp(argv0, argv);
+      fprintf(stderr, "python3: %s: %s\n", argv0, strerror(errno));
+      return 1;
+    }
+  '';
+in
 python3.pkgs.buildPythonApplication rec {
   pname = "meson";
   version = "1.7.0";
@@ -68,10 +87,14 @@ python3.pkgs.buildPythonApplication rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  nativeCheckInputs = [
-    ninja
-    pkg-config
-  ];
+  nativeCheckInputs =
+    [
+      ninja
+      pkg-config
+    ]
+    ++ lib.optionals python3.pkgs.isPyPy [
+      pythonWrapper
+    ];
 
   checkInputs =
     [
@@ -84,15 +107,19 @@ python3.pkgs.buildPythonApplication rec {
       libblocksruntime
     ];
 
+  disallowedReferences = lib.optionals python3.isPyPy [
+    pythonWrapper
+  ];
+
   checkPhase = lib.concatStringsSep "\n" (
     [
       "runHook preCheck"
       ''
-        patchShebangs 'test cases'
+        patchShebangs --build 'test cases'
         substituteInPlace \
           'test cases/native/8 external program shebang parsing/script.int.in' \
           'test cases/common/274 customtarget exe for test/generate.py' \
-            --replace /usr/bin/env ${coreutils}/bin/env
+            --replace-fail /usr/bin/env ${buildPackages.coreutils}/bin/env
       ''
     ]
     # Remove problematic tests
@@ -118,7 +145,7 @@ python3.pkgs.buildPythonApplication rec {
       ]
     ))
     ++ [
-      ''HOME="$TMPDIR" python ./run_project_tests.py''
+      ''HOME="$TMPDIR" ${python3.executable} ./run_project_tests.py''
       "runHook postCheck"
     ]
   );
@@ -140,7 +167,7 @@ python3.pkgs.buildPythonApplication rec {
     rm $out/nix-support/propagated-build-inputs
 
     substituteInPlace "$out/share/bash-completion/completions/meson" \
-      --replace "python3 -c " "${python3.interpreter} -c "
+      --replace-fail "python3 -c " "${python3.interpreter} -c "
   '';
 
   setupHook = ./setup-hook.sh;
