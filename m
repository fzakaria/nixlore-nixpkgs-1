From: =?utf-8?q?Karel_Ko=C4=8D=C3=AD?= <cynerd@email.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/make-btrfs-fs: use unshare on Linux
Date: Mon, 02 Dec 2024 11:01:27 +0000
Message-ID: <361051.patch.51d7315a3244@nixpkgs.nixlore.dev>
In-Reply-To: <361051@nixpkgs.nixlore.dev>
References: <361051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361051/commits/51d7315a3244a92019b72cfccb3f8c17e734bbca
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unshare usage fixes issue where mkfs.btrfs is able to bypass
fakeroot and thus read the original owner. The effect is that files on
the created file-system then have invalid owner (user id 1000). It might
be that this affects only build hosts using BTRFS as root FS.
---
 nixos/lib/make-btrfs-fs.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/make-btrfs-fs.nix b/nixos/lib/make-btrfs-fs.nix
index 30d74d5fdb45..ab9b6bb761a9 100644
--- a/nixos/lib/make-btrfs-fs.nix
+++ b/nixos/lib/make-btrfs-fs.nix
@@ -19,10 +19,14 @@
   btrfs-progs,
   libfaketime,
   fakeroot,
+  util-linux,
 }:
 
 let
   sdClosureInfo = pkgs.buildPackages.closureInfo { rootPaths = storePaths; };
+
+  becomeRootPkg = if pkgs.stdenv.buildPlatform.isLinux then util-linux else fakeroot;
+  becomeRoot = if pkgs.stdenv.buildPlatform.isLinux then "unshare -r" else "fakeroot";
 in
 pkgs.stdenv.mkDerivation {
   name = "btrfs-fs.img${lib.optionalString compressImage ".zst"}";
@@ -30,7 +34,7 @@ pkgs.stdenv.mkDerivation {
   nativeBuildInputs = [
     btrfs-progs
     libfaketime
-    fakeroot
+    becomeRootPkg
   ] ++ lib.optional compressImage zstd;
 
   buildCommand = ''
@@ -57,7 +61,7 @@ pkgs.stdenv.mkDerivation {
     cp ${sdClosureInfo}/registration ./rootImage/nix-path-registration
 
     touch $img
-    faketime -f "1970-01-01 00:00:01" fakeroot mkfs.btrfs -L ${volumeLabel} -U ${uuid} -r ./rootImage --shrink $img
+    faketime -f "1970-01-01 00:00:01" ${becomeRoot} mkfs.btrfs -L ${volumeLabel} -U ${uuid} -r ./rootImage --shrink $img
 
     if ! btrfs check $img; then
       echo "--- 'btrfs check' failed for BTRFS image ---"
