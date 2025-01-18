From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] z3: run through nixfmt-rfc-style
Date: Sat, 18 Jan 2025 19:44:58 +0000
Message-ID: <374875.patch.af2543a99d3a@nixpkgs.nixlore.dev>
In-Reply-To: <374875@nixpkgs.nixlore.dev>
References: <374875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374875/commits/af2543a99d3a9fb6c729d5c37cb5509100ce060c
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2ad2eedce2138d3cbff95c1db32d5881221304ad)
---
 .../applications/science/logic/z3/default.nix | 185 ++++++++++--------
 1 file changed, 108 insertions(+), 77 deletions(-)

diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
index b8248a5370bf..91fa924906ac 100644
--- a/pkgs/applications/science/logic/z3/default.nix
+++ b/pkgs/applications/science/logic/z3/default.nix
@@ -1,97 +1,128 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, python
-, fixDarwinDylibNames
-, javaBindings ? false
-, ocamlBindings ? false
-, pythonBindings ? true
-, jdk ? null
-, ocaml ? null
-, findlib ? null
-, zarith ? null
-, writeScript
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python,
+  fixDarwinDylibNames,
+  javaBindings ? false,
+  ocamlBindings ? false,
+  pythonBindings ? true,
+  jdk ? null,
+  ocaml ? null,
+  findlib ? null,
+  zarith ? null,
+  writeScript,
 }:
 
 assert javaBindings -> jdk != null;
 assert ocamlBindings -> ocaml != null && findlib != null && zarith != null;
 
