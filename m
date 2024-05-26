From: "Boran Car" <boran.car@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Pass stdenv from gcc to libgcc
Date: Sun, 26 May 2024 20:37:02 +0000
Message-ID: <314942.patch.4fcf4f39516d@nixpkgs.nixlore.dev>
In-Reply-To: <314942@nixpkgs.nixlore.dev>
References: <314942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314942/commits/4fcf4f39516d47347f3ce30656c5bbaf96189b94
X-GitHub-Login: borancar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass stdenv vs relying on one supplied by callPackage. This makes the
gcc recipe more composable (e.g. using the recipe from 23.11 on a 22.11
stdenv).
---
 pkgs/development/compilers/gcc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 341ba6ed71de..b7af57fb606f 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -440,7 +440,7 @@ lib.pipe ((callFile ./common/builder.nix {}) ({
 }
 ))
 ([
-  (callPackage ./common/libgcc.nix   { inherit version langC langCC langJit targetPlatform hostPlatform withoutTargetLibc enableShared libcCross; })
+  (callPackage ./common/libgcc.nix   { inherit stdenv version langC langCC langJit targetPlatform hostPlatform withoutTargetLibc enableShared libcCross; })
 ] ++ optionals atLeast11 [
   (callPackage ./common/checksum.nix { inherit langC langCC; })
 ])
