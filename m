From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] taskwarrior3: simplify tests patchShebangs
Date: Wed, 18 Dec 2024 00:24:46 +0000
Message-ID: <366026.patch.645d0d8c8261@nixpkgs.nixlore.dev>
In-Reply-To: <366026@nixpkgs.nixlore.dev>
References: <366026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366026/commits/645d0d8c82619e892e67224c8d6475f195baaa05
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taskwarrior3/package.nix | 32 +++++++++++++-----------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
index 078c4542052d..659ba0c98060 100644
--- a/pkgs/by-name/ta/taskwarrior3/package.nix
+++ b/pkgs/by-name/ta/taskwarrior3/package.nix
@@ -48,20 +48,24 @@ stdenv.mkDerivation (finalAttrs: {
   postUnpack = ''
     export CARGO_HOME=$PWD/.cargo
   '';
-  # Test failures, see:
-  # https://github.com/GothenburgBitFactory/taskwarrior/issues/3727
   failingTests = [
+    # It would be very hard to make this test succeed, as the bash completion
+    # needs to be installed and the builder's `bash` should be aware of it.
+    # Doesn't worth the effort. See also:
+    # https://github.com/GothenburgBitFactory/taskwarrior/issues/3727
     "bash_completion.test.py"
-    "hooks.env.test.py"
-    "hooks.on-add.test.py"
-    "hooks.on-launch.test.py"
-    "hooks.on-modify.test.py"
-    "hooks.on-exit.test.py"
   ];
-  preConfigure = ''
-    substituteInPlace test/CMakeLists.txt \
-      ${lib.concatMapStringsSep "\\\n  " (t: "--replace-fail ${t} '' ") finalAttrs.failingTests}
-  '';
+  # Contains Bash and Python scripts used while testing.
+  preConfigure =
+    ''
+      # https://github.com/GothenburgBitFactory/taskwarrior/pull/3728
+      chmod -R +x test/test_hooks
+      patchShebangs test
+    ''
+    + lib.optionalString (builtins.length finalAttrs.failingTests > 0) ''
+      substituteInPlace test/CMakeLists.txt \
+        ${lib.concatMapStringsSep "\\\n  " (t: "--replace-fail ${t} '' ") finalAttrs.failingTests}
+    '';
 
   strictDeps = true;
   nativeBuildInputs = [
@@ -79,12 +83,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
+  # See:
+  # https://github.com/GothenburgBitFactory/taskwarrior/blob/v3.2.0/doc/devel/contrib/development.md#run-the-test-suite
   preCheck = ''
-    # See:
-    # https://github.com/GothenburgBitFactory/taskwarrior/blob/v3.2.0/doc/devel/contrib/development.md#run-the-test-suite
     make test_runner
-    # Otherwise all '/usr/bin/env python' shebangs are not found by ctest
-    patchShebangs test/*.py test/*/*.py
   '';
   nativeCheckInputs = [
     python3
