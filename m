From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] zeek: apply nixfmt
Date: Tue, 27 Aug 2024 01:12:19 +0000
Message-ID: <337609.patch.7af10dcb172f@nixpkgs.nixlore.dev>
In-Reply-To: <337609@nixpkgs.nixlore.dev>
References: <337609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337609/commits/7af10dcb172fe2fa83f8dc1846c50c6bad85b1a3
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/ids/zeek/default.nix           | 65 +++++++++----------
 1 file changed, 32 insertions(+), 33 deletions(-)

diff --git a/pkgs/applications/networking/ids/zeek/default.nix b/pkgs/applications/networking/ids/zeek/default.nix
index 4375cd547aca..6722b399e1b7 100644
--- a/pkgs/applications/networking/ids/zeek/default.nix
+++ b/pkgs/applications/networking/ids/zeek/default.nix
@@ -1,28 +1,32 @@
-{ lib
-, stdenv
-, callPackage
-, fetchurl
-, cmake
-, flex
-, bison
-, openssl
-, libkqueue
-, libpcap
-, zlib
-, file
-, curl
-, libmaxminddb
-, gperftools
-, python3
-, swig4
-, gettext
-, coreutils
-, ncurses
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchurl,
+  cmake,
+  flex,
+  bison,
+  openssl,
+  libkqueue,
+  libpcap,
+  zlib,
+  file,
+  curl,
+  libmaxminddb,
+  gperftools,
+  python3,
+  swig4,
+  gettext,
+  coreutils,
+  ncurses,
 }:
 
 let
   broker = callPackage ./broker { };
-  python = python3.withPackages (p: [ p.gitpython p.semantic-version ]);
+  python = python3.withPackages (p: [
+    p.gitpython
+    p.semantic-version
+  ]);
 in
 stdenv.mkDerivation rec {
   pname = "zeek";
@@ -35,9 +39,7 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
-  patches = [
-    ./fix-installation.patch
-  ];
+  patches = [ ./fix-installation.patch ];
 
   nativeBuildInputs = [
     bison
@@ -58,11 +60,7 @@ stdenv.mkDerivation rec {
     openssl
     zlib
     python
-  ] ++ lib.optionals stdenv.isLinux [
-    libkqueue
-  ] ++ lib.optionals stdenv.isDarwin [
-    gettext
-  ];
+  ] ++ lib.optionals stdenv.isLinux [ libkqueue ] ++ lib.optionals stdenv.isDarwin [ gettext ];
 
   postPatch = ''
     patchShebangs ./ci/collect-repo-info.py
@@ -78,9 +76,7 @@ stdenv.mkDerivation rec {
     "-DZEEK_STATE_DIR=/var/lib/zeek"
     "-DZEEK_SPOOL_DIR=/var/spool/zeek"
     "-DDISABLE_JAVASCRIPT=ON"
-  ] ++ lib.optionals stdenv.isLinux [
-    "-DLIBKQUEUE_ROOT_DIR=${libkqueue}"
-  ];
+  ] ++ lib.optionals stdenv.isLinux [ "-DLIBKQUEUE_ROOT_DIR=${libkqueue}" ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-faligned-allocation";
 
@@ -105,7 +101,10 @@ stdenv.mkDerivation rec {
     homepage = "https://www.zeek.org";
     changelog = "https://github.com/zeek/zeek/blob/v${version}/CHANGES";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ pSub tobim ];
+    maintainers = with maintainers; [
+      pSub
+      tobim
+    ];
     platforms = platforms.unix;
   };
 }
