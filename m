From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages_{18,git}.clang: enable modules
Date: Sun, 14 Apr 2024 02:47:03 +0000
Message-ID: <303956.patch.566a9def801d@nixpkgs.nixlore.dev>
In-Reply-To: <303956@nixpkgs.nixlore.dev>
References: <303956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303956/commits/566a9def801d10d45c08f71caa037ee5c0546d6f
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/clang/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 58af0340a139..474283331709 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -30,6 +30,9 @@ let
       cp -r ${monorepoSrc}/clang-tools-extra "$out"
     '' else src;
 
+  # Note: useLLVM is likely false for Darwin but true under pkgsLLVM
+  useLLVM = stdenv.hostPlatform.useLLVM or false;
+
   self = stdenv.mkDerivation (finalAttrs: rec {
     inherit pname version patches;
 
@@ -69,7 +72,9 @@ let
       # `clang-pseudo-gen`: https://github.com/llvm/llvm-project/commit/cd2292ef824591cc34cc299910a3098545c840c7
       "-DCLANG_TIDY_CONFUSABLE_CHARS_GEN=${buildLlvmTools.libclang.dev}/bin/clang-tidy-confusable-chars-gen"
       "-DCLANG_PSEUDO_GEN=${buildLlvmTools.libclang.dev}/bin/clang-pseudo-gen"
-    ]);
+    ]) ++ lib.optionals (useLLVM && lib.versionAtLeast release_version "18") [
+      "-DLLVM_ENABLE_MODULES=ON"
+    ];
 
     postPatch = ''
       # Make sure clang passes the correct location of libLTO to ld64
