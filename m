From: "Theo Paris" <theo@tinted.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.bintools.bintools: add llvm-lipo symlink
Date: Fri, 21 Feb 2025 19:38:58 +0000
Message-ID: <384022.patch.f1835889ae3a@nixpkgs.nixlore.dev>
In-Reply-To: <384022@nixpkgs.nixlore.dev>
References: <384022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384022/commits/f1835889ae3a909e75019e9ae16a94b7362058e0
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/bintools.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/llvm/common/bintools.nix b/pkgs/development/compilers/llvm/common/bintools.nix
index 5cd8ecc251d9..ee3918d74dc7 100644
--- a/pkgs/development/compilers/llvm/common/bintools.nix
+++ b/pkgs/development/compilers/llvm/common/bintools.nix
@@ -36,6 +36,7 @@ runCommand "llvm-binutils-${version}"
     ln -s $llvmBin/llvm-size $out/bin/${targetPrefix}size
     ln -s $llvmBin/llvm-strings $out/bin/${targetPrefix}strings
     ln -s $llvmBin/llvm-symbolizer $out/bin/${targetPrefix}addr2line
+    ln -s $llvmBin/llvm-lipo $out/bin/${targetPrefix}lipo
 
     if [ -e "$llvmBin/llvm-debuginfod" ]; then
       ln -s $llvmBin/llvm-debuginfod $out/bin/${targetPrefix}debuginfod
