From: "Steve Purcell" <steve@sanityinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libdevil: fix compilation on Darwin with clang
Date: Mon, 06 May 2024 17:28:08 +0000
Message-ID: <309606.patch.d19362526fb2@nixpkgs.nixlore.dev>
In-Reply-To: <309606@nixpkgs.nixlore.dev>
References: <309606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309606/commits/d19362526fb242b835336691f24950609b769e50
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compilation fails now that the default C++ standard is 17, because the
(rather old) upstream code uses the "register" keyword.

./../src-IL/include/il_manip.h:63:2: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
        register int m =   i        & 0x007fffff;
        ^~~~~~~~~

We could selectively set -std=c++14, but it also seems sufficient to
suppress the warning, so this commit chooses that option.
---
 pkgs/development/libraries/libdevil/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libdevil/default.nix b/pkgs/development/libraries/libdevil/default.nix
index 36bd2f9ef12f..c5c1686ac74e 100644
--- a/pkgs/development/libraries/libdevil/default.nix
+++ b/pkgs/development/libraries/libdevil/default.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [ "--enable-ILU" "--enable-ILUT" ];
 
+  CXXFLAGS = lib.optionalString stdenv.isDarwin "-Wno-register";
+
   preConfigure = ''
     sed -i 's, -std=gnu99,,g' configure
     sed -i 's,malloc.h,stdlib.h,g' src-ILU/ilur/ilur.c
