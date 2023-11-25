From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] llvmPackages_{7,8,9}.{llvm-polly,libllvm-polly}: mark as broken on Darwin
Date: Sat, 25 Nov 2023 11:10:41 +0000
Message-ID: <269846.patch.d1dd52ba9d4c@nixpkgs.nixlore.dev>
In-Reply-To: <269846@nixpkgs.nixlore.dev>
References: <269846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269846/commits/d1dd52ba9d4c1e16997a8b9cdac9e23c9e3c05c9
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM 7: https://hydra.nixos.org/build/241887929/nixlog/2/tail
LLVM 8: https://hydra.nixos.org/build/241896618/nixlog/2/tail
LLVM 9: https://hydra.nixos.org/build/241909092/nixlog/2/tail

If you care about them, please send a PR.
---
 pkgs/development/compilers/llvm/7/llvm/default.nix | 3 +++
 pkgs/development/compilers/llvm/8/llvm/default.nix | 3 +++
 pkgs/development/compilers/llvm/9/llvm/default.nix | 3 +++
 3 files changed, 9 insertions(+)

diff --git a/pkgs/development/compilers/llvm/7/llvm/default.nix b/pkgs/development/compilers/llvm/7/llvm/default.nix
index 97ac428a7f55..bab7abae2af6 100644
--- a/pkgs/development/compilers/llvm/7/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/7/llvm/default.nix
@@ -295,6 +295,9 @@ in stdenv.mkDerivation (rec {
       widely used in academic research. Code in the LLVM project is licensed
       under the "Apache 2.0 License with LLVM exceptions".
     '';
+
+    # polly is broken on Darwin.
+    broken = (llvm_meta.broken or false) || (enablePolly && stdenv.isDarwin);
   };
 } // lib.optionalAttrs enableManpages {
   pname = "llvm-manpages";
diff --git a/pkgs/development/compilers/llvm/8/llvm/default.nix b/pkgs/development/compilers/llvm/8/llvm/default.nix
index 8a0fea85e260..a5b728e907bd 100644
--- a/pkgs/development/compilers/llvm/8/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/8/llvm/default.nix
@@ -292,6 +292,9 @@ in stdenv.mkDerivation (rec {
       widely used in academic research. Code in the LLVM project is licensed
       under the "Apache 2.0 License with LLVM exceptions".
     '';
+
+    # polly is broken on Darwin.
+    broken = (llvm_meta.broken or false) || (enablePolly && stdenv.isDarwin);
   };
 } // lib.optionalAttrs enableManpages {
   pname = "llvm-manpages";
diff --git a/pkgs/development/compilers/llvm/9/llvm/default.nix b/pkgs/development/compilers/llvm/9/llvm/default.nix
index 526030d6b34d..22da7110e949 100644
--- a/pkgs/development/compilers/llvm/9/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/9/llvm/default.nix
@@ -307,6 +307,9 @@ in stdenv.mkDerivation (rec {
       widely used in academic research. Code in the LLVM project is licensed
       under the "Apache 2.0 License with LLVM exceptions".
     '';
+
+    # polly is broken on Darwin.
+    broken = (llvm_meta.broken or false) || (enablePolly && stdenv.isDarwin);
   };
 } // lib.optionalAttrs enableManpages {
   pname = "llvm-manpages";
