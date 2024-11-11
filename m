From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mar1d: fix build
Date: Mon, 11 Nov 2024 04:23:47 +0000
Message-ID: <355125.patch.49fb875eeec0@nixpkgs.nixlore.dev>
In-Reply-To: <355125@nixpkgs.nixlore.dev>
References: <355125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355125/commits/49fb875eeec0c603d30b20da61c4437e0db92ca5
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mar1d/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/mar1d/package.nix b/pkgs/by-name/ma/mar1d/package.nix
index cc9b09b8932b..60e4d5ad3552 100644
--- a/pkgs/by-name/ma/mar1d/package.nix
+++ b/pkgs/by-name/ma/mar1d/package.nix
@@ -12,7 +12,7 @@
   fetchpatch,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs:{
   pname = "MAR1D";
   version = "unstable-2023-02-02";
 
@@ -23,6 +23,12 @@ stdenv.mkDerivation rec {
     owner = "Radvendii";
   };
 
+  env = {
+    NIXPKGS_CFLAGS_COMPILE = toString [
+      "-Wno-error=array-parameter"
+    ];
+  };
+
   nativeBuildInputs = [
     meson
     ninja
@@ -45,7 +51,7 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  meta = with lib; {
+  meta = {
     description = "First person Super Mario Bros";
     mainProgram = "MAR1D";
     longDescription = ''
@@ -55,8 +61,8 @@ stdenv.mkDerivation rec {
       You must view the world as mario does, as a one dimensional line.
     '';
     homepage = "https://mar1d.com";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ taeer ];
-    platforms = platforms.unix;
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ taeer ];
+    platforms = lib.platforms.unix;
   };
-}
+})
