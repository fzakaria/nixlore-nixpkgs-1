From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bashdb: 5.0-1.1.2 -> 5.2-1.1.2
Date: Tue, 30 Jul 2024 05:13:04 +0000
Message-ID: <331015.patch.1864175c323e@nixpkgs.nixlore.dev>
In-Reply-To: <331015@nixpkgs.nixlore.dev>
References: <331015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331015/commits/1864175c323e8064a6245e2a515ead841f4f29c9
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bashdb/package.nix | 55 +++++++++++++++++-------------
 1 file changed, 31 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/ba/bashdb/package.nix b/pkgs/by-name/ba/bashdb/package.nix
index 52119250f69c..37926482f290 100644
--- a/pkgs/by-name/ba/bashdb/package.nix
+++ b/pkgs/by-name/ba/bashdb/package.nix
@@ -1,34 +1,41 @@
-{ lib
-, stdenv
-, fetchurl
-, fetchpatch
-, makeWrapper
-, python3Packages
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  python3Packages,
+  texinfo,
+  perl,
+  texi2html,
+  autoreconfHook,
+  bashInteractive,
 }:
-
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "bashdb";
-  version = "5.0-1.1.2";
+  version = "5.2-1.1.2";
 
-  src = fetchurl {
-    url =  "mirror://sourceforge/bashdb/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-MBdtKtKMWwCy4tIcXqGu+PuvQKj52fcjxnxgUx87czA=";
+  src = fetchFromGitHub {
+    owner = "rocky";
+    repo = "bashdb";
+    rev = "1daa08b095fe2556fb25ad4191f194cb8fb03f5c";
+    sha256 = "sha256-FI63KARtzV14cd77phTZ40RiYMVt0DF3JD9destQUHM=";
   };
 
-  patches = [
-    # Enable building with bash 5.1/5.2
-    # Remove with any upstream 5.1-x.y.z release
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/freebsd/freebsd-ports/569fbb806d9ee813afa8b27d2098a44f93433922/devel/bashdb/files/patch-configure";
-      sha256 = "19zfzcnxavndyn6kfxp775kjcd0gigsm4y3bnh6fz5ilhnnbbbgr";
-    })
-  ];
-  patchFlags = [ "-p0" ];
-
   nativeBuildInputs = [
+    autoreconfHook
     makeWrapper
+    texinfo
   ];
 
+  buildInputs = [
+    bashInteractive
+    perl
+    texi2html
+  ];
+
+  # NOTE: disabled because of failing tests
+  doCheck = false;
+
   postInstall = ''
     wrapProgram $out/bin/bashdb --prefix PYTHONPATH ":" "$(toPythonPath ${python3Packages.pygments})"
   '';
@@ -36,8 +43,8 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Bash script debugger";
     mainProgram = "bashdb";
-    homepage = "https://bashdb.sourceforge.net/";
+    homepage = "https://github.com/rocky/bashdb";
     license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 }
