From: "Siddhartha Sahu" <dev@sdht.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taglib: 1.13.1 -> 2.0.2
Date: Wed, 13 Mar 2024 16:54:09 +0000
Message-ID: <295648.patch.bfbe371aeabf@nixpkgs.nixlore.dev>
In-Reply-To: <295648@nixpkgs.nixlore.dev>
References: <295648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295648/commits/bfbe371aeabf94f4e85d80117f07a4015fe6abdc
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taglib/package.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ta/taglib/package.nix b/pkgs/by-name/ta/taglib/package.nix
index 684a37f0172f..6842c3ccb1eb 100644
--- a/pkgs/by-name/ta/taglib/package.nix
+++ b/pkgs/by-name/ta/taglib/package.nix
@@ -3,33 +3,31 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  utf8cpp,
   zlib,
   testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "taglib";
-  version = "1.13.1";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "taglib";
     repo = "taglib";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QX0EpHGT36UsgIfRf5iALnwxe0jjLpZvCTbk8vSMFF4=";
+    hash = "sha256-3cJwCo2nUSRYkk8H8dzyg7UswNPhjfhyQ704Fn9yNV8=";
   };
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ zlib ];
-
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-    # Workaround unconditional ${prefix} until upstream is fixed:
-    #   https://github.com/taglib/taglib/issues/1098
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+  buildInputs = [
+    zlib
+    utf8cpp
   ];
 
+  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic)) ];
+
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
   meta = with lib; {
