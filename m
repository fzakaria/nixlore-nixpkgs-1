From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] aldente: use undmg-hdiutil
Date: Sat, 14 Jun 2025 11:30:17 +0000
Message-ID: <416666.patch.b8f8c746b721@nixpkgs.nixlore.dev>
In-Reply-To: <416666@nixpkgs.nixlore.dev>
References: <416666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416666/commits/b8f8c746b7217a8284099af079e777651a5ba0a8
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/aldente/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/al/aldente/package.nix b/pkgs/by-name/al/aldente/package.nix
index f3a63b58a25d..ebffa4503c37 100644
--- a/pkgs/by-name/al/aldente/package.nix
+++ b/pkgs/by-name/al/aldente/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
-  _7zz,
+  undmg-hdiutil,
   nix-update-script,
 }:
 
@@ -18,16 +18,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontBuild = true;
   dontFixup = true;
 
-  # AlDente.dmg is APFS formatted, unpack with 7zz
-  nativeBuildInputs = [ _7zz ];
-
-  sourceRoot = "AlDente.app";
+  # dmg is APFS formatted
+  nativeBuildInputs = [ undmg-hdiutil ];
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/Applications/AlDente.app
-    cp -R . $out/Applications/AlDente.app
+    mkdir -p $out/Applications
+    cp -a AlDente.app $out/Applications
 
     runHook postInstall
   '';
