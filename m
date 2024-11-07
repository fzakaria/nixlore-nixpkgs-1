From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] bintools-wrapper: don't set fortify on Cygwin
Date: Thu, 07 Nov 2024 04:29:32 +0000
Message-ID: <354137.patch.c0b60f38d178@nixpkgs.nixlore.dev>
In-Reply-To: <354137@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137/commits/c0b60f38d17897cfc626e58215f1a4c0a85ef8fc
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The size of various things don't line up when enabling fortification.
This might be able to be fixed by looking at the Cywin builds, because
I think they don't generally disable fortify.
---
 pkgs/build-support/bintools-wrapper/default.nix | 2 ++
 pkgs/development/libraries/ncurses/default.nix  | 5 -----
 pkgs/development/libraries/readline/8.2.nix     | 2 --
 pkgs/shells/bash/5.nix                          | 2 +-
 4 files changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index a2a0736c2221..5f9904162a0b 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -39,8 +39,10 @@
 , defaultHardeningFlags ? [
     "bindnow"
     "format"
+  ] ++ lib.optionals (!stdenvNoCC.targetPlatform.isCygwin) [
     "fortify"
     "fortify3"
+  ] ++ [
     "pic"
     "relro"
     "stackprotector"
diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index 8dc98c70bdb8..0ee09d2416cd 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -99,11 +99,6 @@ stdenv.mkDerivation (finalAttrs: {
     CFLAGS=-D_XOPEN_SOURCE_EXTENDED
   '';
 
-  # Fortify currently breaks under the nixpkgs' Cygwin with errors such as:
-  #     two or more data types in declaration specifiers
-  #     conflicting types for 'read'
-  hardeningDisable = lib.optionals stdenv.hostPlatform.isCygwin [ "fortify" ];
-
   enableParallelBuilding = true;
 
   doCheck = false;
diff --git a/pkgs/development/libraries/readline/8.2.nix b/pkgs/development/libraries/readline/8.2.nix
index 40833dec2533..4f85d75ad325 100644
--- a/pkgs/development/libraries/readline/8.2.nix
+++ b/pkgs/development/libraries/readline/8.2.nix
@@ -35,8 +35,6 @@ stdenv.mkDerivation rec {
      in
        import ./readline-8.2-patches.nix patch);
 
-  hardeningDisable = lib.optionals stdenv.hostPlatform.isCygwin [ "fortify" ];
-
   patches = lib.optionals (curses-library.pname == "ncurses") [
     ./link-against-ncurses.patch
   ] ++ [
diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index ae2c7742abc6..ecc081355138 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     # bionic libc is super weird and has issues with fortify outside of its own libc, check this comment:
     # https://github.com/NixOS/nixpkgs/pull/192630#discussion_r978985593
     # or you can check libc/include/sys/cdefs.h in bionic source code
-    ++ lib.optional (stdenv.hostPlatform.libc == "bionic" || stdenv.hostPlatform.isCygwin) "fortify";
+    ++ lib.optional (stdenv.hostPlatform.libc == "bionic") "fortify";
 
   outputs = [ "out" "dev" "man" "doc" "info" ];
 
