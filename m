From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xxgdb: fix build failure
Date: Fri, 17 Jan 2025 02:17:11 +0000
Message-ID: <374433.patch.9a903fd7b094@nixpkgs.nixlore.dev>
In-Reply-To: <374433@nixpkgs.nixlore.dev>
References: <374433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374433/commits/9a903fd7b09487d0552457665b94b95ffb1da862
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xx/xxgdb/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xx/xxgdb/package.nix b/pkgs/by-name/xx/xxgdb/package.nix
index 3eac7f58c30e..1942e11a88e2 100644
--- a/pkgs/by-name/xx/xxgdb/package.nix
+++ b/pkgs/by-name/xx/xxgdb/package.nix
@@ -11,12 +11,12 @@
   libXt,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xxgdb";
   version = "1.12";
 
   src = fetchurl {
-    url = "http://deb.debian.org/debian/pool/main/x/xxgdb/xxgdb_${version}.orig.tar.gz";
+    url = "http://deb.debian.org/debian/pool/main/x/xxgdb/xxgdb_${finalAttrs.version}.orig.tar.gz";
     sha256 = "0jwazg99wk2l7r390ggw0yr8xipl07bp0qynni141xss530i6d1a";
   };
 
@@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
     ./xxgdb-pty.patch
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration -Wno-error=implicit-int";
+
   nativeBuildInputs = [
     imake
     gccmakedep
@@ -62,4 +64,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ emilytrau ];
     platforms = platforms.all;
   };
-}
+})
