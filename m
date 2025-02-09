From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmg: 0.6.7 -> 0.7.5
Date: Sun, 09 Feb 2025 12:12:27 +0000
Message-ID: <380614.patch.5a25bc627026@nixpkgs.nixlore.dev>
In-Reply-To: <380614@nixpkgs.nixlore.dev>
References: <380614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380614/commits/5a25bc6270269c545f0c5dac1f5a189cf67d3e15
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmg/package.nix | 81 +++++++++++++++++----------------
 1 file changed, 42 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/rm/rmg/package.nix b/pkgs/by-name/rm/rmg/package.nix
index ff31b95c13b5..8162925b2ef1 100644
--- a/pkgs/by-name/rm/rmg/package.nix
+++ b/pkgs/by-name/rm/rmg/package.nix
@@ -15,6 +15,7 @@
   pkg-config,
   qt6Packages,
   SDL2,
+  SDL2_net,
   speexdsp,
   vulkan-headers,
   vulkan-loader,
@@ -26,77 +27,79 @@
   withAngrylionRdpPlus ? false,
 }:
 
-let
-  inherit (qt6Packages)
-    qtbase
-    qtsvg
-    qtwayland
-    wrapQtAppsHook
-    ;
-in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rmg";
-  version = "0.6.7";
+  version = "0.7.5";
 
   src = fetchFromGitHub {
     owner = "Rosalie241";
     repo = "RMG";
-    rev = "v${version}";
-    hash = "sha256-4tL8x3Mb48VhzQpubSiETbkyas2+a0RL1SDNsEO7iJk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sjjGFV2Pse1sNWYpmu5+Y0ePB738S7jPOzFCmmeCPXA=";
   };
 
   nativeBuildInputs = [
     cmake
     nasm
     pkg-config
-    wrapQtAppsHook
+    qt6Packages.wrapQtAppsHook
     which
   ];
 
-  buildInputs = [
-    boost
-    discord-rpc
-    freetype
-    hidapi
-    libpng
-    libsamplerate
-    minizip
-    qtbase
-    qtsvg
-    SDL2
-    speexdsp
-    vulkan-headers
-    vulkan-loader
-    xdg-user-dirs
-    zlib
-  ] ++ lib.optional withWayland qtwayland;
+  buildInputs =
+    [
+      boost
+      discord-rpc
+      freetype
+      hidapi
+      libpng
+      libsamplerate
+      minizip
+      SDL2
+      SDL2_net
+      speexdsp
+      vulkan-headers
+      vulkan-loader
+      xdg-user-dirs
+      zlib
+    ]
+    ++ (
+      with qt6Packages;
+      [
+        qtbase
+        qtsvg
+        qtwebsockets
+      ]
+      ++ lib.optional withWayland qtwayland
+    );
 
   cmakeFlags = [
-    "-DPORTABLE_INSTALL=OFF"
+    (lib.cmakeBool "PORTABLE_INSTALL" false)
     # mupen64plus-input-gca is written in Rust, so we can't build it with
     # everything else.
-    "-DNO_RUST=ON"
-    "-DUSE_ANGRYLION=${lib.boolToString withAngrylionRdpPlus}"
+    (lib.cmakeBool "NO_RUST" true)
+    (lib.cmakeBool "USE_ANGRYLION" withAngrylionRdpPlus)
   ];
 
   qtWrapperArgs =
     lib.optionals stdenv.hostPlatform.isLinux [
       "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}"
     ]
-    ++ lib.optional withWayland "--set RMG_WAYLAND 1";
+    ++ lib.optional withWayland "--set RMG_ALLOW_WAYLAND 1";
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/Rosalie241/RMG";
+    changelog = "https://github.com/Rosalie241/RMG/releases/tag/v${finalAttrs.version}";
     description = "Rosalie's Mupen GUI";
     longDescription = ''
       Rosalie's Mupen GUI is a free and open-source mupen64plus front-end
       written in C++. It offers a simple-to-use user interface.
     '';
-    license = if withAngrylionRdpPlus then licenses.unfree else licenses.gpl3Only;
-    platforms = platforms.linux;
+    license = if withAngrylionRdpPlus then lib.licenses.unfree else lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
     mainProgram = "RMG";
-    maintainers = with maintainers; [ slam-bert ];
+    maintainers = with lib.maintainers; [ slam-bert ];
   };
-}
+})
