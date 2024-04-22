From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] !fixup Address PR feedback part 2
Date: Mon, 22 Apr 2024 08:38:27 +0000
Message-ID: <305952.patch.b9f8e1baf888@nixpkgs.nixlore.dev>
In-Reply-To: <305952@nixpkgs.nixlore.dev>
References: <305952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305952/commits/b9f8e1baf888398fa185330b94f7d5592a8abdd4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mathemagix/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mathemagix/package.nix b/pkgs/by-name/ma/mathemagix/package.nix
index 52a9a7a8cd8b..ba299f639d72 100644
--- a/pkgs/by-name/ma/mathemagix/package.nix
+++ b/pkgs/by-name/ma/mathemagix/package.nix
@@ -22,11 +22,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  nativeBuildInputs = [
+  buildInputs = [
     readline
     ncurses
-    bison
     libtool
+  ];
+
+  nativeBuildInputs = [
+    bison
     gmp
     mpfr
   ];
@@ -35,8 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
     export HOME="$PWD"
   '';
 
-  configureFlags = [ "--prefix=${placeholder "out"}" ];
-
   meta = {
     description = "A free computer algebra and analysis system consisting of a high level language with a compiler and a series of mathematical libraries";
     homepage = "http://www.mathemagix.org/";
