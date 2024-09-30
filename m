From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gawk: remove libsigsegv
Date: Mon, 30 Sep 2024 14:37:22 +0000
Message-ID: <345519.patch.c7a2adb7e73f@nixpkgs.nixlore.dev>
In-Reply-To: <345519@nixpkgs.nixlore.dev>
References: <345519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345519/commits/c7a2adb7e73fbc6629a95fe77cd51444f074c1f1
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/default.nix    | 1 -
 pkgs/tools/text/gawk/default.nix | 9 ---------
 2 files changed, 10 deletions(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 91ea577570f2..9ac5894bc336 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -648,7 +648,6 @@ in
         # Library dependencies
         ++ map lib.getLib (
             [ attr acl zlib gnugrep.pcre2 libidn2 libunistring ]
-            ++ lib.optional (gawk.libsigsegv != null) gawk.libsigsegv
           )
         # More complicated cases
         ++ (map (x: lib.getOutput x (getLibc prevStage)) [ "out" "dev" "bin" ] )
diff --git a/pkgs/tools/text/gawk/default.nix b/pkgs/tools/text/gawk/default.nix
index 669aa5f1114e..e4d66435ca59 100644
--- a/pkgs/tools/text/gawk/default.nix
+++ b/pkgs/tools/text/gawk/default.nix
@@ -1,8 +1,6 @@
 { lib, stdenv, fetchurl
 , removeReferencesTo
 , runtimeShellPackage
-# TODO: links -lsigsegv but loses the reference for some reason
-, withSigsegv ? (false && stdenv.hostPlatform.system != "x86_64-cygwin"), libsigsegv
 , interactive ? false, readline
 , autoreconfHook # no-pma fix
 
@@ -51,14 +49,11 @@ stdenv.mkDerivation rec {
   buildInputs = lib.optionals interactive [
     runtimeShellPackage
     readline
-  ] ++ lib.optionals withSigsegv [
-    libsigsegv
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     locale
   ];
 
   configureFlags = [
-    (if withSigsegv then "--with-libsigsegv-prefix=${libsigsegv}" else "--without-libsigsegv")
     (if interactive then "--with-readline=${readline.dev}" else "--without-readline")
   ];
 
@@ -78,10 +73,6 @@ stdenv.mkDerivation rec {
     ln -s gawk.1 "''${!outputMan}"/share/man/man1/awk.1
   '';
 
-  passthru = {
-    libsigsegv = if withSigsegv then libsigsegv else null; # for stdenv bootstrap
-  };
-
   meta = with lib; {
     homepage = "https://www.gnu.org/software/gawk/";
     description = "GNU implementation of the Awk programming language";
