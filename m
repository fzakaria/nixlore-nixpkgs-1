From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] bash: fix compilation under Cygwin
Date: Thu, 07 Nov 2024 04:29:30 +0000
Message-ID: <354137.patch.74bc0449269a@nixpkgs.nixlore.dev>
In-Reply-To: <354137@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137/commits/74bc0449269a80c546899d859e39089e9468bff2
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/5.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 1e1fe340dcda..ae2c7742abc6 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -14,6 +14,7 @@
 , forFHSEnv ? false
 
 , pkgsStatic
+, ncurses
 }:
 
 let
@@ -36,7 +37,7 @@ stdenv.mkDerivation rec {
     # bionic libc is super weird and has issues with fortify outside of its own libc, check this comment:
     # https://github.com/NixOS/nixpkgs/pull/192630#discussion_r978985593
     # or you can check libc/include/sys/cdefs.h in bionic source code
-    ++ lib.optional (stdenv.hostPlatform.libc == "bionic") "fortify";
+    ++ lib.optional (stdenv.hostPlatform.libc == "bionic" || stdenv.hostPlatform.isCygwin) "fortify";
 
   outputs = [ "out" "dev" "man" "doc" "info" ];
 
@@ -84,10 +85,9 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals stdenv.hostPlatform.isCygwin [
     "--without-libintl-prefix"
     "--without-libiconv-prefix"
-    "--with-installed-readline"
+    "--with-curses"
     "bash_cv_dev_stdin=present"
     "bash_cv_dev_fd=standard"
-    "bash_cv_termcap_lib=libncurses"
   ] ++ lib.optionals (stdenv.hostPlatform.libc == "musl") [
     "--disable-nls"
   ] ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
@@ -103,15 +103,10 @@ stdenv.mkDerivation rec {
     ++ lib.optional withDocs texinfo
     ++ lib.optional stdenv.hostPlatform.isDarwin stdenv.cc.bintools;
 
-  buildInputs = lib.optional interactive readline;
+  buildInputs = lib.optional interactive readline ++ lib.optionals stdenv.hostPlatform.isCygwin [ ncurses ];
 
   enableParallelBuilding = true;
 
-  makeFlags = lib.optionals stdenv.hostPlatform.isCygwin [
-    "LOCAL_LDFLAGS=-Wl,--export-all,--out-implib,libbash.dll.a"
-    "SHOBJ_LIBS=-lbash"
-  ];
-
   nativeCheckInputs = [ util-linux ];
   doCheck = false; # dependency cycle, needs to be interactive
 
