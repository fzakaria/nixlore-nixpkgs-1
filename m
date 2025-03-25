From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] catppuccin-sddm-corners: 0-unstable-2024-05-07 -> 0-unstable-2025-03-25
Date: Tue, 25 Mar 2025 14:44:26 +0000
Message-ID: <393099.patch.2aacebcef3a7@nixpkgs.nixlore.dev>
In-Reply-To: <393099@nixpkgs.nixlore.dev>
References: <393099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393099/commits/2aacebcef3a7340793d298621acb1ac942c0da06
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/catppuccin-sddm-corners/package.nix    | 22 +++++++------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-sddm-corners/package.nix b/pkgs/by-name/ca/catppuccin-sddm-corners/package.nix
index 1665eeffc02e..826b9b8c9d20 100644
--- a/pkgs/by-name/ca/catppuccin-sddm-corners/package.nix
+++ b/pkgs/by-name/ca/catppuccin-sddm-corners/package.nix
@@ -2,38 +2,32 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  libsForQt5,
   unstableGitUpdater,
+  qt6,
 }:
 
 stdenvNoCC.mkDerivation {
   pname = "catppuccin-sddm-corners";
-  version = "0-unstable-2024-05-07";
+  version = "0-unstable-2025-03-25";
 
   src = fetchFromGitHub {
     owner = "khaneliman";
     repo = "catppuccin-sddm-corners";
-    rev = "aca5af5ce0c9dff56e947938697dec40ea101e3e";
-    hash = "sha256-xtcNcjNQSG7SwlNw/EkAU93wFaku+cE1/r6c8c4FrBg=";
+    rev = "10831dea7298bd1c3262a7f48417b5af1b92ed99";
+    hash = "sha256-nQImL5eDMENNDCXEqgrL2eszWXtBpbVlzjMxNdpxZlQ=";
   };
 
   dontConfigure = true;
   dontBuild = true;
   dontWrapQtApps = true;
 
-  propagatedBuildInputs = with libsForQt5.qt5; [
-    qtgraphicaleffects
-    qtquickcontrols2
+  propagatedUserEnvPkgs = with qt6; [
+    qt5compat
+    qtwayland
+    qtquick3d
     qtsvg
   ];
 
-  postFixup = ''
-    mkdir -p $out/nix-support
-    echo ${libsForQt5.qt5.qtgraphicaleffects}  >> $out/nix-support/propagated-user-env-packages
-    echo ${libsForQt5.qt5.qtquickcontrols2}  >> $out/nix-support/propagated-user-env-packages
-    echo ${libsForQt5.qt5.qtsvg}  >> $out/nix-support/propagated-user-env-packages
-  '';
-
   installPhase = ''
     runHook preInstall
 
