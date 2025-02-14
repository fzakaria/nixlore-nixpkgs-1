From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages.libc: rename shim .so to .tpl
Date: Fri, 14 Feb 2025 09:25:40 +0000
Message-ID: <381992.patch.8c76cbea6a53@nixpkgs.nixlore.dev>
In-Reply-To: <381992@nixpkgs.nixlore.dev>
References: <381992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381992/commits/8c76cbea6a534bae8a5c9ebfa830c714ef319725
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it not get deleted with cleanSource.
---
 pkgs/development/compilers/llvm/common/libc/default.nix   | 2 +-
 pkgs/development/compilers/llvm/common/libc/libc-shim.so  | 1 -
 pkgs/development/compilers/llvm/common/libc/libc-shim.tpl | 1 +
 3 files changed, 2 insertions(+), 2 deletions(-)
 delete mode 100644 pkgs/development/compilers/llvm/common/libc/libc-shim.so
 create mode 100644 pkgs/development/compilers/llvm/common/libc/libc-shim.tpl

diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
index f57239b7a978..2ba098da2814 100644
--- a/pkgs/development/compilers/llvm/common/libc/default.nix
+++ b/pkgs/development/compilers/llvm/common/libc/default.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postInstall = lib.optionalString (!isFullBuild) ''
-    substituteAll ${./libc-shim.so} $out/lib/libc.so
+    substituteAll ${./libc-shim.tpl} $out/lib/libc.so
   '';
 
   libc = if (!isFullBuild) then stdenv.cc.libc else null;
diff --git a/pkgs/development/compilers/llvm/common/libc/libc-shim.so b/pkgs/development/compilers/llvm/common/libc/libc-shim.so
deleted file mode 100644
index f3beea87680d..000000000000
--- a/pkgs/development/compilers/llvm/common/libc/libc-shim.so
+++ /dev/null
@@ -1 +0,0 @@
-GROUP (@libc@ @out@/lib/libllvmlibc.a)
diff --git a/pkgs/development/compilers/llvm/common/libc/libc-shim.tpl b/pkgs/development/compilers/llvm/common/libc/libc-shim.tpl
new file mode 100644
index 000000000000..f3beea87680d
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/libc/libc-shim.tpl
@@ -0,0 +1 @@
+GROUP (@libc@ @out@/lib/libllvmlibc.a)
