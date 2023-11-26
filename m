From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tetex: remove override libpng
Date: Sun, 26 Nov 2023 11:09:49 +0000
Message-ID: <270107.patch.16c1bdef1621@nixpkgs.nixlore.dev>
In-Reply-To: <270107@nixpkgs.nixlore.dev>
References: <270107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270107/commits/16c1bdef162104ecff54343d665cd6b60cef211d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/tetex/default.nix | 2 +-
 pkgs/top-level/all-packages.nix              | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/tetex/default.nix b/pkgs/tools/typesetting/tex/tetex/default.nix
index d15386417218..0b9c7564ec13 100644
--- a/pkgs/tools/typesetting/tex/tetex/default.nix
+++ b/pkgs/tools/typesetting/tex/tetex/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, flex, bison, zlib, libpng, ncurses, ed, automake }:
+{ lib, stdenv, fetchurl, flex, bison, zlib, libpng12, libpng ? libpng12, ncurses, ed, automake }:
 
 stdenv.mkDerivation rec {
   pname = "tetex";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44e8876d1977..4f658771ea56 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5440,7 +5440,7 @@ with pkgs;
 
   pplatex = callPackage ../tools/typesetting/tex/pplatex { };
 
-  tetex = callPackage ../tools/typesetting/tex/tetex { libpng = libpng12; };
+  tetex = callPackage ../tools/typesetting/tex/tetex { };
 
   tex-match = callPackage ../tools/typesetting/tex/tex-match { };
 
