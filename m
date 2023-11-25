From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] llvmPackages_6.lldb: mark as broken on Darwin
Date: Sat, 25 Nov 2023 11:10:42 +0000
Message-ID: <269846.patch.4bec4c18bc85@nixpkgs.nixlore.dev>
In-Reply-To: <269846@nixpkgs.nixlore.dev>
References: <269846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269846/commits/4bec4c18bc85f47a58dad8790b3d4945eb7f0c25
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/241919281/nixlog/2/tail

It is missing a DebugSymbols framework and I am no Darwin maintainer alas.
---
 pkgs/development/compilers/llvm/6/lldb/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/6/lldb/default.nix b/pkgs/development/compilers/llvm/6/lldb/default.nix
index e64584edf29d..468a82e3c06d 100644
--- a/pkgs/development/compilers/llvm/6/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/6/lldb/default.nix
@@ -83,6 +83,7 @@ stdenv.mkDerivation rec {
       disassembler.
     '';
     # never built on aarch64-darwin since first introduction in nixpkgs
-    broken = stdenv.isDarwin && stdenv.isAarch64;
+    # stopped building on x86_64-darwin at some point because of the missing DebugSymbols framework.
+    broken = (llvm_meta.broken or false) || stdenv.isDarwin;
   };
 }
