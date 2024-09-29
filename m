From: "Sakooooo" <78461130+Sakooooo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unnamed-sdvx-clone: init at 0.6.0
Date: Sun, 29 Sep 2024 16:47:37 +0000
Message-ID: <345325.patch.f3b448bfe5b3@nixpkgs.nixlore.dev>
In-Reply-To: <345325@nixpkgs.nixlore.dev>
References: <345325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345325/commits/f3b448bfe5b3d488d3f2efae6696811af6e29735
X-GitHub-Login: Sakooooo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/un/unnamed-sdvx-clone/package.nix | 108 ++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/un/unnamed-sdvx-clone/package.nix

diff --git a/pkgs/by-name/un/unnamed-sdvx-clone/package.nix b/pkgs/by-name/un/unnamed-sdvx-clone/package.nix
new file mode 100644
index 000000000000..b91ab1ea5298
--- /dev/null
+++ b/pkgs/by-name/un/unnamed-sdvx-clone/package.nix
@@ -0,0 +1,108 @@
+{
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  freetype,
+  pkg-config,
+  SDL2,
+  libpng,
+  libjpeg,
+  zlib,
+  libogg,
+  libvorbis,
+  libarchive,
+  iconv,
+  openssl,
+  curl,
+  libcpr,
+  rapidjson,
+  writeShellScriptBin,
+  makeDesktopItem,
+  lib,
+  copyDesktopItems,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "unnamed-sdvx-clone";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "Drewol";
+    repo = "unnamed-sdvx-clone";
+    rev = "refs/tags/v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-wuf7xZztoxzNQJzlJOfH/Dc25/717NevBx7E0RDybho=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    freetype
+    SDL2
+    libpng
+    libjpeg
+    zlib
+    libogg
+    libvorbis
+    libarchive
+    iconv
+    openssl
+    curl
+    libcpr
+    rapidjson
+  ];
+
+  cmakeFlags = [
+    "-DUSE_SYSTEM_CPR=ON"
+    "-DCMAKE_BUILD_TYPE=Release"
+  ];
+
+  # Wrapper script because the things are hardcoded so we just
+  # change the game directory via the built in option uhhhhh
+  wrapperScript = writeShellScriptBin "usc-game-wrapped" ''
+    DATA_PATH="''${XDG_CONFIG_HOME:-$HOME/.local/share}/usc"
+    mkdir -p $DATA_PATH
+
+    cp -r @out@/bin/audio $DATA_PATH
+    cp -r @out@/bin/fonts $DATA_PATH
+    cp -r @out@/bin/skins $DATA_PATH
+    cp -r @out@/bin/LightPlugins $DATA_PATH
+
+    find $DATA_PATH -type d -exec chmod 755 {} +
+    find $DATA_PATH -type f -exec chmod 644 {} +
+
+    @out@/bin/usc-game -gamedir="$DATA_PATH"
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Unnamed SDVX Clone";
+      exec = "usc-game-wrapped";
+      comment = "Unnamed SDVX Clone";
+      desktopName = "Unnamed SDVX Clone";
+      categories = [ "Game" ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    substituteAll $wrapperScript/bin/usc-game-wrapped $out/bin/usc-game-wrapped
+    chmod +x $out/bin/usc-game-wrapped
+    mkdir $out/share
+    cp -r /build/source/bin $out
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A game based on K-Shoot MANIA and Sound Voltex";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sako ];
+    platforms = lib.platforms.linux;
+    mainProgram = "usc-game-wrapped";
+  };
+})
