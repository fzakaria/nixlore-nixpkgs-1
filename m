From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] arpack-mpi: workaround `ld: file not found: @rpath/libquadmath.0.dylib`
Date: Mon, 06 Jan 2025 12:32:44 +0000
Message-ID: <371421.patch.e20d57385a76@nixpkgs.nixlore.dev>
In-Reply-To: <371421@nixpkgs.nixlore.dev>
References: <371421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371421/commits/e20d57385a767a1fc05504456c74dd43bfbb6180
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

work around for `ld: file not found: @rpath/libquadmath.0.dylib` which
occurs due to an mpi test linking with `-flat_namespace` can remove once
`-flat_namespace` is removed or
`https://github.com/NixOS/nixpkgs/pull/370526` is merged
---
 pkgs/by-name/ar/arpack/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arpack/package.nix b/pkgs/by-name/ar/arpack/package.nix
index 492d5fea1b21..53d4353f1b8e 100644
--- a/pkgs/by-name/ar/arpack/package.nix
+++ b/pkgs/by-name/ar/arpack/package.nix
@@ -31,10 +31,17 @@ stdenv.mkDerivation rec {
   ]) ++ lib.optional useMpi mpi;
 
   nativeCheckInputs = lib.optional useMpi openssh;
+  checkInputs =
+    # work around for `ld: file not found: @rpath/libquadmath.0.dylib`
+    # which occurs due to an mpi test linking with `-flat_namespace`
+    # can remove once `-flat_namespace` is removed or
+    # https://github.com/NixOS/nixpkgs/pull/370526 is merged
+    lib.optional (useMpi && stdenv.hostPlatform.isDarwin) gfortran.cc;
 
   # a couple tests fail when run in parallel
   doCheck = true;
   enableParallelChecking = false;
+  __darwinAllowLocalNetworking = true;
 
   env = lib.optionalAttrs useAccel {
     # Without these flags some tests will fail / segfault when using Accelerate
@@ -46,10 +53,11 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" stdenv.hostPlatform.hasSharedLibraries)
     (lib.cmakeBool "EIGEN" true)
-    (lib.cmakeBool "EXAMPLES" true)
+    (lib.cmakeBool "EXAMPLES" doCheck)
     (lib.cmakeBool "ICB" true)
     (lib.cmakeBool "INTERFACE64" (!useAccel && blas.isILP64))
     (lib.cmakeBool "MPI" useMpi)
+    (lib.cmakeBool "TESTS" doCheck)
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "-DBLA_VENDOR=${if useAccel then "Apple" else "Generic"}"
   ];
