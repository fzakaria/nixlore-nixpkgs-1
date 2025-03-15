From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] hunspell: modernize
Date: Sat, 15 Mar 2025 22:52:52 +0000
Message-ID: <390242.patch.cb088a693c0b@nixpkgs.nixlore.dev>
In-Reply-To: <390242@nixpkgs.nixlore.dev>
References: <390242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390242/commits/cb088a693c0b30acc7df752f485741f602eacc6f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 52468a79c83613c98c85cfde19ae991db5fa25eb)
---
 .../libraries/hunspell/default.nix            | 40 ++++++++++---------
 1 file changed, 22 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/libraries/hunspell/default.nix b/pkgs/development/libraries/hunspell/default.nix
index c85963a420dc..e7d4e26f0ab4 100644
--- a/pkgs/development/libraries/hunspell/default.nix
+++ b/pkgs/development/libraries/hunspell/default.nix
@@ -1,22 +1,15 @@
 {
   lib,
   stdenv,
+  autoreconfHook,
   fetchFromGitHub,
   ncurses,
   readline,
-  autoreconfHook,
 }:
 
 stdenv.mkDerivation rec {
-  version = "1.7.2";
   pname = "hunspell";
-
-  src = fetchFromGitHub {
-    owner = "hunspell";
-    repo = "hunspell";
-    rev = "v${version}";
-    sha256 = "sha256-x2FXxnVIqsf5/UEQcvchAndXBv/3mW8Z55djQAFgNA8=";
-  };
+  version = "1.7.2";
 
   outputs = [
     "bin"
@@ -25,11 +18,12 @@ stdenv.mkDerivation rec {
     "man"
   ];
 
-  buildInputs = [
-    ncurses
-    readline
-  ];
-  nativeBuildInputs = [ autoreconfHook ];
+  src = fetchFromGitHub {
+    owner = "hunspell";
+    repo = "hunspell";
+    tag = "v${version}";
+    hash = "sha256-x2FXxnVIqsf5/UEQcvchAndXBv/3mW8Z55djQAFgNA8=";
+  };
 
   patches = [ ./0001-Make-hunspell-look-in-XDG_DATA_DIRS-for-dictionaries.patch ];
 
@@ -37,6 +31,15 @@ stdenv.mkDerivation rec {
     patchShebangs tests
   '';
 
+  strictDeps = true;
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  buildInputs = [
+    ncurses
+    readline
+  ];
+
   autoreconfFlags = [ "-vfi" ];
 
   configureFlags = [
@@ -46,8 +49,7 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ];
 
-  meta = with lib; {
-    homepage = "https://hunspell.sourceforge.net";
+  meta = {
     description = "Spell checker";
     longDescription = ''
       Hunspell is the spell checker of LibreOffice, OpenOffice.org, Mozilla
@@ -69,12 +71,14 @@ stdenv.mkDerivation rec {
             ~/Library/Spelling or /Library/Spelling for spell checking),
         * Delphi, Java (JNA, JNI), Perl, .NET, Python, Ruby ([1], [2]), UNO.
     '';
-    platforms = platforms.all;
-    license = with licenses; [
+    homepage = "https://hunspell.sourceforge.net";
+    license = with lib.licenses; [
       gpl2
       lgpl21
       mpl11
     ];
     maintainers = with lib.maintainers; [ getchoo ];
+    mainProgram = "hunspell";
+    platforms = lib.platforms.all;
   };
 }
