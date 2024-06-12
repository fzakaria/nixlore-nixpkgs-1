From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] hunspell: format with nixfmt
Date: Wed, 12 Jun 2024 04:42:20 +0000
Message-ID: <319218.patch.954c3f9ad172@nixpkgs.nixlore.dev>
In-Reply-To: <319218@nixpkgs.nixlore.dev>
References: <319218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319218/commits/954c3f9ad172aa675bbfef41df5d1c1df8e9dcd1
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hunspell/default.nix |  4 +---
 pkgs/development/libraries/hunspell/wrapper.nix | 10 ++++++++--
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/hunspell/default.nix b/pkgs/development/libraries/hunspell/default.nix
index 0644c6b6e984..f1cf30525653 100644
--- a/pkgs/development/libraries/hunspell/default.nix
+++ b/pkgs/development/libraries/hunspell/default.nix
@@ -31,9 +31,7 @@ stdenv.mkDerivation rec {
   ];
   nativeBuildInputs = [ autoreconfHook ];
 
-  patches = [
-    ./0001-Make-hunspell-look-in-XDG_DATA_DIRS-for-dictionaries.patch
-  ];
+  patches = [ ./0001-Make-hunspell-look-in-XDG_DATA_DIRS-for-dictionaries.patch ];
 
   postPatch = ''
     patchShebangs tests
diff --git a/pkgs/development/libraries/hunspell/wrapper.nix b/pkgs/development/libraries/hunspell/wrapper.nix
index 01987ab71858..47a5e88a03aa 100644
--- a/pkgs/development/libraries/hunspell/wrapper.nix
+++ b/pkgs/development/libraries/hunspell/wrapper.nix
@@ -1,4 +1,10 @@
-{ stdenv, lib, hunspell, makeWrapper, dicts ? [] }:
+{
+  stdenv,
+  lib,
+  hunspell,
+  makeWrapper,
+  dicts ? [ ],
+}:
 let
   searchPath = lib.makeSearchPath "share/hunspell" dicts;
 in
@@ -8,5 +14,5 @@ stdenv.mkDerivation {
   buildCommand = ''
     makeWrapper ${hunspell.bin}/bin/hunspell $out/bin/hunspell --prefix DICPATH : ${lib.escapeShellArg searchPath}
   '';
-  meta = removeAttrs hunspell.meta ["outputsToInstall"];
+  meta = removeAttrs hunspell.meta [ "outputsToInstall" ];
 }
