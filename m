From: "Sameer Rahmani" <lxsameer@gnu.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm: Stop using the native llvm-tblgen when buildPlatform can execute hostPlatform
Date: Tue, 28 Nov 2023 13:39:17 +0000
Message-ID: <270638.patch.3e98eb5e2aaf@nixpkgs.nixlore.dev>
In-Reply-To: <270638@nixpkgs.nixlore.dev>
References: <270638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270638/commits/3e98eb5e2aaf33a3d8a4d506ed299f3d8474397d
X-GitHub-Login: lxsameer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, we change the llvm-tblgen to the native llvm-tblgen and mark
the build as cross compilation if the host and build platform weren't the same.
But some cases that the build platform can execute the host platform binaries,
it will cause a relink of binaries that can lead to a failure. For example
when we're targeting Musl from a glibc build platform.
---
 pkgs/development/compilers/llvm/16/llvm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/16/llvm/default.nix b/pkgs/development/compilers/llvm/16/llvm/default.nix
index 9994076bbdab..0908fc16c2c0 100644
--- a/pkgs/development/compilers/llvm/16/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/16/llvm/default.nix
@@ -330,7 +330,7 @@ in
   ] ++ optionals isDarwin [
     "-DLLVM_ENABLE_LIBCXX=ON"
     "-DCAN_TARGET_i386=false"
-  ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+  ] ++ optionals ((stdenv.hostPlatform != stdenv.buildPlatform) && !(stdenv.buildPlatform.canExecute stdenv.hostPlatform)) [
     "-DCMAKE_CROSSCOMPILING=True"
     "-DLLVM_TABLEGEN=${buildLlvmTools.llvm}/bin/llvm-tblgen"
     (
