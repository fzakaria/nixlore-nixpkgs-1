From: =?utf-8?q?G=C3=A9za_Ahsendorf?= <gezaahs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cascadia-code: add useVariableFont option
Date: Wed, 19 Mar 2025 07:26:59 +0000
Message-ID: <391207.patch.b96ad59034e8@nixpkgs.nixlore.dev>
In-Reply-To: <391207@nixpkgs.nixlore.dev>
References: <391207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391207/commits/b96ad59034e89b3f1517ff72fd94d01a4b8f4351
X-GitHub-Login: DynamicGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cascadia Code provides variable .tff files. Defaulting to false to avoid altering the package's behavior.
---
 pkgs/by-name/ca/cascadia-code/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/cascadia-code/package.nix b/pkgs/by-name/ca/cascadia-code/package.nix
index 0451f431f1be..6537e3a013be 100644
--- a/pkgs/by-name/ca/cascadia-code/package.nix
+++ b/pkgs/by-name/ca/cascadia-code/package.nix
@@ -2,14 +2,15 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  useVariableFont ? false,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cascadia-code";
   version = "2407.24";
 
   src = fetchzip {
-    url = "https://github.com/microsoft/cascadia-code/releases/download/v${version}/CascadiaCode-${version}.zip";
+    url = "https://github.com/microsoft/cascadia-code/releases/download/v${finalAttrs.version}/CascadiaCode-${finalAttrs.version}.zip";
     stripRoot = false;
     hash = "sha256-bCQzGCvjSQ1TXFVC3w9VPXNtjM4h7lRvljVjX/w1TJ4=";
   };
@@ -17,8 +18,17 @@ stdenvNoCC.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    install -Dm644 otf/static/*.otf -t $out/share/fonts/opentype
-    install -Dm644 ttf/static/*.ttf -t $out/share/fonts/truetype
+    ${
+      if useVariableFont then
+        ''
+          install -Dm644 ttf/*.ttf -t $out/share/fonts/truetype
+        ''
+      else
+        ''
+          install -Dm644 otf/static/*.otf -t $out/share/fonts/opentype
+          install -Dm644 ttf/static/*.ttf -t $out/share/fonts/truetype
+        ''
+    }
 
     runHook postInstall
   '';
@@ -31,4 +41,4 @@ stdenvNoCC.mkDerivation rec {
     maintainers = with maintainers; [ ryanccn ];
     platforms = platforms.all;
   };
-}
+})
