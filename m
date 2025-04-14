From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtkdialog: 0.8.3 -> 0.8.6-pre
Date: Mon, 14 Apr 2025 11:54:16 +0000
Message-ID: <398551.patch.1e4a78b858cd@nixpkgs.nixlore.dev>
In-Reply-To: <398551@nixpkgs.nixlore.dev>
References: <398551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398551/commits/1e4a78b858cd33170c26f7ff0bef983f61df5329
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The puppylinux people took over development of gtkdialog a while ago.
This fork contains fixes for GCC 14 as well, so we push all the way
to master to get it to build again. Last official release would have
been from 2022, but backporting the patch is too much work I think.

They also switched the build system over to meson and cmake, easy
enough.
---
 pkgs/by-name/gt/gtkdialog/package.nix | 37 ++++++++++++++-------------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/gt/gtkdialog/package.nix b/pkgs/by-name/gt/gtkdialog/package.nix
index 4de4f9929fb9..5f6357a99112 100644
--- a/pkgs/by-name/gt/gtkdialog/package.nix
+++ b/pkgs/by-name/gt/gtkdialog/package.nix
@@ -1,34 +1,35 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  fetchpatch,
-  gtk2,
+  meson,
+  ninja,
+  cmake,
+  gtk-layer-shell,
+  bison,
+  flex,
+  vte,
+  fetchFromGitHub,
+  gtk3,
   pkg-config,
 }:
 
 stdenv.mkDerivation rec {
   pname = "gtkdialog";
-  version = "0.8.3";
+  version = "0.8.6-pre";
 
-  src = fetchurl {
-    url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "ff89d2d7f1e6488e5df5f895716ac1d4198c2467a2a5dc1f51ab408a2faec38e";
+  src = fetchFromGitHub {
+    owner = "puppylinux-woof-CE";
+    repo = "gtkdialog";
+    # master branch commit that includes the fix for GCC 14
+    rev = "db9b3347d2e001c7530f471e7e89c1b34011e7cf";
+    hash = "sha256-VaKyR7KJOAHzZ3YrTVDN7DssRNQeWhZExiY79eEZNP4=";
   };
-  patches = [
-    # Pull Gentoo patch for -fno-common toolchain fix.
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/x11-misc/gtkdialog/files/gtkdialog-0.8.3-fno-common.patch?id=98692e4c4ad494b88c4902ca1ab3e6541190bbe8";
-      sha256 = "1mh01krzpfy7lbbqx3xm71xsiqqgg67w4snv794wspfqkk2hicvz";
-    })
-  ];
 
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ gtk2 ];
+  nativeBuildInputs = [ pkg-config meson ninja cmake bison flex ];
+  buildInputs = [ gtk3 gtk-layer-shell vte ];
 
   meta = {
-    homepage = "https://code.google.com/archive/p/gtkdialog/";
+    homepage = "https://github.com/puppylinux-woof-CE/gtkdialog";
     # community links: http://murga-linux.com/puppy/viewtopic.php?t=111923 -> https://github.com/01micko/gtkdialog
     description = "Small utility for fast and easy GUI building from many scripted and compiled languages";
     mainProgram = "gtkdialog";