-let common = { version, sha256, patches ? [ ], tag ? "z3", doCheck ? true }:
-  stdenv.mkDerivation rec {
-    pname = "z3";
-    inherit version sha256 patches;
-    src = fetchFromGitHub {
-      owner = "Z3Prover";
-      repo = "z3";
-      rev = "${tag}-${version}";
-      sha256 = sha256;
-    };
+let
+  common =
+    {
+      version,
+      sha256,
+      patches ? [ ],
+      tag ? "z3",
+      doCheck ? true,
+    }:
+    stdenv.mkDerivation rec {
+      pname = "z3";
+      inherit version sha256 patches;
+      src = fetchFromGitHub {
+        owner = "Z3Prover";
+        repo = "z3";
+        rev = "${tag}-${version}";
+        sha256 = sha256;
+      };
 
-    strictDeps = true;
+      strictDeps = true;
 
-    nativeBuildInputs = [ python ]
-      ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames
-      ++ lib.optional javaBindings jdk
-      ++ lib.optionals ocamlBindings [ ocaml findlib ]
-    ;
-    propagatedBuildInputs = [ python.pkgs.setuptools ]
-      ++ lib.optionals ocamlBindings [ zarith ];
-    enableParallelBuilding = true;
+      nativeBuildInputs =
+        [ python ]
+        ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames
+        ++ lib.optional javaBindings jdk
+        ++ lib.optionals ocamlBindings [
+          ocaml
+          findlib
+        ];
+      propagatedBuildInputs = [ python.pkgs.setuptools ] ++ lib.optionals ocamlBindings [ zarith ];
+      enableParallelBuilding = true;
 
-    postPatch = lib.optionalString ocamlBindings ''
-      export OCAMLFIND_DESTDIR=$ocaml/lib/ocaml/${ocaml.version}/site-lib
-      mkdir -p $OCAMLFIND_DESTDIR/stublibs
-    '' + lib.optionalString ((lib.versionAtLeast python.version "3.12") && (lib.versionOlder version "4.8.14")) ''
-      # See https://github.com/Z3Prover/z3/pull/5729. This is a specialization of this patch for 4.8.5.
-      for file in scripts/mk_util.py src/api/python/CMakeLists.txt; do
-        substituteInPlace "$file" \
-          --replace-fail "distutils.sysconfig.get_python_lib()" "sysconfig.get_path('purelib')" \
-          --replace-fail "distutils.sysconfig" "sysconfig"
-      done
-    '';
+      postPatch =
+        lib.optionalString ocamlBindings ''
+          export OCAMLFIND_DESTDIR=$ocaml/lib/ocaml/${ocaml.version}/site-lib
+          mkdir -p $OCAMLFIND_DESTDIR/stublibs
+        ''
+        +
+          lib.optionalString
+            ((lib.versionAtLeast python.version "3.12") && (lib.versionOlder version "4.8.14"))
+            ''
+              # See https://github.com/Z3Prover/z3/pull/5729. This is a specialization of this patch for 4.8.5.
+              for file in scripts/mk_util.py src/api/python/CMakeLists.txt; do
+                substituteInPlace "$file" \
+                  --replace-fail "distutils.sysconfig.get_python_lib()" "sysconfig.get_path('purelib')" \
+                  --replace-fail "distutils.sysconfig" "sysconfig"
+              done
+            '';
 
-    configurePhase = lib.concatStringsSep " "
-      (
-        [ "${python.pythonOnBuildForHost.interpreter} scripts/mk_make.py --prefix=$out" ]
+      configurePhase =
+        lib.concatStringsSep " " (
+          [ "${python.pythonOnBuildForHost.interpreter} scripts/mk_make.py --prefix=$out" ]
           ++ lib.optional javaBindings "--java"
           ++ lib.optional ocamlBindings "--ml"
           ++ lib.optional pythonBindings "--python --pypkgdir=$out/${python.sitePackages}"
-      ) + "\n" + "cd build";
+        )
+        + "\n"
+        + "cd build";
 
-    inherit doCheck;
-    checkPhase = ''
-      make -j $NIX_BUILD_CORES test
-      ./test-z3 -a
-    '';
+      inherit doCheck;
+      checkPhase = ''
+        make -j $NIX_BUILD_CORES test
+        ./test-z3 -a
+      '';
 
-    postInstall = ''
-      mkdir -p $dev $lib
-      mv $out/lib $lib/lib
-      mv $out/include $dev/include
-    '' + lib.optionalString pythonBindings ''
-      mkdir -p $python/lib
-      mv $lib/lib/python* $python/lib/
-      ln -sf $lib/lib/libz3${stdenv.hostPlatform.extensions.sharedLibrary} $python/${python.sitePackages}/z3/lib/libz3${stdenv.hostPlatform.extensions.sharedLibrary}
-    '' + lib.optionalString javaBindings ''
-      mkdir -p $java/share/java
-      mv com.microsoft.z3.jar $java/share/java
-      moveToOutput "lib/libz3java.${stdenv.hostPlatform.extensions.sharedLibrary}" "$java"
-    '';
+      postInstall =
+        ''
+          mkdir -p $dev $lib
+          mv $out/lib $lib/lib
+          mv $out/include $dev/include
+        ''
+        + lib.optionalString pythonBindings ''
+          mkdir -p $python/lib
+          mv $lib/lib/python* $python/lib/
+          ln -sf $lib/lib/libz3${stdenv.hostPlatform.extensions.sharedLibrary} $python/${python.sitePackages}/z3/lib/libz3${stdenv.hostPlatform.extensions.sharedLibrary}
+        ''
+        + lib.optionalString javaBindings ''
+          mkdir -p $java/share/java
+          mv com.microsoft.z3.jar $java/share/java
+          moveToOutput "lib/libz3java.${stdenv.hostPlatform.extensions.sharedLibrary}" "$java"
+        '';
 
-    outputs = [ "out" "lib" "dev" "python" ]
-      ++ lib.optional javaBindings "java"
-      ++ lib.optional ocamlBindings "ocaml";
+      outputs =
+        [
+          "out"
+          "lib"
+          "dev"
+          "python"
+        ]
+        ++ lib.optional javaBindings "java"
+        ++ lib.optional ocamlBindings "ocaml";
 
-    meta = with lib; {
-      description = "High-performance theorem prover and SMT solver";
-      mainProgram = "z3";
-      homepage = "https://github.com/Z3Prover/z3";
-      changelog = "https://github.com/Z3Prover/z3/releases/tag/z3-${version}";
-      license = licenses.mit;
-      platforms = platforms.unix;
-      maintainers = with maintainers; [ thoughtpolice ttuegel numinit ];
+      meta = with lib; {
+        description = "High-performance theorem prover and SMT solver";
+        mainProgram = "z3";
+        homepage = "https://github.com/Z3Prover/z3";
+        changelog = "https://github.com/Z3Prover/z3/releases/tag/z3-${version}";
+        license = licenses.mit;
+        platforms = platforms.unix;
+        maintainers = with maintainers; [
+          thoughtpolice
+          ttuegel
+          numinit
+        ];
+      };
     };
-  };
 in
 {
   z3_4_13 = common {
