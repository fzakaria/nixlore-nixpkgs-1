From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fceux: migrate to by-name
Date: Tue, 15 Oct 2024 01:16:28 +0000
Message-ID: <348653.patch.7bb6a0437b19@nixpkgs.nixlore.dev>
In-Reply-To: <348653@nixpkgs.nixlore.dev>
References: <348653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348653/commits/7bb6a0437b19df281da6128d5224ba1f289401ee
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/fceux/default.nix | 53 -------------------
 pkgs/by-name/fc/fceux/package.nix             | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 53 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/applications/emulators/fceux/default.nix
 create mode 100644 pkgs/by-name/fc/fceux/package.nix

diff --git a/pkgs/applications/emulators/fceux/default.nix b/pkgs/applications/emulators/fceux/default.nix
deleted file mode 100644
index 1897e9380497..000000000000
--- a/pkgs/applications/emulators/fceux/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  SDL2,
-  cmake,
-  fetchFromGitHub,
-  lua,
-  minizip,
-  pkg-config,
-  qt5,
-  stdenv,
-  x264,
-}:
-
-let
-  inherit (qt5) wrapQtAppsHook;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "fceux";
-  version = "2.6.6-unstable-2024-01-19";
-
-  src = fetchFromGitHub {
-    owner = "TASEmulators";
-    repo = "fceux";
-    rev = "2fce5ffe745bb89be471e450d9cd6284cd5614d9";
-    hash = "sha256-5uUTw7ZkmBrGuntSQFNAp1Xz69ANmmIxNGd0/enPoW8=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    SDL2
-    lua
-    minizip
-    x264
-  ];
-
-  meta = {
-    homepage = "http://www.fceux.com/";
-    description = "Nintendo Entertainment System (NES) Emulator";
-    changelog = "https://github.com/TASEmulators/blob/fceux/${finalAttrs.src.rev}/changelog.txt";
-    license = with lib.licenses; [ gpl2Plus ];
-    mainProgram = "fceux";
-    maintainers = with lib.maintainers; [
-      AndersonTorres
-      sbruder
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
new file mode 100644
index 000000000000..1897e9380497
--- /dev/null
+++ b/pkgs/by-name/fc/fceux/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  SDL2,
+  cmake,
+  fetchFromGitHub,
+  lua,
+  minizip,
+  pkg-config,
+  qt5,
+  stdenv,
+  x264,
+}:
+
+let
+  inherit (qt5) wrapQtAppsHook;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fceux";
+  version = "2.6.6-unstable-2024-01-19";
+
+  src = fetchFromGitHub {
+    owner = "TASEmulators";
+    repo = "fceux";
+    rev = "2fce5ffe745bb89be471e450d9cd6284cd5614d9";
+    hash = "sha256-5uUTw7ZkmBrGuntSQFNAp1Xz69ANmmIxNGd0/enPoW8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    SDL2
+    lua
+    minizip
+    x264
+  ];
+
+  meta = {
+    homepage = "http://www.fceux.com/";
+    description = "Nintendo Entertainment System (NES) Emulator";
+    changelog = "https://github.com/TASEmulators/blob/fceux/${finalAttrs.src.rev}/changelog.txt";
+    license = with lib.licenses; [ gpl2Plus ];
+    mainProgram = "fceux";
+    maintainers = with lib.maintainers; [
+      AndersonTorres
+      sbruder
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a27557fd9b12..431fe28fece4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2519,8 +2519,6 @@ with pkgs;
     inherit (darwin.apple_sdk_11_0.frameworks) AudioUnit Carbon Cocoa;
   };
 
-  fceux = callPackage ../applications/emulators/fceux { };
-
   firebird-emu = libsForQt5.callPackage ../applications/emulators/firebird-emu { };
 
   flycast = callPackage ../applications/emulators/flycast { };
