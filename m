From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btrfs-progs: drop upstreamed patch
Date: Tue, 11 Jun 2024 05:41:30 +0000
Message-ID: <318985.patch.2d6944161d9a@nixpkgs.nixlore.dev>
In-Reply-To: <318985@nixpkgs.nixlore.dev>
References: <318985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318985/commits/2d6944161d9a45535d4751aa0e931d9acaefa666
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `btrfs-progs` fails to build after `6.9` update on
`staging-next` as:

       > Skipping patch.
       > 2 out of 2 hunks ignored -- saving rejects to file convert/source-ext2.c.rej

The patch was already included in this release. Dropping.
---
 pkgs/tools/filesystems/btrfs-progs/default.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/tools/filesystems/btrfs-progs/default.nix b/pkgs/tools/filesystems/btrfs-progs/default.nix
index 4d416dbb0886..df328c942a1e 100644
--- a/pkgs/tools/filesystems/btrfs-progs/default.nix
+++ b/pkgs/tools/filesystems/btrfs-progs/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, fetchpatch
+{ lib, stdenv, fetchurl
 , buildPackages
 , pkg-config
 , zstd
@@ -17,14 +17,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-fhSl1ZfzI919G0U+Ok5mGn6fB+oGDvv/T3b/gxWRfeg=";
   };
 
-  patches = [
-    # backport fix build with e2fsprogs 1.47.1
-    (fetchpatch {
-      url = "https://github.com/kdave/btrfs-progs/commit/bcb887a4de2c56426a7a7de8d440b6ad75579f10.patch";
-      hash = "sha256-Ir5EiiU0E8GBnGex0Q/WTNexW9XTWFNceiLQvXygIoo=";
-    })
-  ];
-
   nativeBuildInputs = [
     pkg-config
   ] ++ [
