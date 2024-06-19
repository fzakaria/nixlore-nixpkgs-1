From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] qmplay2: nixfmt-rfc-style
Date: Wed, 19 Jun 2024 15:47:26 +0000
Message-ID: <321056.patch.fb86fc7d25c7@nixpkgs.nixlore.dev>
In-Reply-To: <321056@nixpkgs.nixlore.dev>
References: <321056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321056/commits/fb86fc7d25c76dc3a5460c79a2c370732c821b98
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Can someone explain what happened with buildInputs??)
---
 pkgs/by-name/qm/qmplay2/package.nix | 86 +++++++++++++++--------------
 pkgs/by-name/qm/qmplay2/sources.nix | 27 +++++----
 2 files changed, 58 insertions(+), 55 deletions(-)

diff --git a/pkgs/by-name/qm/qmplay2/package.nix b/pkgs/by-name/qm/qmplay2/package.nix
index 49258cc9bbf0..b1c87c6993f6 100644
--- a/pkgs/by-name/qm/qmplay2/package.nix
+++ b/pkgs/by-name/qm/qmplay2/package.nix
@@ -30,7 +30,10 @@
 let
   sources = callPackage ./sources.nix { };
 in
-assert lib.elem qtVersion [ "5" "6" ];
+assert lib.elem qtVersion [
+  "5"
+  "6"
+];
 stdenv.mkDerivation (finalAttrs: {
   pname = sources.qmplay2.pname + "-qt" + qtVersion;
   inherit (sources.qmplay2) version src;
@@ -42,46 +45,44 @@ stdenv.mkDerivation (finalAttrs: {
     popd
   '';
 
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-  ]
-  ++ lib.optionals (qtVersion == "6") [
-    qt6.wrapQtAppsHook
-  ]
-  ++ lib.optionals (qtVersion == "5") [
-    qt5.wrapQtAppsHook
-  ];
+  nativeBuildInputs =
+    [
+      cmake
+      ninja
+      pkg-config
+    ]
+    ++ lib.optionals (qtVersion == "6") [ qt6.wrapQtAppsHook ]
+    ++ lib.optionals (qtVersion == "5") [ qt5.wrapQtAppsHook ];
 
-  buildInputs = [
-    alsa-lib
-    ffmpeg
-    fribidi
-    game-music-emu
-    libXdmcp
-    libXv
-    libass
-    libcddb
-    libcdio
-    libpulseaudio
-    libsidplayfp
-    libva
-    libxcb
-    taglib
-    vulkan-headers
-    vulkan-tools
-  ]
-  ++ lib.optionals (qtVersion == "6") [
-    qt6.qt5compat
-    qt6.qtbase
-    qt6.qtsvg
-    qt6.qttools
-  ]
-  ++ lib.optionals (qtVersion == "5") [
-    qt5.qtbase
-    qt5.qttools
-  ];
+  buildInputs =
+    [
+      alsa-lib
+      ffmpeg
+      fribidi
+      game-music-emu
+      libXdmcp
+      libXv
+      libass
+      libcddb
+      libcdio
+      libpulseaudio
+      libsidplayfp
+      libva
+      libxcb
+      taglib
+      vulkan-headers
+      vulkan-tools
+    ]
+    ++ lib.optionals (qtVersion == "6") [
+      qt6.qt5compat
+      qt6.qtbase
+      qt6.qtsvg
+      qt6.qttools
+    ]
+    ++ lib.optionals (qtVersion == "5") [
+      qt5.qtbase
+      qt5.qttools
+    ];
 
   strictDeps = true;
 
@@ -106,7 +107,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.lgpl3Plus;
     mainProgram = "qmplay2";
-    maintainers = with lib.maintainers; [ AndersonTorres kashw2 ];
+    maintainers = with lib.maintainers; [
+      AndersonTorres
+      kashw2
+    ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/qm/qmplay2/sources.nix b/pkgs/by-name/qm/qmplay2/sources.nix
index 2eccd42a878a..e3cb9a89f2d6 100644
--- a/pkgs/by-name/qm/qmplay2/sources.nix
+++ b/pkgs/by-name/qm/qmplay2/sources.nix
@@ -1,21 +1,20 @@
-{
-  fetchFromGitHub,
-}:
+{ fetchFromGitHub }:
 
 {
-  qmplay2 = let
-    self = {
-      pname = "qmplay2";
-      version = "24.06.16";
+  qmplay2 =
+    let
+      self = {
+        pname = "qmplay2";
+        version = "24.06.16";
 
-      src = fetchFromGitHub {
-        owner = "zaps166";
-        repo = "QMPlay2";
-        rev = self.version;
-        hash = "sha256-HoFyC/OFmthUYfyo6//+KmBIq06MPb5GmDekJbnsz5o=";
+        src = fetchFromGitHub {
+          owner = "zaps166";
+          repo = "QMPlay2";
+          rev = self.version;
+          hash = "sha256-HoFyC/OFmthUYfyo6//+KmBIq06MPb5GmDekJbnsz5o=";
+        };
       };
-    };
-  in
+    in
     self;
 
   qmvk = {
