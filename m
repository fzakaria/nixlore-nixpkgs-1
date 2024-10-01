From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.bintools: fix copy'n'paste mistake for strip
Date: Tue, 01 Oct 2024 11:53:19 +0000
Message-ID: <345691.patch.4dd756ee9588@nixpkgs.nixlore.dev>
In-Reply-To: <345691@nixpkgs.nixlore.dev>
References: <345691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345691/commits/4dd756ee958825a833b58a7c3193ffe5c87cb27d
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strip has been linked to llvm-objcopy instead of llvm-strip. This
looks like a copy'n'paste error that worked by accident, because the
underlying binary is a multi-call binary and does the right thing.
Let's not rely on this and fix the link instead.
---
 pkgs/development/compilers/llvm/common/bintools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/bintools.nix b/pkgs/development/compilers/llvm/common/bintools.nix
index 85b570d976ae..15c4a1244bed 100644
--- a/pkgs/development/compilers/llvm/common/bintools.nix
+++ b/pkgs/development/compilers/llvm/common/bintools.nix
@@ -29,7 +29,7 @@ runCommand "llvm-binutils-${version}"
     ln -s $llvmBin/llvm-dwp $out/bin/${targetPrefix}dwp
     ln -s $llvmBin/llvm-nm $out/bin/${targetPrefix}nm
     ln -s $llvmBin/llvm-objcopy $out/bin/${targetPrefix}objcopy
-    ln -s $llvmBin/llvm-objcopy $out/bin/${targetPrefix}strip
+    ln -s $llvmBin/llvm-strip $out/bin/${targetPrefix}strip
     ln -s $llvmBin/llvm-objdump $out/bin/${targetPrefix}objdump
     ln -s $llvmBin/llvm-readobj $out/bin/${targetPrefix}readelf
     ln -s $llvmBin/llvm-size $out/bin/${targetPrefix}size
