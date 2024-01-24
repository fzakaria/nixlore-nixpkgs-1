From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.cc-wrapper: fix error
Date: Wed, 24 Jan 2024 20:50:47 +0000
Message-ID: <283598.patch.1d1d938bf03b@nixpkgs.nixlore.dev>
In-Reply-To: <283598@nixpkgs.nixlore.dev>
References: <283598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283598/commits/1d1d938bf03b89a9fc8c1d905d64bdd915213391
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`error: llvmPackages_{6,7} has been removed from nixpkgs`
---
 pkgs/test/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 363b0a2e1519..8526b26ab15c 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -9,10 +9,12 @@ with pkgs;
       pkgSets = lib.pipe pkgNames [
         (filter (lib.hasPrefix "llvmPackages"))
         (filter (n: n != "rocmPackages.llvm"))
-        # Is a throw alias.
+        # Are throw aliases.
         (filter (n: n != "llvmPackages_rocm"))
         (filter (n: n != "llvmPackages_latest"))
         (filter (n: n != "llvmPackages_git"))
+        (filter (n: n != "llvmPackages_6"))
+        (filter (n: n != "llvmPackages_7"))
       ];
       tests = lib.genAttrs pkgSets (name: recurseIntoAttrs {
         clang = callPackage ./cc-wrapper { stdenv = pkgs.${name}.stdenv; };
