From: "NewDawn0" <newdawn.v0.0+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] Use
Date: Fri, 13 Dec 2024 17:37:47 +0000
Message-ID: <364975.patch.6817b6a385c3@nixpkgs.nixlore.dev>
In-Reply-To: <364975@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975/commits/6817b6a385c3f6db5b499a6f1b11c4d06e231b61
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ascii-weather/package.nix | 14 +++-----------
 pkgs/by-name/cd/cd-up/package.nix         | 11 ++---------
 2 files changed, 5 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/as/ascii-weather/package.nix b/pkgs/by-name/as/ascii-weather/package.nix
index 2e047b5b45d0..8b32218eee62 100644
--- a/pkgs/by-name/as/ascii-weather/package.nix
+++ b/pkgs/by-name/as/ascii-weather/package.nix
@@ -1,13 +1,11 @@
 {
   fetchFromGitHub,
-  gcc,
-  gnumake,
   lib,
   ncurses,
-  stdenv,
+  gccStdenv,
 }:
-stdenv.mkDerivation {
-  name = "ascii-weather";
+gccStdenv.mkDerivation {
+  pname = "ascii-weather";
   version = "1.0.0";
   src = fetchFromGitHub {
     owner = "NewDawn0";
@@ -15,12 +13,6 @@ stdenv.mkDerivation {
     rev = "70bf111647d064c3fcd0fe672b9fa697f4d060e4";
     hash = "sha256-Dcosx6iEnvFCMrmUS7gSLg8re5zl1BXWX/Nu6hr4Pgw=";
   };
-  buildInputs = [
-    gcc
-    gnumake
-    ncurses
-  ];
-  buildPhase = "make build";
   installPhase = ''
     mkdir -p $out/bin
     cp ascii-weather $out/bin
diff --git a/pkgs/by-name/cd/cd-up/package.nix b/pkgs/by-name/cd/cd-up/package.nix
index 8d601a91952b..62b5ddc59280 100644
--- a/pkgs/by-name/cd/cd-up/package.nix
+++ b/pkgs/by-name/cd/cd-up/package.nix
@@ -1,11 +1,9 @@
 {
   fetchFromGitHub,
-  gcc,
-  gnumake,
   lib,
-  stdenv,
+  gccStdenv,
 }:
-stdenv.mkDerivation {
+gccStdenv.mkDerivation {
   pname = "up-core";
   name = "up";
   version = "1.0.0";
@@ -25,11 +23,6 @@ stdenv.mkDerivation {
   shellHook = ''
     source $out/lib/SOURCE_ME.sh
   '';
-  buildInputs = [
-    gcc
-    gnumake
-  ];
-  buildPhase = "make build";
   meta = {
     description = "A tool to navigate up directories more swiftly";
     longDescription = ''
