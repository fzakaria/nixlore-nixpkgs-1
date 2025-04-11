From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skyemu: init at 3.0.0
Date: Fri, 11 Apr 2025 13:40:35 +0000
Message-ID: <397942.patch.43e519b0e0f4@nixpkgs.nixlore.dev>
In-Reply-To: <397942@nixpkgs.nixlore.dev>
References: <397942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397942/commits/43e519b0e0f46b7d8f61bf57c4bbb28f9f9a9d70
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skyemu/package.nix | 94 ++++++++++++++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/sk/skyemu/package.nix

diff --git a/pkgs/by-name/sk/skyemu/package.nix b/pkgs/by-name/sk/skyemu/package.nix
new file mode 100644
index 000000000000..ec3243c86d11
--- /dev/null
+++ b/pkgs/by-name/sk/skyemu/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  curl,
+  openssl,
+  SDL2,
+  alsa-lib,
+  libGL,
+  libGLU,
+  libX11,
+  libXi,
+  libXcursor,
+  lua,
+  makeDesktopItem,
+  copyDesktopItems,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "skyemu";
+  version = "3-unstable-2025-02-23";
+
+  src = fetchFromGitHub {
+    owner = "skylersaleh";
+    repo = "SkyEmu";
+    rev = "f8573db83d15791b0cd94c29ceb46bf683963ff0";
+    hash = "sha256-LI4zBKjB48zYYYVZePzefRFrw/zvg17jzh5ZOPHAWok=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    copyDesktopItems
+    ninja
+    pkg-config
+  ];
+
+  buildInputs =
+    [
+      alsa-lib
+      curl
+      libGL
+      libGLU
+      openssl
+      SDL2
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libX11
+      libXi
+      libXcursor
+      lua
+    ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "USE_SYSTEM_CURL" true)
+    (lib.cmakeBool "USE_SYSTEM_OPENSSL" true)
+    (lib.cmakeBool "USE_SYSTEM_SDL2" true)
+    (lib.cmakeBool "ENABLE_RETRO_ACHIEVEMENTS" true)
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set(CMAKE_OSX_ARCHITECTURES' '#set(CMAKE_OSX_ARCHITECTURES'
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "skyemu";
+      exec = "SkyEmu";
+      icon = "skyemu";
+      comment = "GameBoy, GameBoy Color, GameBoy Advance, and DS emulator";
+      desktopName = "SkyEmu";
+      categories = [
+        "Game"
+        "Emulator"
+      ];
+    })
+  ];
+
+  postInstall = ''
+    install -Dm644 $src/src/resources/icons/icon.png $out/share/pixmaps/skyemu.png
+  '';
+
+  meta = {
+    description = "Low level GameBoy, GameBoy Color, Game Boy Advance, and DS emulator";
+    homepage = "https://github.com/skylersaleh/SkyEmu";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ liberodark ];
+    mainProgram = "SkyEmu";
+    platforms = with lib.platforms; unix ++ windows;
+  };
+})
