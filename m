From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.libunwind: use lib.cmake functions
Date: Mon, 31 Mar 2025 02:58:37 +0000
Message-ID: <394778.patch.60affcb3a73d@nixpkgs.nixlore.dev>
In-Reply-To: <394778@nixpkgs.nixlore.dev>
References: <394778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394778/commits/60affcb3a73dd749affe413515066098176d395a
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/libunwind/default.nix           | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index f8256b13776c..98ed73edac5b 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -95,10 +95,12 @@ stdenv.mkDerivation (
       ];
 
     cmakeFlags =
-      lib.optional (lib.versionAtLeast release_version "15") "-DLLVM_ENABLE_RUNTIMES=libunwind"
-      ++ lib.optional (!enableShared) "-DLIBUNWIND_ENABLE_SHARED=OFF"
+      [ (lib.cmakeBool "LIBUNWIND_ENABLE_SHARED" enableShared) ]
+      ++ lib.optional (lib.versionAtLeast release_version "15") (
+        lib.cmakeFeature "LLVM_ENABLE_RUNTIMES" "libunwind"
+      )
       ++ lib.optionals (lib.versions.major release_version == "12" && stdenv.hostPlatform.isDarwin) [
-        "-DCMAKE_CXX_COMPILER_WORKS=ON"
+        (lib.cmakeBool "CMAKE_CXX_COMPILER_WORKS" true)
       ]
       ++ devExtraCmakeFlags;
 
