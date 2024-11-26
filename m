From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jxrlib: 1.1 -> 1.2~git20170615.f752187-5.2
Date: Tue, 26 Nov 2024 17:51:41 +0000
Message-ID: <359356.patch.1d79af7853df@nixpkgs.nixlore.dev>
In-Reply-To: <359356@nixpkgs.nixlore.dev>
References: <359356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359356/commits/1d79af7853dfaa73a12ca5319f38abcde0716885
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use Debian’s source, which contains additional fixes.
---
 pkgs/by-name/jx/jxrlib/package.nix | 40 +++++++++++-------------------
 1 file changed, 14 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/jx/jxrlib/package.nix b/pkgs/by-name/jx/jxrlib/package.nix
index 517746aa9b53..25840b510c49 100644
--- a/pkgs/by-name/jx/jxrlib/package.nix
+++ b/pkgs/by-name/jx/jxrlib/package.nix
@@ -1,34 +1,18 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake }:
+{ lib, stdenv, fetchFromGitLab, cmake, ninja, quilt }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "jxrlib";
-  version = "1.1";
+  version = "1.2~git20170615.f752187-5.2";
 
-  # Use the source from a fork on github because CodePlex does not
-  # deliver an easily downloadable tarball.
-  src = fetchFromGitHub {
-    owner = "4creators";
-    repo = pname;
-    rev = "f7521879862b9085318e814c6157490dd9dbbdb4";
-    sha256 = "0rk3hbh00nw0wgbfbqk1szrlfg3yq7w6ar16napww3nrlm9cj65w";
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "debian-phototools-team";
+    repo = "jxrlib";
+    rev = "56e10e601a962c2e8d178e60e52cd8cf2d50f9c0";
+    hash = "sha256-BX4kLlFk8AfouKE9KDyG1EFFYLFB/HqYQRxFdjAe2J8=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://salsa.debian.org/debian-phototools-team/jxrlib/-/raw/df96f9b9c1fbe9cdc97589c337f8a948bc81c4d0/debian/patches/usecmake.patch";
-      sha256 = "sha256-BpCToLgA5856PZk5mXlwAy3Oh9aYP/2wvu2DXDTqufM=";
-    })
-    (fetchpatch {
-      url = "https://salsa.debian.org/debian-phototools-team/jxrlib/-/raw/6c88037293aff8d5bc8a76ea32b36781c430ede3/debian/patches/bug803743.patch";
-      sha256 = "sha256-omIGa+ZrWjaH/IkBn4jgjufF/HEDKw69anVCX4hw+xQ=";
-    })
-    (fetchpatch {
-      url = "https://salsa.debian.org/debian-phototools-team/jxrlib/-/raw/b23d49062ec6a9b2739c9dade86be525a72fc807/debian/patches/pkg-config.patch";
-      sha256 = "sha256-ZACaXEi+rbKIFBHtSBheyFfqV2HYsKKrT+SmTShyUhg=";
-    })
-  ];
-
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [ cmake ninja quilt ];
 
   strictDeps = true;
 
@@ -36,6 +20,10 @@ stdenv.mkDerivation rec {
     NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
   };
 
+  postPatch = ''
+    QUILT_PATCHES=debian/patches quilt push -a
+  '';
+
   meta = with lib; {
     description = "Implementation of the JPEG XR image codec standard";
     homepage = "https://jxrlib.codeplex.com";
