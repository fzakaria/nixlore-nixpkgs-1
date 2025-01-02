From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dcfldd: fix build with gcc14
Date: Thu, 02 Jan 2025 14:51:11 +0000
Message-ID: <370260.patch.e230ac0a3c81@nixpkgs.nixlore.dev>
In-Reply-To: <370260@nixpkgs.nixlore.dev>
References: <370260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370260/commits/e230ac0a3c81f67632209e1255fc11d6558293f3
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dcfldd/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dc/dcfldd/package.nix b/pkgs/by-name/dc/dcfldd/package.nix
index fff7ad203695..6ad1670898e3 100644
--- a/pkgs/by-name/dc/dcfldd/package.nix
+++ b/pkgs/by-name/dc/dcfldd/package.nix
@@ -4,15 +4,23 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dcfldd";
   version = "1.3.4-1";
 
   src = fetchurl {
-    url = "mirror://sourceforge/dcfldd/dcfldd-${version}.tar.gz";
+    url = "mirror://sourceforge/dcfldd/dcfldd-${finalAttrs.version}.tar.gz";
     sha256 = "1y6mwsvm75f5jzxsjjk0yhf8xnpmz6y8qvcxfandavx59lc3l57m";
   };
 
+  enableParallelBuilding = true;
+
+  # gcc14 is more strict
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=implicit-function-declaration"
+    "-Wno-error=implicit-int"
+  ];
+
   meta = with lib; {
     description = "Enhanced version of GNU dd";
 
@@ -24,4 +32,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ qknight ];
     mainProgram = "dcfldd";
   };
-}
+})
