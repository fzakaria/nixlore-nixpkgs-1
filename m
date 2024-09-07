From: "efficacy38" <efficacy38@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] upgrade: switch to native build revision, drop wine emulation
Date: Sat, 07 Sep 2024 19:03:30 +0000
Message-ID: <340352.patch.35c0f5d868ec@nixpkgs.nixlore.dev>
In-Reply-To: <340352@nixpkgs.nixlore.dev>
References: <340352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340352/commits/35c0f5d868ecbd592363b868ee7f7af4f906698b
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/winbox/default.nix | 50 +++++++++++++++++------------
 pkgs/top-level/all-packages.nix     |  4 +--
 2 files changed, 30 insertions(+), 24 deletions(-)

diff --git a/pkgs/tools/admin/winbox/default.nix b/pkgs/tools/admin/winbox/default.nix
index da1736889db3..96e62c9a2dd0 100644
--- a/pkgs/tools/admin/winbox/default.nix
+++ b/pkgs/tools/admin/winbox/default.nix
@@ -2,10 +2,16 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  fetchzip,
   copyDesktopItems,
   makeDesktopItem,
-  makeBinaryWrapper,
-  wine,
+  autoPatchelfHook,
+  libGL,
+  libz,
+  freetype,
+  fontconfig,
+  libxkbcommon,
+  xorg,
 }:
 
 let
@@ -18,37 +24,39 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "winbox";
-  version = "3.41";
+  version = "4.0beta4";
 
-  src = fetchurl (
-    if (wine.meta.mainProgram == "wine64") then
-      {
-        url = "https://download.mikrotik.com/routeros/winbox/${finalAttrs.version}/winbox64.exe";
-        hash = "sha256-i8Ps8fNZUmAOyxo4DDjIjp1jwIGjIgT9CU1YgjAHC/Y=";
-      }
-    else
-      {
-        url = "https://download.mikrotik.com/routeros/winbox/${finalAttrs.version}/winbox.exe";
-        hash = "sha256-NypSEC5YKpqldlkSIRFtWVD4xJZcjGcfjnphSg70wmE=";
-      }
-  );
+  src = fetchzip {
+    url = "https://download.mikrotik.com/routeros/winbox/4.0beta4/WinBox_Linux.zip";
+    sha256 = "sha256-AW0k5v60qIaQElypQhRpD0AVigOh2lR5YReT697H4ko=";
+    stripRoot = false;
+  };
 
-  dontUnpack = true;
+  buildInputs = [
+    libGL # libGL.so.1, libEGL.so.1
+    libz # libz.so.1
+    fontconfig
+    freetype # libfreetype.so.6
+    libxkbcommon # libxkbcommon.so.0 libxkbcommon-x11.so.0 libxcb-icccm.so.4 libxcb-image.so.0 libxcb-keysyms.so.1 libxcb-randr.so.0 libxcb-render-util.so.0
+    xorg.xcbutilwm # libxcb-icccm.so.4
+    xorg.xcbutilimage # libxcb-image.so.0
+    xorg.xcbutilkeysyms # libxcb-keysyms.so.1
+    xorg.xcbutilrenderutil # libxcb-render-util.so.0
+  ];
 
   nativeBuildInputs = [
-    makeBinaryWrapper
     copyDesktopItems
+    autoPatchelfHook
   ];
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/{bin,libexec,share/pixmaps}
+    mkdir -p $out/{bin,share/pixmaps}
 
     ln -s "${icon}" "$out/share/pixmaps/winbox.png"
 
-    makeWrapper ${lib.getExe wine} $out/bin/winbox \
-      --add-flags $src
+    cp -v "WinBox" "$out/bin/"
 
     runHook postInstall
   '';
@@ -58,7 +66,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       name = "winbox";
       desktopName = "Winbox";
       comment = "GUI administration for Mikrotik RouterOS";
-      exec = "winbox";
+      exec = "WinBox";
       icon = "winbox";
       categories = [ "Utility" ];
     })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2179b49afa96..86b13bd0b049 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2049,9 +2049,7 @@ with pkgs;
 
   vrrtest = callPackage ../tools/video/vrrtest { };
 
-  winbox = callPackage ../tools/admin/winbox {
-    wine = wineWowPackages.stable;
-  };
+  winbox = callPackage ../tools/admin/winbox { };
 
   wwcd = callPackage ../tools/misc/wwcd { };
 
