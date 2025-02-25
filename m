From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libvisual: add pkg-config validation
Date: Tue, 25 Feb 2025 00:43:55 +0000
Message-ID: <384912.patch.b5b947faefc2@nixpkgs.nixlore.dev>
In-Reply-To: <384912@nixpkgs.nixlore.dev>
References: <384912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384912/commits/b5b947faefc29e4127269a65945f2b669bbb7ef9
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvisual/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libvisual/package.nix b/pkgs/by-name/li/libvisual/package.nix
index a16af75bc4bb..703b6d176a71 100644
--- a/pkgs/by-name/li/libvisual/package.nix
+++ b/pkgs/by-name/li/libvisual/package.nix
@@ -6,20 +6,21 @@
   autoconf-archive,
   glib,
   pkg-config,
+  validatePkgConfig,
+  testers,
 }:
-
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libvisual";
   version = "0.4.2";
 
   src = fetchFromGitHub {
     owner = "Libvisual";
     repo = "libvisual";
-    rev = "libvisual-${version}";
+    rev = "libvisual-${finalAttrs.version}";
     hash = "sha256-bDnpQODXB2Z6hezVoh7c6cklp6qpyDzVBAnwZD8Gros=";
   };
 
-  sourceRoot = "${src.name}/libvisual";
+  sourceRoot = "${finalAttrs.src.name}/libvisual";
 
   outputs = [
     "out"
@@ -31,6 +32,7 @@ stdenv.mkDerivation rec {
     autoreconfHook
     autoconf-archive
     pkg-config
+    validatePkgConfig
   ];
   buildInputs = [ glib ];
 
@@ -44,10 +46,13 @@ stdenv.mkDerivation rec {
       "ac_cv_func_realloc_0_nonnull=yes"
     ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Abstraction library for audio visualisations";
     homepage = "http://libvisual.org/";
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux ++ lib.platforms.freebsd;
+    pkgConfigModules = [ "libvisual-0.4" ];
   };
-}
+})
