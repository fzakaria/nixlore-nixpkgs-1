From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.libunwind: fix Windows paths
Date: Thu, 19 Jun 2025 04:43:50 +0000
Message-ID: <418054.patch.002535ae57e5@nixpkgs.nixlore.dev>
In-Reply-To: <418054@nixpkgs.nixlore.dev>
References: <418054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418054/commits/002535ae57e5353825acc83bfd472a1c1a7282d6
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Symlink the shared libraries for Windows properly to unstick the
cross-building of the packages
---
 .../development/compilers/llvm/common/libunwind/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index 25520428bacb..bbc61888c82f 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -107,9 +107,13 @@ stdenv.mkDerivation (
       + lib.optionalString (enableShared && stdenv.hostPlatform.isWindows) ''
         ln -s $out/lib/libunwind.dll.a $out/lib/libunwind_shared.dll.a
       ''
-      + lib.optionalString (doFakeLibgcc) ''
+      + lib.optionalString (doFakeLibgcc && !stdenv.hostPlatform.isWindows) ''
         ln -s $out/lib/libunwind.so $out/lib/libgcc_s.so
         ln -s $out/lib/libunwind.so $out/lib/libgcc_s.so.1
+      ''
+      + lib.optionalString (doFakeLibgcc && stdenv.hostPlatform.isWindows) ''
+        ln -s $out/bin/libunwind.dll $out/bin/libgcc_s.so
+        ln -s $out/bin/libunwind.dll $out/bin/libgcc_s.so.1
       '';
 
     meta = llvm_meta // {
