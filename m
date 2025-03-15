From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] hunspell: format with nixfmt
Date: Sat, 15 Mar 2025 22:52:50 +0000
Message-ID: <390242.patch.c8de2098dc48@nixpkgs.nixlore.dev>
In-Reply-To: <390242@nixpkgs.nixlore.dev>
References: <390242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390242/commits/c8de2098dc48751173294f75de41dbbcf78e170e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 954c3f9ad172aa675bbfef41df5d1c1df8e9dcd1)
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
