From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: 0-unstable-2024-11-21 -> 0-unstable-2024-12-23
Date: Mon, 23 Dec 2024 21:37:40 +0000
Message-ID: <367747.patch.ecbb380498db@nixpkgs.nixlore.dev>
In-Reply-To: <367747@nixpkgs.nixlore.dev>
References: <367747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367747/commits/ecbb380498db5ee942de29d9b0ffd1d5fa41d6c5
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/ladybird/default.nix    | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
index 1d80cfc82b67..6d82bd788352 100644
--- a/pkgs/applications/networking/browsers/ladybird/default.nix
+++ b/pkgs/applications/networking/browsers/ladybird/default.nix
@@ -15,6 +15,7 @@
 , libpulseaudio
 , libwebp
 , libxcrypt
+, openssl
 , python3
 , qt6Packages
 , woff2
@@ -49,13 +50,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladybird";
-  version = "0-unstable-2024-11-21";
+  version = "0-unstable-2024-12-23";
 
   src = fetchFromGitHub {
     owner = "LadybirdWebBrowser";
     repo = "ladybird";
-    rev = "6dc61f895db424e1ab245a7d4d219c6054a31ce3";
-    hash = "sha256-lEE2cfnQMSBi7+d34dbiuE5lwiGOzW1384/ohC+cf7I=";
+    rev = "d5bbf8dcf803c429afab76610dfba3b1ee23f0ae";
+    hash = "sha256-Kew/MFFCq6sTXt8jfXC78kpQNHAjX8cQyLWO3+MeikU=";
   };
 
   postPatch = ''
@@ -111,10 +112,18 @@ stdenv.mkDerivation (finalAttrs: {
     libjxl
     libwebp
     libxcrypt
+    openssl
     qtbase
     qtmultimedia
     simdutf
-    skia
+    (skia.overrideAttrs (prev: {
+      gnFlags = prev.gnFlags ++ [
+        # https://github.com/LadybirdBrowser/ladybird/commit/af3d46dc06829dad65309306be5ea6fbc6a587ec
+        # https://github.com/LadybirdBrowser/ladybird/commit/4d7b7178f9d50fff97101ea18277ebc9b60e2c7c
+        # Remove when/if this gets upstreamed in skia.
+        "extra_cflags+=[\"-DSKCMS_API=__attribute__((visibility(\\\"default\\\")))\"]"
+      ];
+    }))
     woff2
   ] ++ lib.optional stdenv.hostPlatform.isLinux [
     libpulseaudio.dev
