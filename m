From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=BA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] h2o: add optional mruby support
Date: Thu, 13 Feb 2025 08:56:50 +0000
Message-ID: <381685.patch.2f4ee1e6645e@nixpkgs.nixlore.dev>
In-Reply-To: <381685@nixpkgs.nixlore.dev>
References: <381685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381685/commits/2f4ee1e6645e34dfd8e39121255525e673639551
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 9fbe8b8ca21a..6a6df40b8dd5 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -13,6 +13,9 @@
   libuv,
   wslay,
   zlib,
+  withMruby ? false,
+  bison,
+  ruby,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,12 +36,18 @@ stdenv.mkDerivation (finalAttrs: {
     "lib"
   ];
 
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    makeWrapper
-    ninja
-  ];
+  nativeBuildInputs =
+    [
+      pkg-config
+      cmake
+      makeWrapper
+      ninja
+    ]
+    ++ lib.optionals withMruby [
+      bison
+      ruby
+    ];
+
   buildInputs = [
     brotli
     openssl
@@ -49,6 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
     wslay
   ];
 
+  cmakeFlags = [
+    "-DWITH_MRUBY=${if withMruby then "ON" else "OFF"}"
+  ];
+
   postInstall = ''
     EXES="$(find "$out/share/h2o" -type f -executable)"
     for exe in $EXES; do
