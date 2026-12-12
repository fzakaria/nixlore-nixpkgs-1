From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] shipments: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:45:45 +0000
Message-ID: <601197.patch.57cf7b44cd45@nixpkgs.nixlore.dev>
In-Reply-To: <601197@nixpkgs.nixlore.dev>
References: <601197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601197/commits/57cf7b44cd4567055806f56c0e3b0c11348cb761
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shipments/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sh/shipments/package.nix b/pkgs/by-name/sh/shipments/package.nix
index e8c73b77bf9f..8e7c567fc22d 100644
--- a/pkgs/by-name/sh/shipments/package.nix
+++ b/pkgs/by-name/sh/shipments/package.nix
@@ -13,6 +13,14 @@
   wrapGAppsHook3,
 }:
 
+let
+  pythonEnv = python3.withPackages (
+    ps: with ps; [
+      pygobject3
+      requests
+    ]
+  );
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "shipments";
   version = "0.3.0";
@@ -24,11 +32,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8wX1s5mPCdMINIQP4m5q5StKqxY6CGBBxIxyQAvU7Pc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     desktop-file-utils
     meson
     ninja
     pkg-config
+    pythonEnv # Shebang of shipments from python.find_installation
     wrapGAppsHook3
     gobject-introspection
   ];
@@ -36,12 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk3
     libhandy
-    (python3.withPackages (
-      ps: with ps; [
-        pygobject3
-        requests
-      ]
-    ))
+    pythonEnv
   ];
 
   meta = {
