From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] abcmidi: modernize
Date: Mon, 12 Aug 2024 14:35:49 +0000
Message-ID: <334153.patch.943d75b117f8@nixpkgs.nixlore.dev>
In-Reply-To: <334153@nixpkgs.nixlore.dev>
References: <334153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334153/commits/943d75b117f83ae9167e9e29fe49d1124b1ae6e0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abcmidi/package.nix | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ab/abcmidi/package.nix b/pkgs/by-name/ab/abcmidi/package.nix
index 0637ea5da7f3..680c59f71488 100644
--- a/pkgs/by-name/ab/abcmidi/package.nix
+++ b/pkgs/by-name/ab/abcmidi/package.nix
@@ -1,20 +1,26 @@
-{ lib, stdenv, fetchzip }:
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+}:
 
-stdenv.mkDerivation rec {
-  pname = "abcMIDI";
+stdenv.mkDerivation (finalAttrs: {
+  pname = "abcmidi";
   version = "2024.08.11";
 
-  src = fetchzip {
-    url = "https://ifdo.ca/~seymour/runabc/${pname}-${version}.zip";
+  src = fetchFromGitHub {
+    owner = "sshlien";
+    repo = "abcmidi";
+    rev = "refs/tags/${finalAttrs.version}";
     hash = "sha256-ljRwRSF6Odv99ej8mmMjtf9NE0du7TtAypkw7W9TEYU=";
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://abc.sourceforge.net/abcMIDI/";
     downloadPage = "https://ifdo.ca/~seymour/runabc/top.html";
-    license = licenses.gpl2Plus;
+    license = lib.licenses.gpl2Plus;
     description = "Utilities for converting between abc and MIDI";
-    platforms = platforms.unix;
-    maintainers = [ maintainers.dotlambda ];
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.dotlambda ];
   };
-}
+})
