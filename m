From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] libmatroska: add pkg-config test
Date: Wed, 12 Jun 2024 04:21:49 +0000
Message-ID: <319214.patch.6d9d1fa6f2e3@nixpkgs.nixlore.dev>
In-Reply-To: <319214@nixpkgs.nixlore.dev>
References: <319214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319214/commits/6d9d1fa6f2e345dd1e1a1cb97cee2cf4eb30fb23
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmatroska/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libmatroska/package.nix b/pkgs/by-name/li/libmatroska/package.nix
index 74e4ca35dc28..0dbd5ccc2eda 100644
--- a/pkgs/by-name/li/libmatroska/package.nix
+++ b/pkgs/by-name/li/libmatroska/package.nix
@@ -5,7 +5,9 @@
   cmake,
   libebml,
   pkg-config,
+  testers,
   validatePkgConfig,
+  libmatroska,
 }:
 
 stdenv.mkDerivation rec {
@@ -34,6 +36,10 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [ "-DBUILD_SHARED_LIBS=YES" ];
 
+  passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules { package = libmatroska; };
+  };
+
   meta = {
     description = "Library to parse Matroska files";
     homepage = "https://matroska.org/";
@@ -41,5 +47,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.lgpl21;
     maintainers = with lib.maintainers; [ getchoo ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "libmatroska" ];
   };
 }
