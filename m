From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.compiler-rt: condense cmake flags
Date: Sun, 30 Mar 2025 06:27:35 +0000
Message-ID: <394539.patch.5b6344965d04@nixpkgs.nixlore.dev>
In-Reply-To: <394539@nixpkgs.nixlore.dev>
References: <394539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394539/commits/5b6344965d04a40e61042a6625c591636838a1fb
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/compiler-rt/default.nix    | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 60f050bb2530..3569d15c41d3 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -188,6 +188,7 @@ stdenv.mkDerivation (finalAttrs: {
         ]
     ++ lib.optionals (useLLVM && haveLibc) [
       (lib.cmakeBool "COMPILER_RT_BUILD_SANITIZERS" true)
+      (lib.cmakeBool "COMPILER_RT_BUILD_PROFILE" true)
     ]
     ++ lib.optionals (noSanitizers) [
       (lib.cmakeBool "COMPILER_RT_BUILD_SANITIZERS" false)
@@ -198,20 +199,15 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "COMPILER_RT_BUILD_MEMPROF" false)
       (lib.cmakeBool "COMPILER_RT_BUILD_ORC" false) # may be possible to build with musl if necessary
     ]
-    ++ lib.optionals (useLLVM && haveLibc) [
-      (lib.cmakeBool "COMPILER_RT_BUILD_PROFILE" true)
-    ]
     ++ lib.optionals (!haveLibc || bareMetal) [
       (lib.cmakeBool "COMPILER_RT_BUILD_PROFILE" false)
-    ]
-    ++ lib.optionals (!haveLibc || bareMetal || isDarwinStatic) [
-      (lib.cmakeBool "CMAKE_CXX_COMPILER_WORKS" true)
-    ]
-    ++ lib.optionals (!haveLibc || bareMetal) [
       (lib.cmakeBool "CMAKE_C_COMPILER_WORKS" true)
       (lib.cmakeBool "COMPILER_RT_BAREMETAL_BUILD" true)
       (lib.cmakeFeature "CMAKE_SIZEOF_VOID_P" (toString (stdenv.hostPlatform.parsed.cpu.bits / 8)))
     ]
+    ++ lib.optionals (!haveLibc || bareMetal || isDarwinStatic) [
+      (lib.cmakeBool "CMAKE_CXX_COMPILER_WORKS" true)
+    ]
     ++ lib.optionals (!haveLibc) [
       (lib.cmakeFeature "CMAKE_C_FLAGS" "-nodefaultlibs")
     ]
