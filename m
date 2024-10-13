From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hdf4: fix cross
Date: Sun, 13 Oct 2024 19:16:57 +0000
Message-ID: <348334.patch.c446f2bc4d6f@nixpkgs.nixlore.dev>
In-Reply-To: <348334@nixpkgs.nixlore.dev>
References: <348334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348334/commits/c446f2bc4d6f39f44a5a248e1cac3e6506fd241b
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hdf4/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/hdf4/default.nix b/pkgs/tools/misc/hdf4/default.nix
index 857ca2ea836d..c57b6f19b71f 100644
--- a/pkgs/tools/misc/hdf4/default.nix
+++ b/pkgs/tools/misc/hdf4/default.nix
@@ -94,12 +94,20 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "HDF4_ENABLE_SZIP_SUPPORT" szipSupport)
       (lib.cmakeBool "HDF4_ENABLE_SZIP_ENCODING" szipSupport)
       (lib.cmakeBool "HDF4_BUILD_JAVA" javaSupport)
+      (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
     ]
     ++ lib.optionals javaSupport [
       (lib.cmakeFeature "JAVA_HOME" "${jdk}")
     ]
     ++ lib.optionals fortranSupport [
       (lib.cmakeFeature "CMAKE_Fortran_FLAGS" "-fallow-argument-mismatch")
+    ]
+    # using try_run would set these, but that requires a cross-compiling emulator to be available
+    # instead, we mark them as if the try_run calls returned a non-zero exit code
+    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+      (lib.cmakeFeature "TEST_LFS_WORKS_RUN" "1")
+      (lib.cmakeFeature "H4_PRINTF_LL_TEST_RUN" "1")
+      (lib.cmakeFeature "H4_PRINTF_LL_TEST_RUN__TRYRUN_OUTPUT" "")
     ];
 
   env = lib.optionalAttrs stdenv.cc.isClang {
@@ -109,7 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   };
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   excludedTests = lib.optionals stdenv.hostPlatform.isDarwin [
     "MFHDF_TEST-hdftest"
