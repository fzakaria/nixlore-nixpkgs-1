From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] libguestfs: format with nixfmt-rfc-style
Date: Thu, 17 Oct 2024 18:28:58 +0000
Message-ID: <349339.patch.7f14c86bbc70@nixpkgs.nixlore.dev>
In-Reply-To: <349339@nixpkgs.nixlore.dev>
References: <349339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349339/commits/7f14c86bbc70c413ffffdde0b970bc336b128555
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libguestfs-appliance/package.nix       |  17 +-
 .../li/libguestfs-with-appliance/package.nix  |   9 +-
 pkgs/by-name/li/libguestfs/package.nix        | 189 ++++++++++--------
 3 files changed, 118 insertions(+), 97 deletions(-)

diff --git a/pkgs/by-name/li/libguestfs-appliance/package.nix b/pkgs/by-name/li/libguestfs-appliance/package.nix
index 1cedb03cb764..52cd8be51383 100644
--- a/pkgs/by-name/li/libguestfs-appliance/package.nix
+++ b/pkgs/by-name/li/libguestfs-appliance/package.nix
@@ -1,6 +1,7 @@
-{ lib
-, stdenvNoCC
-, fetchurl
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -24,8 +25,14 @@ stdenvNoCC.mkDerivation rec {
   meta = with lib; {
     description = "VM appliance disk image used in libguestfs package";
     homepage = "https://libguestfs.org";
-    license = with licenses; [ gpl2Plus lgpl2Plus ];
-    platforms = [ "i686-linux" "x86_64-linux" ];
+    license = with licenses; [
+      gpl2Plus
+      lgpl2Plus
+    ];
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
     hydraPlatforms = [ ]; # Hydra fails with "Output limit exceeded"
   };
 }
diff --git a/pkgs/by-name/li/libguestfs-with-appliance/package.nix b/pkgs/by-name/li/libguestfs-with-appliance/package.nix
index bd7d524d4a05..80ecb1ddf2ac 100644
--- a/pkgs/by-name/li/libguestfs-with-appliance/package.nix
+++ b/pkgs/by-name/li/libguestfs-with-appliance/package.nix
@@ -1,8 +1,3 @@
-{
-libguestfs,
-libguestfs-appliance,
-}:
+{ libguestfs, libguestfs-appliance }:
 
-libguestfs.override {
-    appliance = libguestfs-appliance;
-}
\ No newline at end of file
+libguestfs.override { appliance = libguestfs-appliance; }
diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
index 79bb6bd388c6..06c1567b89f7 100644
--- a/pkgs/by-name/li/libguestfs/package.nix
+++ b/pkgs/by-name/li/libguestfs/package.nix
@@ -1,44 +1,45 @@
-{ lib
-, stdenv
-, fetchurl
-, pkg-config
-, autoreconfHook
-, makeWrapper
-, libxcrypt
-, ncurses
-, cpio
-, gperf
-, cdrkit
-, flex
-, bison
-, qemu
-, pcre2
-, augeas
-, libxml2
-, acl
-, libcap
-, libcap_ng
-, libconfig
-, systemd
-, fuse
-, yajl
-, libvirt
-, hivex
-, db
-, gmp
-, readline
-, file
-, numactl
-, libapparmor
-, jansson
-, getopt
-, perlPackages
-, ocaml-ng
-, libtirpc
-, appliance ? null
-, javaSupport ? false
-, jdk
-, zstd
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  autoreconfHook,
+  makeWrapper,
+  libxcrypt,
+  ncurses,
+  cpio,
+  gperf,
+  cdrkit,
+  flex,
+  bison,
+  qemu,
+  pcre2,
+  augeas,
+  libxml2,
+  acl,
+  libcap,
+  libcap_ng,
+  libconfig,
+  systemd,
+  fuse,
+  yajl,
+  libvirt,
+  hivex,
+  db,
+  gmp,
+  readline,
+  file,
+  numactl,
+  libapparmor,
+  jansson,
+  getopt,
+  perlPackages,
+  ocaml-ng,
+  libtirpc,
+  appliance ? null,
+  javaSupport ? false,
+  jdk,
+  zstd,
 }:
 
 assert appliance == null || lib.isDerivation appliance;
@@ -57,46 +58,63 @@ stdenv.mkDerivation rec {
   };
 
   strictDeps = true;
-  nativeBuildInputs = [
-    autoreconfHook
-    bison
-    cdrkit
-    cpio
-    flex
-    getopt
-    gperf
-    makeWrapper
-    pkg-config
-    qemu
-    zstd
-  ] ++ (with perlPackages; [ perl libintl-perl GetoptLong ModuleBuild ])
-  ++ (with ocamlPackages'; [ ocaml findlib ]);
-  buildInputs = [
-    libxcrypt
-    ncurses
-    jansson
-    pcre2
-    augeas
-    libxml2
-    acl
-    libcap
-    libcap_ng
-    libconfig
-    systemd
-    fuse
-    yajl
-    libvirt
-    gmp
-    readline
-    file
-    hivex
-    db
-    numactl
-    libapparmor
-    perlPackages.ModuleBuild
-    libtirpc
-  ] ++ (with ocamlPackages'; [ ocamlbuild ocaml_libvirt gettext-stub ounit ])
-  ++ lib.optional javaSupport jdk;
+  nativeBuildInputs =
+    [
+      autoreconfHook
+      bison
+      cdrkit
+      cpio
+      flex
+      getopt
+      gperf
+      makeWrapper
+      pkg-config
+      qemu
+      zstd
+    ]
+    ++ (with perlPackages; [
+      perl
+      libintl-perl
+      GetoptLong
+      ModuleBuild
+    ])
+    ++ (with ocamlPackages'; [
+      ocaml
+      findlib
+    ]);
+  buildInputs =
+    [
+      libxcrypt
+      ncurses
+      jansson
+      pcre2
+      augeas
+      libxml2
+      acl
+      libcap
+      libcap_ng
+      libconfig
+      systemd
+      fuse
+      yajl
+      libvirt
+      gmp
+      readline
+      file
+      hivex
+      db
+      numactl
+      libapparmor
+      perlPackages.ModuleBuild
+      libtirpc
+    ]
+    ++ (with ocamlPackages'; [
+      ocamlbuild
+      ocaml_libvirt
+      gettext-stub
+      ounit
+    ])
+    ++ lib.optional javaSupport jdk;
 
   prePatch = ''
     # build-time scripts
@@ -116,9 +134,7 @@ stdenv.mkDerivation rec {
     "--with-distro=NixOS"
     "--with-guestfs-path=${placeholder "out"}/lib/guestfs"
   ] ++ lib.optionals (!javaSupport) [ "--without-java" ];
-  patches = [
-    ./libguestfs-syms.patch
-  ];
+  patches = [ ./libguestfs-syms.patch ];
 
   createFindlibDestdir = true;
 
@@ -162,7 +178,10 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Tools for accessing and modifying virtual machine disk images";
-    license = with licenses; [ gpl2Plus lgpl21Plus ];
+    license = with licenses; [
+      gpl2Plus
+      lgpl21Plus
+    ];
     homepage = "https://libguestfs.org/";
     maintainers = with maintainers; [ offline ];
     platforms = platforms.linux;
