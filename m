From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "libiconv: use libiconvReal on Darwin with compat ABI"
Date: Sun, 31 Mar 2024 14:02:57 +0000
Message-ID: <300484.patch.b5ba0bd88274@nixpkgs.nixlore.dev>
In-Reply-To: <300484@nixpkgs.nixlore.dev>
References: <300484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300484/commits/b5ba0bd88274b98d9c525a1f4fc8bcef20812933
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 33dc78e7e0138114177f637727e19a89b9e916e6.
---
 pkgs/top-level/all-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2706e97b3bc5..bbdefce52f4e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22737,7 +22737,7 @@ with pkgs;
 
   # GNU libc provides libiconv so systems with glibc don't need to
   # build libiconv separately. Additionally, Apple forked/repackaged
-  # libiconv, so build and use the upstream one with a compatible ABI,
+  # libiconv so we use that instead of the vanilla version on that OS,
   # and BSDs include libiconv in libc.
   #
   # We also provide `libiconvReal`, which will always be a standalone libiconv,
@@ -22748,7 +22748,7 @@ with pkgs;
         then libcCross
         else stdenv.cc.libc)
     else if stdenv.hostPlatform.isDarwin
-      then libiconvReal.override { enableDarwinABICompat = true; }
+      then darwin.libiconv
     else libiconvReal;
 
   libcIconv = libc: let
@@ -22765,7 +22765,7 @@ with pkgs;
     if lib.elem stdenv.hostPlatform.libc [ "glibc" "musl" ] then
       lib.getBin stdenv.cc.libc
     else if stdenv.hostPlatform.isDarwin then
-      lib.getBin libiconv
+      lib.getBin darwin.libiconv
     else
       lib.getBin libiconvReal;
 
