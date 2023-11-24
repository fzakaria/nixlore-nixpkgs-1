From: =?utf-8?q?Simon_=C5=BDlender?= <pub.git@zlender.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libmcrypt: fix build on darwin
Date: Fri, 24 Nov 2023 09:49:28 +0000
Message-ID: <269600.patch.a9cb4dc2ef1f@nixpkgs.nixlore.dev>
In-Reply-To: <269600@nixpkgs.nixlore.dev>
References: <269600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269600/commits/a9cb4dc2ef1f95598ab77eb5bb84c8a4371c6b40
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libmcrypt/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/libmcrypt/default.nix b/pkgs/development/libraries/libmcrypt/default.nix
index 42164052075e..668389091c01 100644
--- a/pkgs/development/libraries/libmcrypt/default.nix
+++ b/pkgs/development/libraries/libmcrypt/default.nix
@@ -18,6 +18,10 @@ stdenv.mkDerivation rec {
       "ac_cv_func_realloc_0_nonnull=yes"
     ];
 
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration -Wno-implicit-int";
+  };
+
   meta = {
     description = "Replacement for the old crypt() package and crypt(1) command, with extensions";
     homepage = "https://mcrypt.sourceforge.net";
