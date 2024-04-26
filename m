From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] melonDS: migrate to by-name
Date: Fri, 26 Apr 2024 13:31:57 +0000
Message-ID: <306979.patch.c2955d3032f8@nixpkgs.nixlore.dev>
In-Reply-To: <306979@nixpkgs.nixlore.dev>
References: <306979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306979/commits/c2955d3032f88bb63bc0fc3971d49efbd8d2554d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/melonDS/default.nix             | 71 -------------------
 pkgs/by-name/me/melonDS/package.nix           | 71 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 71 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/applications/emulators/melonDS/default.nix
 create mode 100644 pkgs/by-name/me/melonDS/package.nix

diff --git a/pkgs/applications/emulators/melonDS/default.nix b/pkgs/applications/emulators/melonDS/default.nix
deleted file mode 100644
index bb0499f97277..000000000000
--- a/pkgs/applications/emulators/melonDS/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{ lib
-, SDL2
-, cmake
-, extra-cmake-modules
-, fetchFromGitHub
-, libarchive
-, libpcap
-, libsForQt5
-, libslirp
-, libGL
-, pkg-config
-, stdenv
-, wayland
-, zstd
-}:
-
-let
-  inherit (libsForQt5)
-    qtbase
-    qtmultimedia
-    wrapQtAppsHook;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "melonDS";
-  version = "0.9.5-unstable-2024-01-17";
-
-  src = fetchFromGitHub {
-    owner = "melonDS-emu";
-    repo = "melonDS";
-    rev = "7897bd387bfd37615a049eba28d02dc23cfa5194";
-    hash = "sha256-7BrUa8QJnudJkiCtuBdfar+FeeJSrdMGJdhXrPP6uww=";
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
-    extra-cmake-modules
-    libarchive
-    libslirp
-    libGL
-    qtbase
-    qtmultimedia
-    wayland
-    zstd
-  ];
-
-  strictDeps = true;
-
-  qtWrapperArgs = [
-    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libpcap ]}"
-  ];
-
-  meta = {
-    homepage = "https://melonds.kuribo64.net/";
-    description = "Work in progress Nintendo DS emulator";
-    license = with lib.licenses; [ gpl3Plus ];
-    mainProgram = "melonDS";
-    maintainers = with lib.maintainers; [
-      AndersonTorres
-      artemist
-      benley
-      shamilton
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/me/melonDS/package.nix b/pkgs/by-name/me/melonDS/package.nix
new file mode 100644
index 000000000000..bb0499f97277
--- /dev/null
+++ b/pkgs/by-name/me/melonDS/package.nix
@@ -0,0 +1,71 @@
+{ lib
+, SDL2
+, cmake
+, extra-cmake-modules
+, fetchFromGitHub
+, libarchive
+, libpcap
+, libsForQt5
+, libslirp
+, libGL
+, pkg-config
+, stdenv
+, wayland
+, zstd
+}:
+
+let
+  inherit (libsForQt5)
+    qtbase
+    qtmultimedia
+    wrapQtAppsHook;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "melonDS";
+  version = "0.9.5-unstable-2024-01-17";
+
+  src = fetchFromGitHub {
+    owner = "melonDS-emu";
+    repo = "melonDS";
+    rev = "7897bd387bfd37615a049eba28d02dc23cfa5194";
+    hash = "sha256-7BrUa8QJnudJkiCtuBdfar+FeeJSrdMGJdhXrPP6uww=";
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
+    extra-cmake-modules
+    libarchive
+    libslirp
+    libGL
+    qtbase
+    qtmultimedia
+    wayland
+    zstd
+  ];
+
+  strictDeps = true;
+
+  qtWrapperArgs = [
+    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libpcap ]}"
+  ];
+
+  meta = {
+    homepage = "https://melonds.kuribo64.net/";
+    description = "Work in progress Nintendo DS emulator";
+    license = with lib.licenses; [ gpl3Plus ];
+    mainProgram = "melonDS";
+    maintainers = with lib.maintainers; [
+      AndersonTorres
+      artemist
+      benley
+      shamilton
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c855e31dc2cc..7bc821761088 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2736,8 +2736,6 @@ with pkgs;
     description = mame.meta.description + " (tools only)";
   } (lib.getOutput "tools" mame);
 
-  melonDS = libsForQt5.callPackage ../applications/emulators/melonDS { };
-
   mgba = libsForQt5.callPackage ../applications/emulators/mgba { };
 
   mupen64plus = callPackage ../applications/emulators/mupen64plus { };
