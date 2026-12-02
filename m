From: "Aaron Davis" <aaron.m.davis@comcast.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lichii: init at 457
Date: Wed, 02 Dec 2026 05:53:07 +0000
Message-ID: <596440.patch.d2554b8b03e3@nixpkgs.nixlore.dev>
In-Reply-To: <596440@nixpkgs.nixlore.dev>
References: <596440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596440/commits/d2554b8b03e3d571040ade3408c9b8795a9e9227
X-GitHub-Login: amdlift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lichii/package.nix | 154 +++++++++++++++++++++++++++++
 1 file changed, 154 insertions(+)
 create mode 100644 pkgs/by-name/li/lichii/package.nix

diff --git a/pkgs/by-name/li/lichii/package.nix b/pkgs/by-name/li/lichii/package.nix
new file mode 100644
index 000000000000..15fd88125f21
--- /dev/null
+++ b/pkgs/by-name/li/lichii/package.nix
@@ -0,0 +1,154 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+
+  autoPatchelfHook,
+  cmake,
+  ninja,
+  pkg-config,
+
+  boost,
+  cpp-jwt,
+  cubeb,
+  enet,
+  ffmpeg,
+  fmt,
+  frozen-containers,
+  gamemode,
+  glslang,
+  httplib,
+  libopus,
+  libusb1,
+  lz4,
+  nlohmann_json,
+  oaknut,
+  openssl,
+  qt6,
+  qt6Packages,
+  sdl3,
+  simpleini,
+  sirit,
+  spirv-headers,
+  tzdb_to_nx,
+  vulkan-headers,
+  vulkan-memory-allocator,
+  vulkan-utility-libraries,
+  xbyak,
+  zlib,
+}:
+
+let
+  xxhash = fetchFromGitHub {
+    owner = "Cyan4973";
+    repo = "xxHash";
+    tag = "v0.8.3";
+    hash = "sha256-h6kohM+NxvQ89R9NEXZcYBG2wPOuB4mcyPfofKrx9wQ=";
+  };
+
+  zstd = fetchFromGitHub {
+    owner = "facebook";
+    repo = "zstd";
+    rev = "33618c89e511637f8a6ef955b3501766d71feb53";
+    hash = "sha256-UP99PUq8N+fmU972Jxim4f9u//T+4hRW+wuTZzWg3uI=";
+  };
+
+  zbic = fetchFromGitHub {
+    owner = "kinnay";
+    repo = "zbic";
+    rev = "11b08f2712264bbed731545085cbd9702096ceb7";
+    hash = "sha256-pHvxa1gkUvQo6mUgmLWtj1kcu01BLdGmttZyb8ZAj/o=";
+  };
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lichii";
+  version = "457";
+
+  src = fetchFromGitHub {
+    owner = "zortos293";
+    repo = "lichii";
+    tag = "build-${finalAttrs.version}";
+    hash = "sha256-g38sD4iqXDbW8xKevLyWxox1yoSdci1qlGK2AH1dK8U=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    cmake
+    glslang
+    ninja
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    boost
+    cpp-jwt
+    cubeb
+    enet
+    ffmpeg
+    fmt
+    frozen-containers
+    gamemode
+    httplib
+    libopus
+    libusb1
+    lz4
+    nlohmann_json
+    openssl
+    qt6.qtbase
+    qt6Packages.quazip
+    sdl3
+    simpleini
+    sirit
+    spirv-headers
+    tzdb_to_nx
+    vulkan-headers
+    vulkan-memory-allocator
+    vulkan-utility-libraries
+    zlib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86 [ xbyak ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch [ oaknut ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "CPMUTIL_FORCE_SYSTEM" true)
+
+    # ReShade is a post-processing shader injector (filters, sharpening, etc.).
+    # Disabled because Reshade only supports Windows.
+    (lib.cmakeBool "ENABLE_RESHADE" false)
+
+    (lib.cmakeFeature "YUZU_TZDB_PATH" "${tzdb_to_nx}")
+
+    (lib.cmakeBool "xxhash_FORCE_BUNDLED" true)
+    (lib.cmakeFeature "xxhash_CUSTOM_DIR" "${xxhash}")
+
+    (lib.cmakeBool "zbic_FORCE_BUNDLED" true)
+    (lib.cmakeFeature "zbic_CUSTOM_DIR" "${zbic}")
+
+    (lib.cmakeFeature "zstd_CUSTOM_DIR" "${zstd}")
+  ];
+
+  env = {
+    NIX_CFLAGS_COMPILE = "-Wno-error=shadow -Wno-error=maybe-uninitialized";
+  };
+
+  runtimeDependencies = [ (lib.getLib gamemode) ];
+
+  postInstall = ''
+    install -Dm644 $src/dist/io.github.zortos293.lichii.desktop \
+    -t $out/share/applications
+  '';
+
+  meta = {
+    description = "VERY experimental Nintendo Switch 2 emulator";
+    homepage = "https://github.com/zortos293/lichii";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ amdlift ];
+    platforms = lib.platforms.linux;
+    mainProgram = "lichii";
+  };
+})
