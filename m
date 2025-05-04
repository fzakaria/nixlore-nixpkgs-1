From: "redyf" <mateusalvespereira7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] chore: move installation from lib to opt directory
Date: Sun, 04 May 2025 23:25:23 +0000
Message-ID: <404242.patch.bc41e9299104@nixpkgs.nixlore.dev>
In-Reply-To: <404242@nixpkgs.nixlore.dev>
References: <404242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404242/commits/bc41e92991049714cb225445602535a37bd6b2c7
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scalar/package.nix b/pkgs/by-name/sc/scalar/package.nix
index 03176c94d2c1..3dcdc07f0bd0 100644
--- a/pkgs/by-name/sc/scalar/package.nix
+++ b/pkgs/by-name/sc/scalar/package.nix
@@ -35,12 +35,12 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/lib/scalar $out/bin
+    mkdir -p $out/opt/scalar $out/bin
 
-    cp -r opt/Scalar/* $out/lib/scalar/
+    cp -r opt/Scalar/* $out/opt/scalar/
 
     makeWrapper ${electron}/bin/electron $out/bin/scalar \
-    --add-flags "$out/lib/scalar/resources/app.asar --no-startup-window"  # Prevent startup window
+      --add-flags "$out/opt/scalar/resources/app.asar --no-startup-window"  # Prevent startup window
 
     # Install all icons in their specific resolutions
     mkdir -p $out/share/icons/hicolor
