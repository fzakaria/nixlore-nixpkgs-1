From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] memorymappingHook: fix for derivations that call gcc/clang as assembler
Date: Thu, 22 Feb 2024 01:21:52 +0000
Message-ID: <290527.patch.09abf837b50b@nixpkgs.nixlore.dev>
In-Reply-To: <290527@nixpkgs.nixlore.dev>
References: <290527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290527/commits/09abf837b50b8b1487d9e746a2edd278d1fd624e
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/memorymapping/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/memorymapping/default.nix b/pkgs/development/libraries/memorymapping/default.nix
index 91af205f0320..10b74d4f5b5b 100644
--- a/pkgs/development/libraries/memorymapping/default.nix
+++ b/pkgs/development/libraries/memorymapping/default.nix
@@ -18,7 +18,10 @@ stdenv.mkDerivation {
 
     $CC -c src/fmemopen.c
     $AR rcs libmemorymapping.a fmemopen.o
-    sed -e '1i#include <stdio.h>' -i src/fmemopen.h
+    sed -i src/fmemopen.h \
+      -e '1i#ifndef __ASSEMBLER__' \
+      -e '1i#include <stdio.h>' \
+      -e '$a#endif'
 
     runHook postBuild
   '';
