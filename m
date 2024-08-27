From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] proot: apply nixfmt
Date: Tue, 27 Aug 2024 01:12:23 +0000
Message-ID: <337609.patch.38db89fd199f@nixpkgs.nixlore.dev>
In-Reply-To: <337609@nixpkgs.nixlore.dev>
References: <337609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337609/commits/38db89fd199f9bd8a004a5721c58cfff90a083a4
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/proot/default.nix | 34 ++++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/system/proot/default.nix b/pkgs/tools/system/proot/default.nix
index e9447c1e33bb..b9124d37ce35 100644
--- a/pkgs/tools/system/proot/default.nix
+++ b/pkgs/tools/system/proot/default.nix
@@ -1,8 +1,16 @@
-{ lib, stdenv, fetchFromGitHub
-, talloc
-, pkg-config
-, ncurses
-, docutils, swig4, python3, coreutils, enablePython ? true }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  talloc,
+  pkg-config,
+  ncurses,
+  docutils,
+  swig4,
+  python3,
+  coreutils,
+  enablePython ? true,
+}:
 
 stdenv.mkDerivation rec {
   pname = "proot";
@@ -22,8 +30,14 @@ stdenv.mkDerivation rec {
     sed -i /CROSS_COMPILE/d src/GNUmakefile
   '';
 
-  buildInputs = [ ncurses talloc ] ++ lib.optional enablePython python3;
-  nativeBuildInputs = [ pkg-config docutils ] ++ lib.optional enablePython swig4;
+  buildInputs = [
+    ncurses
+    talloc
+  ] ++ lib.optional enablePython python3;
+  nativeBuildInputs = [
+    pkg-config
+    docutils
+  ] ++ lib.optional enablePython swig4;
 
   enableParallelBuilding = true;
 
@@ -47,7 +61,11 @@ stdenv.mkDerivation rec {
     description = "User-space implementation of chroot, mount --bind and binfmt_misc";
     platforms = platforms.linux;
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ ianwookim makefu veprbl ];
+    maintainers = with maintainers; [
+      ianwookim
+      makefu
+      veprbl
+    ];
     mainProgram = "proot";
   };
 }
