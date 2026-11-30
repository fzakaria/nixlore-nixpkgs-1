From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] materialgram: make a copy of telegram-desktop
Date: Mon, 30 Nov 2026 02:27:32 +0000
Message-ID: <595331.patch.4f1de911dbf2@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331/commits/4f1de911dbf27b9a3c2d1febbafc5553f9f7f907
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/materialgram/package.nix   | 111 +++++++------
 pkgs/by-name/ma/materialgram/tg_owt.nix    | 104 ++++++++++++
 pkgs/by-name/ma/materialgram/unwrapped.nix | 180 +++++++++++++++++++++
 3 files changed, 350 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/ma/materialgram/tg_owt.nix
 create mode 100644 pkgs/by-name/ma/materialgram/unwrapped.nix

diff --git a/pkgs/by-name/ma/materialgram/package.nix b/pkgs/by-name/ma/materialgram/package.nix
index 0388376f4f20..2d61be0db86c 100644
--- a/pkgs/by-name/ma/materialgram/package.nix
+++ b/pkgs/by-name/ma/materialgram/package.nix
@@ -1,50 +1,71 @@
 {
   lib,
-  telegram-desktop,
-  fetchFromGitHub,
-  fetchpatch2,
+  stdenv,
+  pname ? "materialgram",
+  unwrapped ? kdePackages.callPackage ./unwrapped.nix { inherit stdenv; },
+  kdePackages,
+  wrapGAppsHook3,
+  geoclue2,
+  glib-networking,
+  webkitgtk_4_1,
   withWebkit ? true,
 }:
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname;
+  inherit (finalAttrs.unwrapped) version meta passthru;
 
