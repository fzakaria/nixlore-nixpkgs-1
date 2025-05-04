From: "redyf" <mateusalvespereira7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] refactor: use "scalar" instead of pname on installPhase
Date: Sun, 04 May 2025 23:25:22 +0000
Message-ID: <404242.patch.b92768a825e0@nixpkgs.nixlore.dev>
In-Reply-To: <404242@nixpkgs.nixlore.dev>
References: <404242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404242/commits/b92768a825e08b62d30b16ace38fca9fe2936482
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalar/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/scalar/package.nix b/pkgs/by-name/sc/scalar/package.nix
index 5f4fe47c1ffb..03176c94d2c1 100644
--- a/pkgs/by-name/sc/scalar/package.nix
+++ b/pkgs/by-name/sc/scalar/package.nix
@@ -35,12 +35,12 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/lib/${pname} $out/bin
+    mkdir -p $out/lib/scalar $out/bin
 
-    cp -r opt/Scalar/* $out/lib/${pname}/
+    cp -r opt/Scalar/* $out/lib/scalar/
 
-    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
-    --add-flags "$out/lib/${pname}/resources/app.asar --no-startup-window"  # Prevent startup window
+    makeWrapper ${electron}/bin/electron $out/bin/scalar \
+    --add-flags "$out/lib/scalar/resources/app.asar --no-startup-window"  # Prevent startup window
 
     # Install all icons in their specific resolutions
     mkdir -p $out/share/icons/hicolor
