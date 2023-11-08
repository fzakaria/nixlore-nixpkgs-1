From: "Gustavo Coutinho de Souza" <dev@onemoresuza.mailer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbe: 1.1 -> 1.1-unstable-2023-08-18
Date: Wed, 08 Nov 2023 16:13:16 +0000
Message-ID: <266292.patch.7ce2f866fc64@nixpkgs.nixlore.dev>
In-Reply-To: <266292@nixpkgs.nixlore.dev>
References: <266292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266292/commits/7ce2f866fc6468ff5a7e64b7072e83f2e270f3c0
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes implemented up to 36946a51[1] (dbgfile and dbgloc) are
needed for more recent versions of Hare.

[1]: https://c9x.me/git/qbe.git/commit/?id=36946a5142c40b733d25ea5ca469f7949ee03439
---
 pkgs/development/compilers/qbe/default.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/qbe/default.nix b/pkgs/development/compilers/qbe/default.nix
index ee075ec04056..24a4fd161654 100644
--- a/pkgs/development/compilers/qbe/default.nix
+++ b/pkgs/development/compilers/qbe/default.nix
@@ -1,15 +1,17 @@
-{ lib, stdenv
-, fetchzip
+{ lib
+, stdenv
 , callPackage
+, fetchgit
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "qbe";
-  version = "1.1";
+  version = "1.1-unstable-2023-08-18";
 
-  src = fetchzip {
-    url = "https://c9x.me/compile/release/qbe-${version}.tar.xz";
-    sha256 = "sha256-yFZ3cpp7eLjf7ythKFTY1YEJYyfeg2en4/D8+9oM1B4=";
+  src = fetchgit {
+    url = "git://c9x.me/qbe.git";
+    rev = "0d929287d77ccc3fb52ca8bd072678b5ae2c81c8";
+    hash = "sha256-4pwkMUDnOI11P+priMowf9HE/Dva8FKQIrk0rEDa1NE=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
@@ -17,13 +19,13 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   passthru = {
-    tests.can-run-hello-world = callPackage ./test-can-run-hello-world.nix {};
+    tests.can-run-hello-world = callPackage ./test-can-run-hello-world.nix { };
   };
 
   meta = with lib; {
     homepage = "https://c9x.me/compile/";
     description = "A small compiler backend written in C";
-    maintainers = with maintainers; [ fgaz ];
+    maintainers = with maintainers; [ fgaz onemoresuza ];
     license = licenses.mit;
     platforms = platforms.all;
   };
