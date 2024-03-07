From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] treewide: refactor to use darwin.installBinaryPackage (apparency)
Date: Thu, 07 Mar 2024 05:14:48 +0000
Message-ID: <293961.patch.33d2247d52d0@nixpkgs.nixlore.dev>
In-Reply-To: <293961@nixpkgs.nixlore.dev>
References: <293961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293961/commits/33d2247d52d088ab1fecdbe27b9400c01a5cadf2
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apparency/default.nix | 35 +++++++------------
 pkgs/top-level/all-packages.nix               |  2 --
 pkgs/top-level/darwin-packages.nix            |  2 ++
 3 files changed, 15 insertions(+), 24 deletions(-)

diff --git a/pkgs/os-specific/darwin/apparency/default.nix b/pkgs/os-specific/darwin/apparency/default.nix
index 0bae99c14b37..6061542a6684 100644
--- a/pkgs/os-specific/darwin/apparency/default.nix
+++ b/pkgs/os-specific/darwin/apparency/default.nix
@@ -1,39 +1,30 @@
-{ lib
-, fetchurl
-, stdenv
-, undmg
-}:
+{ lib, fetchurl, darwin }:
 
-stdenv.mkDerivation {
+darwin.installBinaryPackage rec {
   pname = "apparency";
-  version = "1.5.1";
+  version = "1.8.1";
 
   src = fetchurl {
-    url = "https://web.archive.org/web/20230815073821/https://www.mothersruin.com/software/downloads/Apparency.dmg";
-    hash = "sha256-JpaBdlt8kTNFzK/yZVZ+ZFJ3DnPQbogJC7QBmtSVkoQ=";
+    # Use externally archived download URL because
+    # upstream does not provide stable URLs for versioned releases
+    url = "https://web.archive.org/web/20240304101835/https://www.mothersruin.com/software/downloads/Apparency.dmg";
+    hash = "sha256-hxbAtIy7RdhDrsFIvm9CEr04uUTbWi4KmrzJIcU1YVA=";
   };
 
-  nativeBuildInputs = [ undmg ];
+  appName = "Apparency.app";
+  sourceRoot = "Apparency ${version}";
 
-  sourceRoot = "Apparency.app";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/Applications/Apparency.app $out/bin
-    cp -R . $out/Applications/Apparency.app
-    ln -s ../Applications/Apparency.app/Contents/MacOS/appy $out/bin
-
-    runHook postInstall
+  postInstall = ''
+    mkdir -p $out/bin
+    ln -s ../Applications/${appName}/Contents/MacOS/${meta.mainProgram} $out/bin
   '';
 
   meta = {
     description = "The App That Opens Apps";
     homepage = "https://www.mothersruin.com/software/Apparency/";
+    downloadPage = "https://www.mothersruin.com/software/Apparency/get.html";
     license = lib.licenses.unfreeRedistributable;
     maintainers = with lib.maintainers; [ Enzime ];
     mainProgram = "appy";
-    platforms = lib.platforms.darwin;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd0db00df60a..480f53800aaf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27288,8 +27288,6 @@ with pkgs;
     fftw = fftwFloat;
   };
 
-  apparency = callPackage ../os-specific/darwin/apparency { };
-
   arm-trusted-firmware = callPackage ../misc/arm-trusted-firmware { };
   inherit (arm-trusted-firmware)
     buildArmTrustedFirmware
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 5b5321f83cc2..8f7fbb956b7c 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -80,6 +80,8 @@ impure-cmds // appleSourcePackages // chooseLibs // {
     extraBuildInputs = [];
   };
 
+  apparency = callPackage ../os-specific/darwin/apparency { };
+
   bartender = callPackage ../os-specific/darwin/bartender { };
 
   binutils-unwrapped = callPackage ../os-specific/darwin/binutils {
