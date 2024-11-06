From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] guestfs-tools: nixfmt
Date: Wed, 06 Nov 2024 11:09:17 +0000
Message-ID: <353995.patch.09509e06cdfd@nixpkgs.nixlore.dev>
In-Reply-To: <353995@nixpkgs.nixlore.dev>
References: <353995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353995/commits/09509e06cdfdda60eee020874fc8069ef959dcd3
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guestfs-tools/package.nix | 123 ++++++++++++----------
 1 file changed, 70 insertions(+), 53 deletions(-)

diff --git a/pkgs/by-name/gu/guestfs-tools/package.nix b/pkgs/by-name/gu/guestfs-tools/package.nix
index fddaa22a2dbf..4f0a8bf94e2a 100644
--- a/pkgs/by-name/gu/guestfs-tools/package.nix
+++ b/pkgs/by-name/gu/guestfs-tools/package.nix
@@ -1,31 +1,32 @@
-{ lib
-, stdenv
-, fetchurl
-, bash-completion
-, bison
-, cdrkit
-, cpio
-, curl
-, flex
-, getopt
-, glib
-, gnupg
-, hivex
-, jansson
-, libguestfs-with-appliance
-, libosinfo
-, libvirt
-, libxml2
-, makeWrapper
-, ncurses
-, ocamlPackages
-, openssl
-, pcre2
-, perlPackages
-, pkg-config
-, qemu
-, xz
-, gitUpdater
+{
+  lib,
+  stdenv,
+  fetchurl,
+  bash-completion,
+  bison,
+  cdrkit,
+  cpio,
+  curl,
+  flex,
+  getopt,
+  glib,
+  gnupg,
+  hivex,
+  jansson,
+  libguestfs-with-appliance,
+  libosinfo,
+  libvirt,
+  libxml2,
+  makeWrapper,
+  ncurses,
+  ocamlPackages,
+  openssl,
+  pcre2,
+  perlPackages,
+  pkg-config,
+  qemu,
+  xz,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,28 +38,29 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-02khDS2NLG1QOSqswtDoqBX2Mg6sE/OiUoP9JFs4vTU=";
   };
 
-  nativeBuildInputs = [
-    bison
-    cdrkit
-    cpio
-    flex
-    getopt
-    makeWrapper
-    pkg-config
-    qemu
-  ] ++
-  (with perlPackages; [
-    GetoptLong
-    libintl-perl
-    ModuleBuild
-    perl
-    Po4a
-  ]) ++
-  (with ocamlPackages; [
-    findlib
-    ocaml
-    ounit2
-  ]);
+  nativeBuildInputs =
+    [
+      bison
+      cdrkit
+      cpio
+      flex
+      getopt
+      makeWrapper
+      pkg-config
+      qemu
+    ]
+    ++ (with perlPackages; [
+      GetoptLong
+      libintl-perl
+      ModuleBuild
+      perl
+      Po4a
+    ])
+    ++ (with ocamlPackages; [
+      findlib
+      ocaml
+      ounit2
+    ]);
 
   buildInputs = [
     bash-completion
@@ -100,10 +102,22 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     wrapProgram $out/bin/virt-builder \
       --argv0 virt-builder \
-      --prefix PATH : ${lib.makeBinPath [ curl gnupg ]}:$out/bin \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          curl
+          gnupg
+        ]
+      }:$out/bin \
       --suffix VIRT_BUILDER_DIRS : /etc:$out/etc
     wrapProgram $out/bin/virt-win-reg \
-      --prefix PERL5LIB : ${with perlPackages; makeFullPerlPath [ hivex libintl-perl libguestfs-with-appliance ]}
+      --prefix PERL5LIB : ${
+        with perlPackages;
+        makeFullPerlPath [
+          hivex
+          libintl-perl
+          libguestfs-with-appliance
+        ]
+      }
   '';
 
   passthru.updateScript = gitUpdater {
@@ -114,7 +128,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Extra tools for accessing and modifying virtual machine disk images";
-    license = with lib.licenses; [ gpl2Plus lgpl21Plus ];
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl21Plus
+    ];
     homepage = "https://libguestfs.org/";
     changelog = "https://www.libguestfs.org/guestfs-tools-release-notes-${lib.versions.majorMinor finalAttrs.version}.1.html";
     maintainers = [ ];
