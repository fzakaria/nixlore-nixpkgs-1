From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcl: 2.6.14 -> 2.7.0pre34
Date: Fri, 10 Jan 2025 02:17:36 +0000
Message-ID: <372536.patch.8cf2aaa3e18d@nixpkgs.nixlore.dev>
In-Reply-To: <372536@nixpkgs.nixlore.dev>
References: <372536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372536/commits/8cf2aaa3e18d9580338b6d9736ed37b69228b403
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcl/default.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/gcl/default.nix b/pkgs/development/compilers/gcl/default.nix
index 600056072631..d5e586e1e803 100644
--- a/pkgs/development/compilers/gcl/default.nix
+++ b/pkgs/development/compilers/gcl/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchgit,
   mpfr,
   m4,
   binutils,
@@ -26,11 +26,13 @@ assert stdenv.cc.libc != null;
 
 stdenv.mkDerivation rec {
   pname = "gcl";
-  version = "2.6.14";
+  version = "2.7.0pre34";
 
-  src = fetchurl {
-    url = "mirror://gnu/gcl/gcl-${version}.tar.gz";
-    hash = "sha256-CfNBfFEqoXM6Y4gJ06Y6wpDuuUSL6CeV9bZoG9MHNFo=";
+  src = fetchgit {
+    # url = "mirror://gnu/gcl/gcl-${version}.tar.gz";
+    url = "git://git.savannah.gnu.org/gcl.git/";
+    rev = "Version_" + (lib.replaceStrings [ "." ] [ "_" ] version);
+    hash = "sha256-9ftolkgr458yycV0BzCuUQkuDkFMcSdr2LdMgb5NXdc=";
   };
 
   buildInputs = [
@@ -51,6 +53,10 @@ stdenv.mkDerivation rec {
     texinfo
   ];
 
+  strictDeps = true;
+
+  sourceRoot = "gcl/gcl";
+
   configureFlags = [
     "--enable-ansi"
   ];
