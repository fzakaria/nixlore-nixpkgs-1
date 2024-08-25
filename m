From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qqwing: fix cross compilation and pkgconfig generation
Date: Sun, 25 Aug 2024 15:09:40 +0000
Message-ID: <337264.patch.948c196ec755@nixpkgs.nixlore.dev>
In-Reply-To: <337264@nixpkgs.nixlore.dev>
References: <337264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337264/commits/948c196ec7558895553be4b7f69d8043dc6d3124
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/qqwing/default.nix | 55 +++++++++++++++++++++++------------
 1 file changed, 37 insertions(+), 18 deletions(-)

diff --git a/pkgs/games/qqwing/default.nix b/pkgs/games/qqwing/default.nix
index 39f1d43fb46e..8fa696de889f 100644
--- a/pkgs/games/qqwing/default.nix
+++ b/pkgs/games/qqwing/default.nix
@@ -1,4 +1,12 @@
-{ lib, stdenv, fetchFromGitHub, perl, autoconf, automake, libtool }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  perl,
+  autoconf,
+  automake,
+  libtool,
+}:
 
 stdenv.mkDerivation rec {
   pname = "qqwing";
@@ -7,31 +15,42 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "stephenostermiller";
     repo = "qqwing";
-    rev = "v${version}";
-    sha256 = "1qq0vi4ch4y3a5fb1ncr0yzkj3mbvdiwa3d51qpabq94sh0cz09i";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-MYHPANQk4aUuDqUNxWPbqw45vweZ2bBcUcMTyEjcAOM=";
   };
 
-  postPatch = ''
-    for file in "src-first-comment.pl" "src_neaten.pl"; do
-      substituteInPlace "build/$file" \
-        --replace "#!/usr/bin/perl" "#!${perl}/bin/perl"
-    done
+  strictDeps = true;
 
-    substituteInPlace "build/cpp_install.sh" \
-      --replace "sudo " ""
-  '';
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+    perl
+  ];
+
+  configureFlags = [
+    "--prefix=${placeholder "out"}"
+  ];
 
-  nativeBuildInputs = [ autoconf automake ];
-  buildInputs = [ perl libtool ];
+  buildFlags = [
+    "cppcompile"
+  ];
 
-  makeFlags = [ "prefix=$(out)" "tgz" ];
+  postPatch = ''
+    patchShebangs --build build/src-first-comment.pl build/src_neaten.pl
+
+    substituteInPlace build/cpp_configure.sh \
+      --replace-fail "./configure" "./configure $configureFlags"
+    substituteInPlace build/cpp_install.sh \
+      --replace-fail "sudo " ""
+  '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://qqwing.com";
     description = "Sudoku generating and solving software";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ nickcao ];
     mainProgram = "qqwing";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-    maintainers = [ ];
   };
 }
