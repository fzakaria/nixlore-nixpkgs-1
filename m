From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btrfs-progs: user build's python for man pages generation, not host's
Date: Sun, 17 Dec 2023 22:01:33 +0000
Message-ID: <275078.patch.94a71e666077@nixpkgs.nixlore.dev>
In-Reply-To: <275078@nixpkgs.nixlore.dev>
References: <275078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275078/commits/94a71e666077d8619f0a3e43cd42fc16fbe5915b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change build fails on attributes like
`pkgsCross.aarch64-multiplatform.btrfs-progs` as:

    sphinx-build: cannot execute binary file: Exec format error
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
