From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpython: add support for experimental jit compilation
Date: Tue, 15 Oct 2024 12:49:15 +0000
Message-ID: <348786.patch.ca75b89e6dca@nixpkgs.nixlore.dev>
In-Reply-To: <348786@nixpkgs.nixlore.dev>
References: <348786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348786/commits/ca75b89e6dca9232f210c1d25c2aed6824af9e6f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/cpython/default.nix   | 63 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  3 +
 2 files changed, 43 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 58a2a5c4e2e6..38e9d8ca2f7b 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -87,6 +87,10 @@
     !withMinimalDeps
     && (stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.is64bit && stdenv.hostPlatform.isLinux)),
 
+  # enable experimental just-in-time compilation on 3.13 and newer,
+  enableJIT ? !withMinimalDeps,
+  llvmPackages_19,
+
   # enable asserts to ensure the build remains reproducible
   reproducibleBuild ? false,
 
@@ -149,6 +153,7 @@ let
   inherit (passthru) pythonOnBuildForHost;
 
   tzdataSupport = !withMinimalDeps && tzdata != null && passthru.pythonAtLeast "3.9";
+  jitSupport = enableJIT && passthru.pythonAtLeast "3.14";
 
   passthru =
     let
@@ -222,15 +227,19 @@ let
     pythonOnBuildForHost
   ]
   ++
-    optionals
-      (
-        stdenv.cc.isClang
-        && (!stdenv.hostPlatform.useAndroidPrebuilt or false)
-        && (enableLTO || enableOptimizations)
-      )
-      [
-        stdenv.cc.cc.libllvm.out
-      ];
+      optionals
+        (
+          stdenv.cc.isClang
+          && (!stdenv.hostPlatform.useAndroidPrebuilt or false)
+          && (enableLTO || enableOptimizations)
+        )
+        [
+          stdenv.cc.cc.libllvm.out
+        ]
+    ++ optionals jitSupport [
+      llvmPackages_19.clang
+      llvmPackages_19.llvm
+    ];
 
   buildInputs = lib.filter (p: p != null) (
     optionals (!withMinimalDeps) [
@@ -437,20 +446,25 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail "@mime-types@" "${mailcap}"
     '';
 
-  env = {
-    CPPFLAGS = concatStringsSep " " (map (p: "-I${getDev p}/include") buildInputs);
-    LDFLAGS = concatStringsSep " " (map (p: "-L${getLib p}/lib") buildInputs);
-    LIBS = "${optionalString (!stdenv.hostPlatform.isDarwin && withLibxcrypt) "-lcrypt"}";
-    NIX_LDFLAGS = lib.optionalString (stdenv.cc.isGNU && !stdenv.hostPlatform.isStatic) (
-      {
-        "glibc" = "-lgcc_s";
-        "musl" = "-lgcc_eh";
-      }
-      ."${stdenv.hostPlatform.libc}" or ""
-    );
-    # Determinism: We fix the hashes of str, bytes and datetime objects.
-    PYTHONHASHSEED = 0;
-  };
+  env =
+     {
+      CPPFLAGS = concatStringsSep " " (map (p: "-I${getDev p}/include") buildInputs);
+      LDFLAGS = concatStringsSep " " (map (p: "-L${getLib p}/lib") buildInputs);
+      LIBS = "${optionalString (!stdenv.hostPlatform.isDarwin && withLibxcrypt) "-lcrypt"}";
+      NIX_LDFLAGS = lib.optionalString (stdenv.cc.isGNU && !stdenv.hostPlatform.isStatic) (
+        {
+          "glibc" = "-lgcc_s";
+          "musl" = "-lgcc_eh";
+        }
+        ."${stdenv.hostPlatform.libc}" or ""
+      );
+      # Determinism: We fix the hashes of str, bytes and datetime objects.
+      PYTHONHASHSEED = 0;
+    }
+    // lib.optionalAttrs jitSupport {
+      PYTHON_FOR_REGEN = lib.getExe pkgsBuildBuild.python3Minimal;
+      LLVM_VERSION = lib.versions.major llvmPackages_19.llvm.version;
+    };
 
   # https://docs.python.org/3/using/configure.html
   configureFlags = [
@@ -483,6 +497,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optionals (pythonAtLeast "3.13") [
     (enableFeature enableGIL "gil")
   ]
+  ++ optionals jitSupport [
+    "--enable-experimental-jit=yes-off"
+  ]
   ++ optionals enableOptimizations [
     "--enable-optimizations"
   ]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e454968038f..fe756e92c3f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5883,16 +5883,19 @@ with pkgs;
     self = python313FreeThreading;
     pythonAttr = "python313FreeThreading";
     enableGIL = false;
+    enableJIT = false;
   };
   python314FreeThreading = python314.override {
     self = python314FreeThreading;
     pythonAttr = "python314FreeThreading";
     enableGIL = false;
+    enableJIT = false;
   };
   python315FreeThreading = python315.override {
     self = python315FreeThreading;
     pythonAttr = "python315FreeThreading";
     enableGIL = false;
+    enableJIT = false;
   };
 
   pythonInterpreters = callPackage ./../development/interpreters/python { };
