From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] osl: fix build on darwin
Date: Sat, 02 Dec 2023 10:26:10 +0000
Message-ID: <271624.patch.3fae5832add6@nixpkgs.nixlore.dev>
In-Reply-To: <271624@nixpkgs.nixlore.dev>
References: <271624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271624/commits/3fae5832add68c4b37f5eaaa0a8189a855fe24e6
X-GitHub-Login: r3dl3g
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
 
