From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] meson: replace hardcoded python command
Date: Fri, 24 May 2024 03:35:27 +0000
Message-ID: <313977.c2128463056@nixpkgs.nixlore.dev>
In-Reply-To: <313977@nixpkgs.nixlore.dev>
References: <313977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313977#issuecomment-2128463056
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meson tests probably also need a small hack since they expect python3 in PATH, unless that’s already in another PR or I’m missing something here—the changes in this PR are good, but I can’t build pypy310.pkgs.meson from your branch as-is, which I assume is your intention.

E.g.

diff pkgs/by-name/me/meson/package.nix
```diff
diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index b3cf409fa437..6610b9000be7 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -1,8 +1,8 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, buildPackages
 , installShellFiles
-, coreutils
 , darwin
 , libxcrypt
 , openldap
@@ -15,6 +15,26 @@
 
 let
   inherit (darwin.apple_sdk.frameworks) AppKit Cocoa Foundation LDAP OpenAL OpenGL;
+
+  # Meson relies heavily on Python executable being named python3 for tests, so
+  # we give it a wrapper that executes appropriate executable.
+  pythonWrapper = buildPackages.writeCBin "python3" ''
+    #include <assert.h>
+    #include <errno.h>
+    #include <stdio.h>
+    #include <string.h>
+    #include <unistd.h>
+
+    const char* argv0 = "${python3.executable}";
+
+    int main(int argc, char *argv[]) {
+      assert(argc > 0);
+      argv[0] = argv0;
+      execvp(argv0, argv);
+      fprintf(stderr, "python3: %s: %s\n", argv0, strerror(errno));
+      return 1;
+    }
+  '';
 in
 python3.pkgs.buildPythonApplication rec {
   pname = "meson";
@@ -80,6 +100,8 @@ python3.pkgs.buildPythonApplication rec {
   nativeCheckInputs = [
     ninja
     pkg-config
+  ] ++ lib.optionals python3.isPyPy [
+    pythonWrapper
   ];
 
   checkInputs = [
@@ -95,14 +117,18 @@ python3.pkgs.buildPythonApplication rec {
     openldap
   ];
 
+  disallowedReferences = lib.optionals python3.isPyPy [
+    pythonWrapper
+  ];
+
   checkPhase = lib.concatStringsSep "\n" ([
     "runHook preCheck"
     ''
-      patchShebangs 'test cases'
+      patchShebangs --build 'test cases'
       substituteInPlace \
         'test cases/native/8 external program shebang parsing/script.int.in' \
         'test cases/common/273 customtarget exe for test/generate.py' \
-          --replace /usr/bin/env ${coreutils}/bin/env
+          --replace-fail /usr/bin/env ${buildPackages.coreutils}/bin/env
     ''
   ]
   # Remove problematic tests
@@ -139,7 +165,7 @@ python3.pkgs.buildPythonApplication rec {
     rm $out/nix-support/propagated-build-inputs
 
     substituteInPlace "$out/share/bash-completion/completions/meson" \
-      --replace "python3 -c " "${python3.interpreter} -c "
+      --replace-fail "python3 -c " "${python3.interpreter} -c "
   '';
 
   setupHook = ./setup-hook.sh;
```
