From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clapgrep: remove poppler'
Date: Thu, 15 May 2025 17:27:13 +0000
Message-ID: <407406.patch.55feddbd737a@nixpkgs.nixlore.dev>
In-Reply-To: <407406@nixpkgs.nixlore.dev>
References: <407406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407406/commits/55feddbd737ab056e508cc1f1b6645db6432a21b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clapgrep/package.nix | 17 +----------------
 1 file changed, 1 insertion(+), 16 deletions(-)

diff --git a/pkgs/by-name/cl/clapgrep/package.nix b/pkgs/by-name/cl/clapgrep/package.nix
index 18890ee4410f..8b434ead1f65 100644
--- a/pkgs/by-name/cl/clapgrep/package.nix
+++ b/pkgs/by-name/cl/clapgrep/package.nix
@@ -10,7 +10,6 @@
   meson,
   ninja,
   rustc,
-  fetchurl,
   cargo,
   desktop-file-utils,
 
@@ -23,20 +22,6 @@
   nix-update-script,
 }:
 
-let
-  poppler' = poppler.overrideAttrs (oldAttrs: rec {
-    version = "25.01.0";
-
-    src = fetchurl {
-      url = "https://poppler.freedesktop.org/poppler-${version}.tar.xz";
-      hash = "sha256-fu/BIiB7u9cqMDxeB0P0lB6K6GHiTc8FAeGM4dFBQRI=";
-    };
-
-    patches = [ ];
-
-    doCheck = false;
-  });
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clapgrep";
   version = "25.04";
@@ -69,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     libadwaita
     glib
-    poppler'
+    poppler
     gtksourceview5
   ];
 
