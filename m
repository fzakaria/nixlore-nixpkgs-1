From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] airbuddy: use undmg-hdiutil
Date: Sat, 14 Jun 2025 11:30:15 +0000
Message-ID: <416666.patch.7c79d0cfd1ee@nixpkgs.nixlore.dev>
In-Reply-To: <416666@nixpkgs.nixlore.dev>
References: <416666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416666/commits/7c79d0cfd1ee5251df621f6411f864922fd4678e
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airbuddy/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ai/airbuddy/package.nix b/pkgs/by-name/ai/airbuddy/package.nix
index 9c5a2231869f..db0e5b528eda 100644
--- a/pkgs/by-name/ai/airbuddy/package.nix
+++ b/pkgs/by-name/ai/airbuddy/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
-  _7zz,
+  undmg-hdiutil,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -20,16 +20,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontBuild = true;
   dontFixup = true;
 
-  # AirBuddy.dmg is APFS formatted, unpack with 7zz
-  nativeBuildInputs = [ _7zz ];
-
-  sourceRoot = "AirBuddy.app";
+  # dmg is APFS formatted
+  nativeBuildInputs = [ undmg-hdiutil ];
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/Applications/AirBuddy.app
-    cp -R . $out/Applications/AirBuddy.app
+    mkdir -p $out/Applications
+    cp -a AirBuddy.app $out/Applications
 
     runHook postInstall
   '';
