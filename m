From: "Peter Waller" <p@pwaller.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.libunwind: condition doFakeLibgcc on !stdenv.hostPlatform.isStatic
Date: Mon, 16 Jun 2025 20:52:08 +0000
Message-ID: <417354.patch.8f10f4f46933@nixpkgs.nixlore.dev>
In-Reply-To: <417354@nixpkgs.nixlore.dev>
References: <417354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417354/commits/8f10f4f46933b60711e16ef2fd9bf7e33f69dae7
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #380683, broken symlinks prevent the package from building on
pkgsStatic.pkgsLLVM.

So far as I know, isStatic builds don't have shared objects, so don't
emit these broken symlinks for them.

Signed-off-by: Peter Waller <p@pwaller.net>
---
 pkgs/development/compilers/llvm/common/libunwind/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index 25520428bacb..b30b7947c502 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -12,7 +12,7 @@
   python3,
   libcxx,
   enableShared ? !stdenv.hostPlatform.isStatic,
-  doFakeLibgcc ? stdenv.hostPlatform.useLLVM,
+  doFakeLibgcc ? stdenv.hostPlatform.useLLVM && !stdenv.hostPlatform.isStatic,
   devExtraCmakeFlags ? [ ],
   getVersionFile,
 }:
