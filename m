From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Sun, 09 Jun 2024 15:36:01 +0000
Message-ID: <318552.patch.da612b0b6da3@nixpkgs.nixlore.dev>
In-Reply-To: <318552@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552/commits/da612b0b6da38730ae0ea4d3603d8b94b379844e
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doomsday-engine_3/package.nix | 80 +++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/do/doomsday-engine_3/package.nix

diff --git a/pkgs/by-name/do/doomsday-engine_3/package.nix b/pkgs/by-name/do/doomsday-engine_3/package.nix
new file mode 100644
index 000000000000..a82634c6116c
--- /dev/null
+++ b/pkgs/by-name/do/doomsday-engine_3/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  cmake,
+  ninja,
+  pkg-config,
+  python3,
+  makeBinaryWrapper,
+
+  SDL2,
+  SDL2_mixer,
+  the-foundation,
+  ncurses,
+  glbinding,
+  assimp,
+  glib,
+  zlib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "doomsday-engine";
+  version = "3.0-unstable-2024-01-23";
+
+  src = fetchFromGitHub {
+    owner = "skyjake";
+    repo = "Doomsday-Engine";
+    rev = "aa09feba6449efe3b426013a71499bf7c310de15";
+    hash = "sha256-ZiVXaAsN8/PsdBgxyw85qxPLkl6xePm+nG2A6V269zU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    python3
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    SDL2
+    SDL2_mixer
+    the-foundation
+    ncurses
+    glbinding
+    assimp
+    glib
+    zlib
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "DE_USE_SYSTEM_ASSIMP" true)
+    (lib.cmakeBool "DE_USE_SYSTEM_GLBINDING" true)
+  ];
+
+  preConfigure = ''
+    # Doomsday builds PK3 files for these games by default - PK3 files are really just ZIP files,
+    # whose contents must have a modification date not earlier than 1980.
+    find doomsday/{apps/client/data,libs/gamekit/libs/{doom,heretic,hexen,doom64}/{defs,data}} \
+      -exec touch -d '1980-01-01T00:00:00Z' {} +
+  '';
+
+  # Doomsday Engine does not like Wayland (will SIGSEGV upon launch)
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram $out/bin/doomsday \
+      --set "SDL_VIDEODRIVER" "x11"
+  '';
+
+  meta = {
+    description = "Doom / Heretic / Hexen port with enhanced graphics (unstable 3.0 branch)";
+    homepage = "https://dengine.net/";
+    license = with lib.licenses; [
+      gpl3 # Applications
+      lgpl3 # Core libraries
+    ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+    platforms = with lib.platforms; unix ++ windows;
+    mainProgram = "doomsday";
+  };
+})
