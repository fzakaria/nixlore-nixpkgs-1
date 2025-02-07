From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.libunwind: fix mingw build problem
Date: Fri, 07 Feb 2025 05:35:24 +0000
Message-ID: <379996.patch.7118a85d9348@nixpkgs.nixlore.dev>
In-Reply-To: <379996@nixpkgs.nixlore.dev>
References: <379996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379996/commits/7118a85d9348fd81058929a94e8ce9eaad8900cb
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a broken symlink in the MinGW targets for the shared library

Fixes #379993
---
 pkgs/development/compilers/llvm/common/libunwind/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index 4891878c6a99..c88a87af6e28 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -44,9 +44,11 @@ let
     cd ../runtimes
   '';
 
-  postInstall = lib.optionalString (enableShared && !stdenv.hostPlatform.isDarwin) ''
+  postInstall = lib.optionalString (enableShared && !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isWindows) ''
     # libcxxabi wants to link to libunwind_shared.so (?).
     ln -s $out/lib/libunwind.so $out/lib/libunwind_shared.so
+  '' + lib.optionalString (enableShared && stdenv.hostPlatform.isWindows) ''
+    ln -s $out/lib/libunwind.dll.a $out/lib/libunwind_shared.dll.a
   '';
 in
 stdenv.mkDerivation (rec {
