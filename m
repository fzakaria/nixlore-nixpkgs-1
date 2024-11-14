From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] libepoxy: add wayland option to enable egl support
Date: Thu, 14 Nov 2024 21:25:51 +0000
Message-ID: <356004.patch.0714ba700756@nixpkgs.nixlore.dev>
In-Reply-To: <356004@nixpkgs.nixlore.dev>
References: <356004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356004/commits/0714ba700756e5c285a53da6a1fb1d26d880f1b8
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the gtk3 package with x11Support disabled and waylandSupport enabled doesn't work.
It passes the x11Support option to libepoxy, which then disables egl support.
Wayland still requires egl support however, causing the build to fail.
---
 pkgs/development/libraries/libepoxy/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libepoxy/default.nix b/pkgs/development/libraries/libepoxy/default.nix
index 129ca04881bb..624cb25f5d3c 100644
--- a/pkgs/development/libraries/libepoxy/default.nix
+++ b/pkgs/development/libraries/libepoxy/default.nix
@@ -12,6 +12,7 @@
   Carbon,
   OpenGL,
   x11Support ? !stdenv.hostPlatform.isDarwin,
+  waylandSupport ? stdenv.hostPlatform.isLinux,
   testers,
 }:
 
@@ -61,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs =
-    lib.optionals (x11Support && !stdenv.hostPlatform.isDarwin) [
+    lib.optionals ((waylandSupport || x11Support) && !stdenv.hostPlatform.isDarwin) [
       libGL
     ]
     ++ lib.optionals x11Support [
@@ -73,14 +74,14 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   mesonFlags = [
-    "-Degl=${if (x11Support && !stdenv.hostPlatform.isDarwin) then "yes" else "no"}"
+    "-Degl=${if ((waylandSupport || x11Support) && !stdenv.hostPlatform.isDarwin) then "yes" else "no"}"
     "-Dglx=${if x11Support then "yes" else "no"}"
     "-Dtests=${lib.boolToString finalAttrs.finalPackage.doCheck}"
     "-Dx11=${lib.boolToString x11Support}"
   ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString (
-    x11Support && !stdenv.hostPlatform.isDarwin
+    (waylandSupport || x11Support) && !stdenv.hostPlatform.isDarwin
   ) ''-DLIBGL_PATH="${lib.getLib libGL}/lib"'';
 
   doCheck = true;
