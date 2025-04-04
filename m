From: "Tanya" <tanyaarora1866@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubpm: 1.10.0 -> 1.12.0
Date: Fri, 04 Apr 2025 09:45:37 +0000
Message-ID: <395973.patch.e8b5367aa9b0@nixpkgs.nixlore.dev>
In-Reply-To: <395973@nixpkgs.nixlore.dev>
References: <395973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395973/commits/e8b5367aa9b0d961850f5c141d7f1370b92f21ea
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ubpm/default.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/misc/ubpm/default.nix b/pkgs/applications/misc/ubpm/default.nix
index 013d31b9d57f..1c0f98e9582e 100644
--- a/pkgs/applications/misc/ubpm/default.nix
+++ b/pkgs/applications/misc/ubpm/default.nix
@@ -10,28 +10,22 @@
   qtcharts,
   wrapQtAppsHook,
   fetchpatch,
+  udev,
+  pkg-config,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ubpm";
-  version = "1.10.0";
+  version = "1.12.0";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "LazyT";
     repo = "ubpm";
     rev = finalAttrs.version;
-    hash = "sha256-BUUn1WyLT7nm4I+2SpO1ZtIf8isGDy8Za15SiO7sXL8=";
+    hash = "sha256-XymrRkN7dBc0174D3wigRj682kI4SQNy+d7TCuGcRbE=";
   };
 
-  patches = [
-    # fixes qmake for nix
-    (fetchpatch {
-      url = "https://codeberg.org/LazyT/ubpm/commit/f18841d6473cab9aa2a9d4c02392b8e103245ef6.diff";
-      hash = "sha256-lgXWu8PUUCt66btj6hVgOFXz3U1BJM3ataSo1MpHkfU=";
-    })
-  ];
-
   preConfigure = ''
     cd ./sources/
   '';
@@ -44,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     qmake
     qttools
     wrapQtAppsHook
+    pkg-config
   ];
 
   # *.so plugins are being wrapped automatically which breaks them
@@ -54,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     qtserialport
     qtconnectivity
     qtcharts
+    udev
   ];
 
   meta = with lib; {
