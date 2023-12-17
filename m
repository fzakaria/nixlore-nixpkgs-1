From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btrfs-progs: use buildPackages' python3 to fix cross compilation
Date: Sun, 17 Dec 2023 23:05:06 +0000
Message-ID: <275085.patch.bb52d7f4ed29@nixpkgs.nixlore.dev>
In-Reply-To: <275085@nixpkgs.nixlore.dev>
References: <275085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275085/commits/bb52d7f4ed295e5a1dde2f7ab1cafcd3903ab361
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/btrfs-progs/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/btrfs-progs/default.nix b/pkgs/tools/filesystems/btrfs-progs/default.nix
index ba40e432cad1..dc9f8a0a27d6 100644
--- a/pkgs/tools/filesystems/btrfs-progs/default.nix
+++ b/pkgs/tools/filesystems/btrfs-progs/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchurl
-, pkg-config, python3
+, buildPackages
+, pkg-config
 , zstd
 , acl, attr, e2fsprogs, libuuid, lzo, udev, zlib
 , runCommand, btrfs-progs
@@ -19,7 +20,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
   ] ++ [
-    (python3.withPackages (ps: with ps; [
+    (buildPackages.python3.withPackages (ps: with ps; [
       sphinx
       sphinx-rtd-theme
     ]))