-telegram-desktop.override {
-  pname = "materialgram";
-  inherit withWebkit;
-  unwrapped = telegram-desktop.unwrapped.overrideAttrs (
-    finalAttrs: previousAttrs: {
-      pname = "materialgram-unwrapped";
-      version = "7.3.1.1";
-
-      src = fetchFromGitHub {
-        owner = "kukuruzka165";
-        repo = "materialgram";
-        hash = "sha256-7ov8GtHTS8nUADwah8KEg9j88ksZ8Eb6SlZc3z83UaM=";
-        tag = "v${finalAttrs.version}";
-        fetchSubmodules = true;
-      };
-
-      patches = [
-        # Fixed nixpkgs swift build missing runtime library paths
-        (fetchpatch2 {
-          url = "https://github.com/telegramdesktop/tdesktop/commit/e8a7ff26b34bc180c36a1a02b34a6c1d5878c3f5.patch?full_index=1";
-          hash = "sha256-3XPbKeSGqsRZcCNzxRt0weMPtycOQdiZ8yRhIU8lgA0=";
-        })
-      ];
-
-      meta = previousAttrs.meta // {
-        description = "Telegram Desktop fork with material icons and some improvements";
-        longDescription = ''
-          Telegram Desktop fork with Material Design and other improvements,
-          which is based on the Telegram API and the MTProto secure protocol.
-        '';
-        homepage = "https://kukuruzka165.github.io/materialgram/";
-        changelog = "https://github.com/kukuruzka165/materialgram/releases/tag/v${finalAttrs.version}";
-        maintainers = with lib.maintainers; [
-          oluceps
-          aleksana
-          stellessia
-        ];
-        mainProgram = "materialgram";
-      };
-    }
-  );
-}
+  inherit unwrapped;
+
+  nativeBuildInputs = [
+    kdePackages.wrapQtAppsHook
+  ]
+  ++ lib.optionals withWebkit [
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    kdePackages.qtbase
+    kdePackages.qtimageformats
+    kdePackages.qtsvg
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    kdePackages.kimageformats
+    kdePackages.qtwayland
+  ]
+  ++ lib.optionals withWebkit [
+    glib-networking
+  ];
+
+  qtWrapperArgs = lib.optionals (stdenv.hostPlatform.isLinux && withWebkit) [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath [
+      geoclue2
+      webkitgtk_4_1
+    ])
+  ];
+
+  dontUnpack = true;
+  dontWrapGApps = true;
+  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
+
+  installPhase = ''
+    runHook preInstall
+    cp -r "$unwrapped" "$out"
+    runHook postInstall
+  '';
+
+  preFixup = lib.optionalString (stdenv.hostPlatform.isLinux && withWebkit) ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      wrapQtApp "$out/Applications/${finalAttrs.meta.mainProgram}.app/Contents/MacOS/${finalAttrs.meta.mainProgram}"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace $out/share/dbus-1/services/* \
+        --replace-fail "$unwrapped" "$out"
+    '';
+})
diff --git a/pkgs/by-name/ma/materialgram/tg_owt.nix b/pkgs/by-name/ma/materialgram/tg_owt.nix
new file mode 100644
index 000000000000..c1b7fb3d1a6c
--- /dev/null
+++ b/pkgs/by-name/ma/materialgram/tg_owt.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  ninja,
+  python3,
+  libjpeg,
+  openssl,
+  libopus,
+  ffmpeg,
+  openh264,
+  crc32c,
+  libvpx,
+  libx11,
+  libxtst,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxrender,
+  libxrandr,
+  libxi,
+  glib,
+  abseil-cpp,
+  pipewire,
+  libgbm,
+  libdrm,
+  libGL,
+  apple-sdk_15,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "tg_owt";
+  version = "0-unstable-2026-11-11";
+
+  src = fetchFromGitHub {
+    owner = "desktop-app";
+    repo = "tg_owt";
+    rev = "c309069c2e70e2e149d600f72e86c37bb1f8b492";
+    hash = "sha256-uh0H9HVUuS8Lu1KQWgqSXEdcU2Rzs6beByJ14A7nOEg=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace src/modules/desktop_capture/linux/wayland/egl_dmabuf.cc \
+      --replace-fail '"libEGL.so.1"' '"${lib.getLib libGL}/lib/libEGL.so.1"' \
+      --replace-fail '"libGL.so.1"' '"${lib.getLib libGL}/lib/libGL.so.1"' \
+      --replace-fail '"libgbm.so.1"' '"${lib.getLib libgbm}/lib/libgbm.so.1"' \
+      --replace-fail '"libdrm.so.2"' '"${lib.getLib libdrm}/lib/libdrm.so.2"'
+  '';
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    ninja
+    python3
+  ];
+
+  propagatedBuildInputs = [
+    libjpeg
+    openssl
+    libopus
+    ffmpeg
+    openh264
+    crc32c
+    libvpx
+    abseil-cpp
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libx11
+    libxtst
+    libxcomposite
+    libxdamage
+    libxext
+    libxrender
+    libxrandr
+    libxi
+    glib
+    pipewire
+    libgbm
+    libdrm
+    libGL
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk_15
+  ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Fork of Google's webrtc library for telegram-desktop";
+    homepage = "https://github.com/desktop-app/tg_owt";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ oxalica ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/by-name/ma/materialgram/unwrapped.nix b/pkgs/by-name/ma/materialgram/unwrapped.nix
new file mode 100644
index 000000000000..0593162ff31f
--- /dev/null
+++ b/pkgs/by-name/ma/materialgram/unwrapped.nix
@@ -0,0 +1,180 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch2,
+  callPackage,
+  pkg-config,
+  cmake,
+  ninja,
+  python3,
+  qtshadertools,
+  tdlib,
+  tg_owt ? callPackage ./tg_owt.nix { inherit stdenv; },
+  qtbase,
+  qtsvg,
+  qtwayland,
+  kcoreaddons,
+  lz4,
+  xxhash,
+  ffmpeg,
+  protobuf,
+  openal-soft,
+  minizip-ng-compat,
+  range-v3,
+  tl-expected,
+  hunspell,
+  gobject-introspection,
+  rnnoise,
+  microsoft-gsl,
+  boost,
+  ada,
+  pango,
+  tlottie,
+  libfido2,
+  libavif,
+  libheif,
+  libjxl,
+  libicns,
+  wallet-engine,
+  apple-sdk_15,
+  swift,
+  nix-update-script,
+}:
+
+# Main reference:
+# - This package was originally based on the Arch package but all patches are now upstreamed:
+#   https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/telegram-desktop
+# Other references that could be useful:
+# - https://git.alpinelinux.org/aports/tree/testing/telegram-desktop/APKBUILD
+# - https://github.com/void-linux/void-packages/blob/master/srcpkgs/telegram-desktop/template
+
+let
+  wallet-engine' = wallet-engine.overrideAttrs {
+    patches = [
+      (fetchpatch2 {
+        url = "https://github.com/desktop-app/patches/raw/aec474953ff7ee9b6e4cd9b8658288ea86d124f3/wallet-engine.patch";
+        hash = "sha256-uBkMl6P3v8RrLFuEtv6er4LmQB9CwMc8DWBjOJQEkIo=";
+      })
+    ];
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "materialgram-unwrapped";
+  version = "7.3.1.1";
+
+  src = fetchFromGitHub {
+    owner = "kukuruzka165";
+    repo = "materialgram";
+    hash = "sha256-7ov8GtHTS8nUADwah8KEg9j88ksZ8Eb6SlZc3z83UaM=";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    # Fixed nixpkgs swift build missing runtime library paths
+    (fetchpatch2 {
+      url = "https://github.com/telegramdesktop/tdesktop/commit/e8a7ff26b34bc180c36a1a02b34a6c1d5878c3f5.patch?full_index=1";
+      hash = "sha256-3XPbKeSGqsRZcCNzxRt0weMPtycOQdiZ8yRhIU8lgA0=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace Telegram/cmake/telegram_apple_swift_runtime.cmake \
+     --replace-warn 'COMMAND "''${swift_bin_dir}/swift-stdlib-tool"' 'COMMAND true' \
+     --replace-warn 'COMMAND xcrun swift-stdlib-tool'                'COMMAND true'
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    ninja
+    python3
+    qtshadertools
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    gobject-introspection
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    swift
+  ];
+
+  buildInputs = [
+    qtbase
+    qtsvg
+    lz4
+    xxhash
+    ffmpeg
+    openal-soft
+    minizip-ng-compat
+    range-v3
+    tl-expected
+    rnnoise
+    tg_owt
+    microsoft-gsl
+    boost
+    ada
+    libfido2
+    (tdlib.override { tde2eOnly = true; })
+    tlottie
+    wallet-engine'
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    protobuf
+    qtwayland
+    kcoreaddons
+    hunspell
+    pango
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk_15
+    libicns
+    libavif
+    libheif
+    libjxl
+  ];
+
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    # We're allowed to used the API ID of the Snap package:
+    (lib.cmakeFeature "TDESKTOP_API_ID" "611335")
+    (lib.cmakeFeature "TDESKTOP_API_HASH" "d524b414d21f4d37f08684c1df41ac9c")
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "CMAKE_Swift_COMPILER_TARGET" stdenv.hostPlatform.swift.triple)
+  ];
+
+  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r ${finalAttrs.meta.mainProgram}.app $out/Applications
+    ln -sr $out/{Applications/${finalAttrs.meta.mainProgram}.app/Contents/MacOS,bin}
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit tg_owt;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Telegram Desktop fork with material icons and some improvements";
+    longDescription = ''
+      Telegram Desktop fork with Material Design and other improvements,
+      which is based on the Telegram API and the MTProto secure protocol.
+    '';
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    homepage = "https://kukuruzka165.github.io/materialgram/";
+    changelog = "https://github.com/kukuruzka165/materialgram/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [
+      oluceps
+      aleksana
+      stellessia
+    ];
+    mainProgram = "materialgram";
+  };
+})
