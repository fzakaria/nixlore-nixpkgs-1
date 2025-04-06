From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x265: fix build for armv7l & add neon support
Date: Sun, 06 Apr 2025 04:01:38 +0000
Message-ID: <396472.patch.5d3dc6dbf015@nixpkgs.nixlore.dev>
In-Reply-To: <396472@nixpkgs.nixlore.dev>
References: <396472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396472/commits/5d3dc6dbf01553c25c51f3227e37b28f4496cd1c
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x265/package.nix | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
index eec407eeaf1b..1f7f8cdff97c 100644
--- a/pkgs/by-name/x2/x265/package.nix
+++ b/pkgs/by-name/x2/x265/package.nix
@@ -5,6 +5,7 @@
   fetchurl,
   cmake,
   nasm,
+  fetchpatch2,
 
   # NUMA support enabled by default on NUMA platforms:
   numaSupport ? (
@@ -25,6 +26,9 @@
   unittestsSupport ? stdenv.hostPlatform.isx86_64, # Unit tests - only testing x64 assembly
   vtuneSupport ? false, # Vtune profiling instrumentation
   werrorSupport ? false, # Warnings as errors
+  # NEON support is always enabled for aarch64
+  # this flag is only needed for armv7.
+  neonSupport ? false, # force enable the NEON fpu support for arm v7 CPUs
 }:
 
 let
@@ -49,9 +53,18 @@ stdenv.mkDerivation rec {
     hash = "sha256-oxaZxqiYBrdLAVHl5qffZd5LSQUEgv5ev4pDedevjyk=";
   };
 
-  patches = [
-    ./darwin-__rdtsc.patch
-  ];
+  patches =
+    [
+      ./darwin-__rdtsc.patch
+    ]
+    # TODO: remove after update to version 4.2
+    ++ lib.optionals (stdenv.hostPlatform.isAarch32 && stdenv.hostPlatform.isLinux) [
+      (fetchpatch2 {
+        url = "https://bitbucket.org/multicoreware/x265_git/commits/ddb1933598736394b646cb0f78da4a4201ffc656/raw";
+        hash = "sha256-ZH+jbVtfNJ+CwRUEgsnzyPVzajR/+4nDnUDz5RONO6c=";
+        stripLen = 1;
+      })
+    ];
 
   sourceRoot = "x265_${version}/source";
 
@@ -88,7 +101,13 @@ stdenv.mkDerivation rec {
     # Clang does not support the endfunc directive so use GCC.
     ++ lib.optional (
       stdenv.cc.isClang && !stdenv.targetPlatform.isDarwin && !stdenv.targetPlatform.isFreeBSD
-    ) "-DCMAKE_ASM_COMPILER=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}gcc";
+    ) "-DCMAKE_ASM_COMPILER=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}gcc"
+    # Neon support
+    ++ lib.optionals (neonSupport && stdenv.hostPlatform.isAarch32) [
+      "-DENABLE_NEON=ON"
+      "-DCPU_HAS_NEON=ON"
+      "-DENABLE_ASSEMBLY=ON"
+    ];
 
   cmakeStaticLibFlags =
     [
