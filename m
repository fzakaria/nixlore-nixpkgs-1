From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.libunwind: add fake libgcc
Date: Fri, 26 Jul 2024 00:15:32 +0000
Message-ID: <330037.patch.4f8431266ce9@nixpkgs.nixlore.dev>
In-Reply-To: <330037@nixpkgs.nixlore.dev>
References: <330037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330037/commits/4f8431266ce9a84b5c524a310e931681b2d7db5a
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/libunwind/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index 0695d8f2be5b..25520428bacb 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -12,6 +12,7 @@
   python3,
   libcxx,
   enableShared ? !stdenv.hostPlatform.isStatic,
+  doFakeLibgcc ? stdenv.hostPlatform.useLLVM,
   devExtraCmakeFlags ? [ ],
   getVersionFile,
 }:
@@ -105,6 +106,10 @@ stdenv.mkDerivation (
         ''
       + lib.optionalString (enableShared && stdenv.hostPlatform.isWindows) ''
         ln -s $out/lib/libunwind.dll.a $out/lib/libunwind_shared.dll.a
+      ''
+      + lib.optionalString (doFakeLibgcc) ''
+        ln -s $out/lib/libunwind.so $out/lib/libgcc_s.so
+        ln -s $out/lib/libunwind.so $out/lib/libgcc_s.so.1
       '';
 
     meta = llvm_meta // {
