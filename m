From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] alan_2: unbreak on gcc 14
Date: Sun, 20 Apr 2025 03:18:12 +0000
Message-ID: <400242.patch.1a3bd1ba740b@nixpkgs.nixlore.dev>
In-Reply-To: <400242@nixpkgs.nixlore.dev>
References: <400242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400242/commits/1a3bd1ba740b883999a00c484e225a185e8f160c
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/alan/2.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/alan/2.nix b/pkgs/development/compilers/alan/2.nix
index 5833cc8ea79a..1a566c3c13f7 100644
--- a/pkgs/development/compilers/alan/2.nix
+++ b/pkgs/development/compilers/alan/2.nix
@@ -17,9 +17,15 @@ stdenv.mkDerivation {
 
   makefile = "Makefile.unix";
 
-  # Add a workarounf for -fno-common tollchains like upstream gcc-10.
-  # alan-3 is already fixed, but the backport is nontrivial.
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
+  env.NIX_CFLAGS_COMPILE = toString [
+    # Add a workaround for -fno-common toolchains like upstream gcc-10.
+    # alan-3 is already fixed, but the backport is nontrivial.
+    "-fcommon"
+    # smScSema.c:142:11: error: assignment to 'unsigned char *' from incompatible pointer type 'unsigned char **' [-Wincompatible-pointer-types]
+    "-Wno-error=incompatible-pointer-types"
+    # smScSema.c:183:10: error: implicit declaration of function 'read'; did you mean 'fread'? [-Wimplicit-function-declaration]
+    "-Wno-error=implicit-function-declaration"
+  ];
 
   installPhase = ''
     mkdir -p $out/bin $out/share/alan2
