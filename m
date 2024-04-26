From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mgba: migrate to by-name
Date: Fri, 26 Apr 2024 23:18:38 +0000
Message-ID: <307087.patch.82ffbc8b2d66@nixpkgs.nixlore.dev>
In-Reply-To: <307087@nixpkgs.nixlore.dev>
References: <307087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307087/commits/82ffbc8b2d66369afbb729c6d47a7a63ee23f685
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/mgba/default.nix | 100 -------------------
 pkgs/by-name/mg/mgba/package.nix             | 100 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |   2 -
 3 files changed, 100 insertions(+), 102 deletions(-)
 delete mode 100644 pkgs/applications/emulators/mgba/default.nix
 create mode 100644 pkgs/by-name/mg/mgba/package.nix

diff --git a/pkgs/applications/emulators/mgba/default.nix b/pkgs/applications/emulators/mgba/default.nix
deleted file mode 100644
index 8f23998f01e0..000000000000
--- a/pkgs/applications/emulators/mgba/default.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{
-  lib,
-  SDL2,
-  cmake,
-  fetchFromGitHub,
-  ffmpeg,
-  discord-rpc,
-  libedit,
-  elfutils,
-  libepoxy,
-  libsForQt5,
-  libzip,
-  lua,
-  minizip,
-  pkg-config,
-  stdenv,
-  wrapGAppsHook,
-  enableDiscordRpc ? false,
-}:
-
-let
-    inherit (libsForQt5)
-      qtbase
-      qtmultimedia
-      qttools
-      wrapQtAppsHook;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mgba";
-  version = "0.10.3";
-
-  src = fetchFromGitHub {
-    owner = "mgba-emu";
-    repo = "mgba";
-    rev = finalAttrs.version;
-    hash = "sha256-wSt3kyjRxKBnDOVY10jq4cpv7uIaBUIcsZr6aU7XnMA=";
-  };
-
-  outputs = [ "out" "dev" "doc" "lib" "man" ];
-
-  nativeBuildInputs = [
-    SDL2
-    cmake
-    pkg-config
-    wrapGAppsHook
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    SDL2
-    ffmpeg
-    libedit
-    elfutils
-    libepoxy
-    libzip
-    lua
-    minizip
-    qtbase
-    qtmultimedia
-    qttools
-  ]
-  ++ lib.optionals enableDiscordRpc [ discord-rpc ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "USE_DISCORD_RPC" enableDiscordRpc)
-  ];
-
-  strictDeps = true;
-
-  dontWrapGApps = true;
-
-  preFixup = ''
-    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  meta = {
-    homepage = "https://mgba.io";
-    description = "A modern GBA emulator with a focus on accuracy";
-    longDescription = ''
-      mGBA is a new Game Boy Advance emulator written in C.
-
-      The project started in April 2013 with the goal of being fast enough to
-      run on lower end hardware than other emulators support, without
-      sacrificing accuracy or portability. Even in the initial version, games
-      generally play without problems. It is loosely based on the previous
-      GBA.js emulator, although very little of GBA.js can still be seen in mGBA.
-
-      Other goals include accurate enough emulation to provide a development
-      environment for homebrew software, a good workflow for tool-assist
-      runners, and a modern feature set for emulators that older emulators may
-      not support.
-    '';
-    changelog = "https://raw.githubusercontent.com/mgba-emu/mgba/${finalAttrs.src.rev}/CHANGES";
-    license = with lib.licenses; [ mpl20 ];
-    mainProgram = "mgba";
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.linux;
-    broken = enableDiscordRpc; # Some obscure `ld` error
-  };
-})
diff --git a/pkgs/by-name/mg/mgba/package.nix b/pkgs/by-name/mg/mgba/package.nix
new file mode 100644
index 000000000000..8f23998f01e0
--- /dev/null
+++ b/pkgs/by-name/mg/mgba/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  SDL2,
+  cmake,
+  fetchFromGitHub,
+  ffmpeg,
+  discord-rpc,
+  libedit,
+  elfutils,
+  libepoxy,
+  libsForQt5,
+  libzip,
+  lua,
+  minizip,
+  pkg-config,
+  stdenv,
+  wrapGAppsHook,
+  enableDiscordRpc ? false,
+}:
+
+let
+    inherit (libsForQt5)
+      qtbase
+      qtmultimedia
+      qttools
+      wrapQtAppsHook;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mgba";
+  version = "0.10.3";
+
+  src = fetchFromGitHub {
+    owner = "mgba-emu";
+    repo = "mgba";
+    rev = finalAttrs.version;
+    hash = "sha256-wSt3kyjRxKBnDOVY10jq4cpv7uIaBUIcsZr6aU7XnMA=";
+  };
+
+  outputs = [ "out" "dev" "doc" "lib" "man" ];
+
+  nativeBuildInputs = [
+    SDL2
+    cmake
+    pkg-config
+    wrapGAppsHook
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    SDL2
+    ffmpeg
+    libedit
+    elfutils
+    libepoxy
+    libzip
+    lua
+    minizip
+    qtbase
+    qtmultimedia
+    qttools
+  ]
+  ++ lib.optionals enableDiscordRpc [ discord-rpc ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "USE_DISCORD_RPC" enableDiscordRpc)
+  ];
+
+  strictDeps = true;
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  meta = {
+    homepage = "https://mgba.io";
+    description = "A modern GBA emulator with a focus on accuracy";
+    longDescription = ''
+      mGBA is a new Game Boy Advance emulator written in C.
+
+      The project started in April 2013 with the goal of being fast enough to
+      run on lower end hardware than other emulators support, without
+      sacrificing accuracy or portability. Even in the initial version, games
+      generally play without problems. It is loosely based on the previous
+      GBA.js emulator, although very little of GBA.js can still be seen in mGBA.
+
+      Other goals include accurate enough emulation to provide a development
+      environment for homebrew software, a good workflow for tool-assist
+      runners, and a modern feature set for emulators that older emulators may
+      not support.
+    '';
+    changelog = "https://raw.githubusercontent.com/mgba-emu/mgba/${finalAttrs.src.rev}/CHANGES";
+    license = with lib.licenses; [ mpl20 ];
+    mainProgram = "mgba";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.linux;
+    broken = enableDiscordRpc; # Some obscure `ld` error
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7bc821761088..e0986e7578b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2736,8 +2736,6 @@ with pkgs;
     description = mame.meta.description + " (tools only)";
   } (lib.getOutput "tools" mame);
 
-  mgba = libsForQt5.callPackage ../applications/emulators/mgba { };
-
   mupen64plus = callPackage ../applications/emulators/mupen64plus { };
 
   np2kai = callPackage ../applications/emulators/np2kai { };
