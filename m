From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hfsprogs: 332.25 -> 627.40.1
Date: Thu, 03 Oct 2024 11:58:47 +0000
Message-ID: <346150.patch.f1cb1ac41709@nixpkgs.nixlore.dev>
In-Reply-To: <346150@nixpkgs.nixlore.dev>
References: <346150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346150/commits/f1cb1ac417093b8fa5dde34ff0197577684b3c61
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use Gentoo fork, clean up build, nixfmt
---
 pkgs/tools/filesystems/hfsprogs/default.nix | 66 ++++++++-------------
 1 file changed, 24 insertions(+), 42 deletions(-)

diff --git a/pkgs/tools/filesystems/hfsprogs/default.nix b/pkgs/tools/filesystems/hfsprogs/default.nix
index 127050f02585..17b787b08b83 100644
--- a/pkgs/tools/filesystems/hfsprogs/default.nix
+++ b/pkgs/tools/filesystems/hfsprogs/default.nix
@@ -1,53 +1,35 @@
-{ lib, stdenv, fetchurl, fetchFromGitHub, openssl, libbsd }:
-
-let
-  version = "332.25";
-
-  apple_src = fetchFromGitHub {
-    owner = "apple-oss-distributions";
-    repo = "diskdev_cmds";
-    rev = "diskdev_cmds-${version}";
-    hash = "sha256-cycPGPx2Gbjn4FKGKuQKJkh+dWGbJfy6C+LTz8rrs0A=";
-    name = "diskdev_cmds-${version}";
-  };
-in
-
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libbsd,
+  libuuid,
+  openssl,
+}:
 stdenv.mkDerivation rec {
   pname = "hfsprogs";
-  inherit version;
-
-  srcs = [
-    (fetchurl {
-      url = "http://ftp.de.debian.org/debian/pool/main/h/hfsprogs/hfsprogs_${version}-11.debian.tar.gz";
-      sha256 = "62d9b8599c66ebffbc57ce5d776e20b41341130d9b27341d63bda08460ebde7c";
-    })
-    apple_src
-  ];
-
-  postPatch = ''
-    sed -ie '/sys\/sysctl.h/d' newfs_hfs.tproj/makehfs.c
-  '';
+  version = "627.40.1-linux";
 
-  sourceRoot = apple_src.name;
-  patches = [ "../debian/patches/*.patch" ];
+  src = fetchFromGitHub {
+    owner = "glaubitz";
+    repo = "hfs";
+    rev = "a9496556b0a5fa805139ea20b44081d48aae912a";
+    hash = "sha256-i6fXPWHU03ErUN2irP2cLJbpqi1OrTtcQE+ohAz+Eio=";
+  };
 
-  buildInputs = [ openssl libbsd ];
-  makefile = "Makefile.lnx";
+  buildInputs = [
+    libbsd
+    libuuid
+    openssl
+  ];
 
-  # Inspired by PKGBUILD of https://www.archlinux.org/packages/community/x86_64/hfsprogs/
   installPhase = ''
-    # Create required package directories
-    install -m 755 -d "$out/bin"
-    install -m 755 -d "$out/share/hfsprogs"
-    install -m 755 -d "$out/share/man/man8/"
     # Copy executables
-    install -m 755 "newfs_hfs.tproj/newfs_hfs" "$out/bin/mkfs.hfsplus"
-    install -m 755 "fsck_hfs.tproj/fsck_hfs" "$out/bin/fsck.hfsplus"
-    # Copy shared data
-    install -m 644 "newfs_hfs.tproj/hfsbootdata.img" "$out/share/hfsprogs/hfsbootdata"
+    install -Dm 555 "newfs_hfs/newfs_hfs" "$out/bin/mkfs.hfsplus"
+    install -Dm 555 "fsck_hfs/fsck_hfs" "$out/bin/fsck.hfsplus"
     # Copy man pages
-    install -m 644 "newfs_hfs.tproj/newfs_hfs.8" "$out/share/man/man8/mkfs.hfsplus.8"
-    install -m 644 "fsck_hfs.tproj/fsck_hfs.8" "$out/share/man/man8/fsck.hfsplus.8"
+    install -Dm 444 "newfs_hfs/newfs_hfs.8" "$out/share/man/man8/mkfs.hfsplus.8"
+    install -Dm 444 "fsck_hfs/fsck_hfs.8" "$out/share/man/man8/fsck.hfsplus.8"
   '';
 
   meta = {
