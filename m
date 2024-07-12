From: "Mathew Polzin" <matt.polzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] idris2: add buildIdris tests
Date: Fri, 12 Jul 2024 19:31:16 +0000
Message-ID: <326636.patch.b2d1b5afe158@nixpkgs.nixlore.dev>
In-Reply-To: <326636@nixpkgs.nixlore.dev>
References: <326636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326636/commits/b2d1b5afe1589f4abfa80ab4fa0002be92eb19be
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/idris2/tests.nix | 129 ++++++++++++++++++--
 1 file changed, 116 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/compilers/idris2/tests.nix b/pkgs/development/compilers/idris2/tests.nix
index 9c367212021a..bb5cd140c90c 100644
--- a/pkgs/development/compilers/idris2/tests.nix
+++ b/pkgs/development/compilers/idris2/tests.nix
@@ -1,9 +1,12 @@
 {
   stdenv,
+  runCommand,
   lib,
   pname,
   idris2,
+  idris2Packages,
   zsh,
+  tree,
 }:
 
 let
@@ -17,17 +20,17 @@ let
     let
       packageString = builtins.concatStringsSep " " (map (p: "--package " + p) packages);
     in
-    stdenv.mkDerivation {
-      name = "${pname}-${testName}";
-      meta.timeout = 60;
+    runCommand "${pname}-${testName}"
+      {
+        meta.timeout = 60;
 
-      # with idris2 compiled binaries assume zsh is available on darwin, but that
-      # is not the case with pure nix environments. Thus, we need to include zsh
-      # when we build for darwin in tests. While this is impure, this is also what
-      # we find in real darwin hosts.
-      nativeBuildInputs = lib.optionals stdenv.isDarwin [ zsh ];
-
-      buildCommand = ''
+        # with idris2 compiled binaries assume zsh is available on darwin, but that
+        # is not the case with pure nix environments. Thus, we need to include zsh
+        # when we build for darwin in tests. While this is impure, this is also what
+        # we find in real darwin hosts.
+        nativeBuildInputs = lib.optionals stdenv.isDarwin [ zsh ];
+      }
+      ''
         set -eo pipefail
 
         cat > packageTest.idr <<HERE
@@ -47,11 +50,43 @@ let
 
         touch $out
       '';
-    };
+
+  testBuildIdris =
+    {
+      testName,
+      buildIdrisArgs,
+      makeExecutable,
+      expectedTree,
+    }:
+    let
+      final = pkg: if makeExecutable then pkg.executable else pkg.library { };
+      idrisPkg = final (idris2Packages.buildIdris buildIdrisArgs);
+    in
+    runCommand "${pname}-${testName}"
+      {
+        meta.timeout = 60;
+
+        nativeBuildInputs = [ tree ];
+      }
+      ''
+        GOT="$(tree ${idrisPkg} | tail -n +2)"
+
+        if [ "$GOT" = '${expectedTree}' ]; then
+          echo "${testName} SUCCESS"
+        else
+          >&2 echo "Got:
+          $GOT"
+          >&2 echo 'want:
+          ${expectedTree}'
+          exit 1
+        fi
+
+        touch $out
+      '';
 in
 {
   # Simple hello world compiles, runs and outputs as expected
-  hello-world = testCompileAndRun {
+  helloWorld = testCompileAndRun {
     testName = "hello-world";
     code = ''
       module Main
@@ -63,7 +98,7 @@ in
   };
 
   # Data.Vect.Sort is available via --package contrib
-  use-contrib = testCompileAndRun {
+  useContrib = testCompileAndRun {
     testName = "use-contrib";
     packages = [ "contrib" ];
     code = ''
@@ -80,4 +115,72 @@ in
     '';
     want = "[1, 3, 5]";
   };
+
+  buildLibrary = testBuildIdris {
+    testName = "library-package";
+    buildIdrisArgs = {
+      ipkgName = "pkg";
+      idrisLibraries = [ idris2Packages.idris2Api ];
+      src = runCommand "library-package-src" { } ''
+        mkdir $out
+
+        cat > $out/Main.idr <<EOF
+        module Main
+
+        import Compiler.ANF -- from Idris2Api
+
+        hello : String
+        hello = "world"
+        EOF
+
+        cat > $out/pkg.ipkg <<EOF
+        package pkg
+        modules = Main
+        depends = idris2
+        EOF
+      '';
+    };
+    makeExecutable = false;
+    expectedTree = ''
+      `-- lib
+          `-- idris2-0.7.0
+              `-- pkg-0
+                  |-- 2023090800
+                  |   |-- Main.ttc
+                  |   `-- Main.ttm
+                  `-- pkg.ipkg
+
+      5 directories, 3 files'';
+  };
+
+  buildExecutable = testBuildIdris {
+    testName = "executable-package";
+    buildIdrisArgs = {
+      ipkgName = "pkg";
+      idrisLibraries = [ ];
+      src = runCommand "executable-package-src" { } ''
+        mkdir $out
+
+        cat > $out/Main.idr <<EOF
+        module Main
+
+        main : IO ()
+        main = putStrLn "hi"
+        EOF
+
+        cat > $out/pkg.ipkg <<EOF
+        package pkg
+        modules = Main
+        main = Main
+        executable = mypkg
+        EOF
+      '';
+    };
+    makeExecutable = true;
+    expectedTree = ''
+      `-- bin
+          `-- mypkg
+
+      2 directories, 1 file'';
+  };
 }
