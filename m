From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] osl: fix build on darwin
Date: Mon, 27 Nov 2023 00:03:45 +0000
Message-ID: <270302.patch.3fae5832add6@nixpkgs.nixlore.dev>
In-Reply-To: <270302@nixpkgs.nixlore.dev>
References: <270302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270302/commits/3fae5832add68c4b37f5eaaa0a8189a855fe24e6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 12b56aea48c519b4147a991ad4fedbf263d5a6b8)
---
 pkgs/top-level/all-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0cee0aeb055a..a9a00d77dc74 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11765,7 +11765,10 @@ with pkgs;
   osl = libsForQt5.callPackage ../development/compilers/osl {
     boost = boost179;
     libclang = llvmPackages_15.libclang;
-    clang = clang_15;
+    clang =
+      if stdenv.cc.libcxx != null
+      then (overrideLibcxx llvmPackages_15.stdenv).cc
+      else clang_15;
     llvm = llvm_15;
   };
 
