From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libmcrypt: fix build with gcc14
Date: Tue, 28 Jan 2025 22:27:02 +0000
Message-ID: <377633.patch.f17dcb74dbfe@nixpkgs.nixlore.dev>
In-Reply-To: <377633@nixpkgs.nixlore.dev>
References: <377633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377633/commits/f17dcb74dbfe8fff902d0bf0034720498e58ce2b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cb11cca0f4ecc6f60bd7970637e464c31c1bf437)
---
 pkgs/by-name/li/libmcrypt/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libmcrypt/package.nix b/pkgs/by-name/li/libmcrypt/package.nix
index 372c1cc87d38..8d5118c8643f 100644
--- a/pkgs/by-name/li/libmcrypt/package.nix
+++ b/pkgs/by-name/li/libmcrypt/package.nix
@@ -25,9 +25,10 @@ stdenv.mkDerivation rec {
       "ac_cv_func_realloc_0_nonnull=yes"
     ];
 
-  env = lib.optionalAttrs stdenv.cc.isClang {
-    NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration -Wno-implicit-int";
-  };
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-implicit-function-declaration"
+    "-Wno-implicit-int"
+  ];
 
   meta = {
     description = "Replacement for the old crypt() package and crypt(1) command, with extensions";
