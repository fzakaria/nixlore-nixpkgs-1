From: "Nano Twerpus" <nanotwerp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git.compiler-rt: add stripLen with depth of 1 for the codesign-disabling patch
Date: Thu, 25 Jul 2024 04:08:01 +0000
Message-ID: <329810.patch.90656a7f5739@nixpkgs.nixlore.dev>
In-Reply-To: <329810@nixpkgs.nixlore.dev>
References: <329810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329810/commits/90656a7f57392f4ed8bcdeee0015705048c5a7ea
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows `llvmPackages_git.compiler-rt` to go past the patching stage and successfully compile.
---
 pkgs/development/compilers/llvm/common/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index a7de2bb2041c..bff800364364 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -592,12 +592,11 @@ let
           ./compiler-rt/armv6-scudo-no-yield.patch
           ./compiler-rt/armv6-scudo-libatomic.patch
         ]
-        ++ lib.optional (lib.versionAtLeast metadata.release_version "19") (
-          fetchpatch {
-            url = "https://github.com/llvm/llvm-project/pull/99837/commits/14ae0a660a38e1feb151928a14f35ff0f4487351.patch";
-            hash = "sha256-1CkA+RzI+645uG/QXsmOMKrLAjhVpfLUjNtgZ0QTv1E=";
-          }
-        );
+        ++ lib.optional (lib.versionAtLeast metadata.release_version "19") (fetchpatch {
+          url = "https://github.com/llvm/llvm-project/pull/99837/commits/14ae0a660a38e1feb151928a14f35ff0f4487351.patch";
+          hash = "sha256-AjGSE+l7pLc7dXmTINalhptKMZjz0VJTX7wdSstHxs8=";
+          stripLen = 1;
+        });
     in
     {
       compiler-rt-libc = callPackage ./compiler-rt {
