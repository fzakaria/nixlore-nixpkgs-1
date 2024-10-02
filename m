From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] luaformatter: format
Date: Wed, 02 Oct 2024 04:27:33 +0000
Message-ID: <345839.patch.4c32f4a60bec@nixpkgs.nixlore.dev>
In-Reply-To: <345839@nixpkgs.nixlore.dev>
References: <345839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345839/commits/4c32f4a60bec5e8e9829dd54ba68a58842058619
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/luaformatter/default.nix            | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/luaformatter/default.nix b/pkgs/development/tools/luaformatter/default.nix
index 164bfb403c7c..963d00991bc5 100644
--- a/pkgs/development/tools/luaformatter/default.nix
+++ b/pkgs/development/tools/luaformatter/default.nix
@@ -1,9 +1,17 @@
-{ lib, stdenv, fetchFromGitHub, substituteAll, antlr4_9, libargs, catch2, cmake, yaml-cpp }:
-
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  substituteAll,
+  antlr4_9,
+  libargs,
+  catch2,
+  cmake,
+  yaml-cpp,
+}:
 let
   antlr4 = antlr4_9;
 in
-
 stdenv.mkDerivation rec {
   pname = "luaformatter";
   version = "1.3.6";
@@ -25,7 +33,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ antlr4.runtime.cpp yaml-cpp ];
+  buildInputs = [
+    antlr4.runtime.cpp
+    yaml-cpp
+  ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString (
     stdenv.isDarwin && stdenv.isx86_64
