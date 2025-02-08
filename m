From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Revert "libgccjit, gccgo*: remove a reflexive symlink"
Date: Sat, 08 Feb 2025 11:45:30 +0000
Message-ID: <380325.patch.50319982e02a@nixpkgs.nixlore.dev>
In-Reply-To: <380325@nixpkgs.nixlore.dev>
References: <380325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380325/commits/50319982e02a215128107b5b30ad310fd4dc5ee3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c3c1643d8af3092f2defffa138dc907ddfcff803.

Fixed properly now.
---
 pkgs/development/compilers/gcc/default.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 66affd84a593..91d27aba7e2b 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -391,13 +391,5 @@ pipe ((callFile ./common/builder.nix {}) ({
   (callPackage ./common/libgcc.nix   { inherit version langC langCC langJit targetPlatform hostPlatform withoutTargetLibc enableShared libcCross; })
 ] ++ optionals atLeast11 [
   (callPackage ./common/checksum.nix { inherit langC langCC; })
-]
-  # This symlink points to itself, and we disallow that now by noBrokenSymlinks (#370750)
-  # TODO: find how exactly this happens and solve it in a better way.
-  ++ optional langJit (pkg: pkg.overrideAttrs (attrs: {
-    postInstall = attrs.postInstall or "" + ''
-      rm "$out/lib/lib"
-    '';
-  }))
-)
+])
 
