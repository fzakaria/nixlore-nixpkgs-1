From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] Set platforms for lib25519, libcpucycles and librandombytes
Date: Thu, 13 Jun 2024 17:37:40 +0000
Message-ID: <319618.patch.811a5072973c@nixpkgs.nixlore.dev>
In-Reply-To: <319618@nixpkgs.nixlore.dev>
References: <319618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319618/commits/811a5072973c2b1689d3cc083ee559393fed036b
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lib25519/package.nix     | 40 +++++++++++++++++-------
 pkgs/by-name/li/libcpucycles/package.nix |  6 +---
 2 files changed, 30 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/li/lib25519/package.nix b/pkgs/by-name/li/lib25519/package.nix
index a854bf980f7f..28c8e9e56ff9 100644
--- a/pkgs/by-name/li/lib25519/package.nix
+++ b/pkgs/by-name/li/lib25519/package.nix
@@ -1,10 +1,11 @@
-{ stdenv
-, lib
-, python3
-, openssl
-, fetchzip
-, librandombytes
-, libcpucycles
+{
+  stdenv,
+  lib,
+  python3,
+  openssl,
+  fetchzip,
+  librandombytes,
+  libcpucycles,
 }:
 stdenv.mkDerivation (prev: {
   pname = "lib25519";
@@ -31,11 +32,13 @@ stdenv.mkDerivation (prev: {
   # NOTE: the librandombytes library has required specific CFLAGS defined:
   # https://randombytes.cr.yp.to/librandombytes-20240318/compilers/default.html
   # - `-Qunused-arguments` suppress clang warning
-  env.NIX_CFLAGS_COMPILE = toString
-    (lib.optionals stdenv.cc.isClang [ "-Qunused-arguments" ]);
+  env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.cc.isClang [ "-Qunused-arguments" ]);
 
   nativeBuildInputs = [ python3 ];
-  buildInputs = [ librandombytes libcpucycles ];
+  buildInputs = [
+    librandombytes
+    libcpucycles
+  ];
 
   meta = {
     homepage = "https://randombytes.cr.yp.to/";
@@ -54,6 +57,21 @@ stdenv.mkDerivation (prev: {
       imadnyc
       jleightcap
     ];
-    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+      "armv7a-linux"
+      "aarch64-linux"
+      # Cannot support 32 bit MIPS because options in libcpucycles only supports mips64: https://cpucycles.cr.yp.to/libcpucycles-20240318/cpucycles/options.html
+      "mips64-linux"
+      "mips64el-linux"
+      # powerpc-linux (32 bits) is supported by upstream project but not by nix
+      "powerpc64-linux"
+      "powerpc64le-linux"
+      "riscv32-linux"
+      "riscv64-linux"
+      "s390x-linux"
+      # Upstream package supports sparc, but nix does not
+    ] ++ lib.platforms.darwin; # Work on MacOS X mentioned: https://randombytes.cr.yp.to/download.html
   };
 })
diff --git a/pkgs/by-name/li/libcpucycles/package.nix b/pkgs/by-name/li/libcpucycles/package.nix
index 18f7d1a4f002..8f9d44d9cc75 100644
--- a/pkgs/by-name/li/libcpucycles/package.nix
+++ b/pkgs/by-name/li/libcpucycles/package.nix
@@ -46,10 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
       imadnyc
       jleightcap
     ];
-    # list of architectures it supports, but currentlly untested with nix https://cpucycles.cr.yp.to/libcpucycles-20240318/cpucycles/options.html
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ] ++ lib.platforms.darwin;
+    inherit (librandombytes.meta) platforms;
   };
 })
