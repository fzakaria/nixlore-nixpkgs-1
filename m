From: "erkingoksuu" <erkingoksuu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feat: Port mcpelauncher to macOS with Qt5 support
Date: Thu, 10 Jul 2025 18:39:21 +0000
Message-ID: <424123.patch.7410b8dadfc8@nixpkgs.nixlore.dev>
In-Reply-To: <424123@nixpkgs.nixlore.dev>
References: <424123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424123/commits/7410b8dadfc8320b32ab860cfe8ac4443c4a3aae
X-GitHub-Login: erkingoksuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds complete macOS (Apple Silicon/M4) support for mcpelauncher
by creating Qt5-based variants of both client and UI packages.

- Qt6 WebEngine has compilation issues on macOS
- Qt5 has better stability and compatibility on macOS
- Original Qt6 version had persistent QtWebEngine build failures
- Qt5 provides all required QML modules (QtQuick.Dialogs, etc.)

- `mcpelauncher-client-qt5` - Qt5 variant of the client
- `mcpelauncher-ui-qt5` - Qt5 variant of the UI

- Both Qt5 packages inherit version from `mcpelauncher-client-qt5`
- Prevents version mismatch issues between client and UI
- Ensures compatibility across all components

- Added `darwin.apple_sdk.frameworks.AppKit` for native macOS dialogs
- Added `darwin.apple_sdk.frameworks.Foundation` for system integration
- Configured `CMAKE_FRAMEWORK_PATH` for proper framework linking
- Set `NIX_LDFLAGS` and `LDFLAGS` for runtime framework resolution

- Disabled QtWebEngine completely on macOS (`BUILD_WEBVIEW=false`)
- Disabled all webview-related features (`ENABLE_WEBVIEW=false`)
- Added `CMAKE_PREFIX_PATH` for Qt5 discovery
- Configured proper OpenSSL paths for macOS

- `qt5.qtbase` - Core Qt5 functionality
- `qt5.qtsvg` - SVG support
- `qt5.qtquickcontrols` - Essential for QtQuick.Dialogs
- `qt5.qtquickcontrols2` - Modern QML controls
- `qt5.qtdeclarative` - QML engine
- `qt5.qtgraphicaleffects` - QML visual effects

- `qt5.qtwebengine` - Disabled on macOS (build issues)
- All WebEngine-related cmake flags disabled
- Qt6 references completely removed from Qt5 variants

- Added conditional macOS framework linking
- Disabled Qt error window on macOS (`withQtErrorWindow = false`)
- Disabled Qt webview completely (`withQtWebview = false`)
- Added macOS-specific cmake flags and environment variables

- Updated to v1.4.1 with correct source hash
- Updated fetchFromGitHub hash for new version

- Added `qtquickcontrols` to fix "QtQuick.Dialogs not installed" error
- Ensured all required QML modules are available
- Fixed runtime QML module loading issues

- Same framework and build configuration as client
- Proper Qt5 wrapper configuration
- PATH injection for client dependency

✅ Successful compilation on macOS
✅ Binary launches without fatal errors
✅ GUI initialization successful
✅ Version list loading works (1798 entries loaded)
✅ QML engine starts properly
⚠️ Minor deprecation warnings (expected with Qt5)

- Uses clangStdenv for better macOS compatibility
- Hardens disabled for libc_shim compatibility
- Proper cmake configuration for cross-platform builds

- QT_STYLE_OVERRIDE unset to prevent startup issues
- Qt wrapper args properly configured
- Framework paths correctly set for dylib resolution

This implementation provides a fully functional Minecraft Bedrock Edition
launcher on macOS using Qt5, with all WebEngine dependencies removed and
proper native macOS integration through Cocoa frameworks.

Fixes: Linux-only package, Qt6 WebEngine build issues on macOS
Adds: Complete macOS Apple Silicon support, Qt5 stability.

Note: Much of this commit message and some of the code were prepared using LLMs.

In addition, since I received help from the original "mcpelauncher-client" and "mcpelauncher-ui-qt" packages, I added the maintainers of these packages along with myself to the maintainers section.
---
 maintainers/maintainer-list.nix               |   6 +
 .../dont_download_glfw_client.patch           |  25 ++++
 .../mc/mcpelauncher-client-qt5/package.nix    | 137 ++++++++++++++++++
 .../dont_download_glfw_ui.patch               |  24 +++
 .../mc/mcpelauncher-ui-qt5/package.nix        |  89 ++++++++++++
 5 files changed, 281 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcpelauncher-client-qt5/dont_download_glfw_client.patch
 create mode 100644 pkgs/by-name/mc/mcpelauncher-client-qt5/package.nix
 create mode 100644 pkgs/by-name/mc/mcpelauncher-ui-qt5/dont_download_glfw_ui.patch
 create mode 100644 pkgs/by-name/mc/mcpelauncher-ui-qt5/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index dcc8cc3ee524..da5b1bb4317b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7725,6 +7725,12 @@
     github = "ErinvanderVeen";
     githubId = 10973664;
   };
+  erkin = {
+    name = "Erkin Göksu";
+    email = "erkingoksuu@gmail.com";
+    github = "erkingoksuu";
+    githubId = 92168507;
+  };
   ern775 = {
     email = "eren.demir2479090@gmail.com";
     github = "ern775";
diff --git a/pkgs/by-name/mc/mcpelauncher-client-qt5/dont_download_glfw_client.patch b/pkgs/by-name/mc/mcpelauncher-client-qt5/dont_download_glfw_client.patch
new file mode 100644
index 000000000000..45ecd910364f
--- /dev/null
+++ b/pkgs/by-name/mc/mcpelauncher-client-qt5/dont_download_glfw_client.patch
@@ -0,0 +1,25 @@
+diff --git a/ext/glfw.cmake b/ext/glfw.cmake
+index 5487f32..feeb89f 100644
+--- a/ext/glfw.cmake
++++ b/ext/glfw.cmake
+@@ -1,18 +1,2 @@
+-include(FetchContent)
+-
+-set(GLFW_BUILD_DOCS OFF CACHE BOOL "" FORCE)
+-set(GLFW_BUILD_TESTS OFF CACHE BOOL "" FORCE)
+-set(GLFW_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
+-set(GLFW_INSTALL OFF CACHE BOOL "" FORCE)
+-
+-FetchContent_Declare(
+-        glfw3_ext
+-        URL "https://github.com/minecraft-linux/glfw/archive/fce9121962bc0a21c39e2d6f8e08bad30c566c72.zip"
+-)
+-
+-FetchContent_GetProperties(glfw3_ext)
+-if(NOT glfw3_ext_POPULATED)
+-  FetchContent_Populate(glfw3_ext)
+-  add_subdirectory(${glfw3_ext_SOURCE_DIR} ${glfw3_ext_BINARY_DIR})
+-endif()
++find_package(glfw3 REQUIRED)
+ add_library(glfw3 ALIAS glfw)
+\ No newline at end of file
diff --git a/pkgs/by-name/mc/mcpelauncher-client-qt5/package.nix b/pkgs/by-name/mc/mcpelauncher-client-qt5/package.nix
new file mode 100644
index 000000000000..d717340335e5
--- /dev/null
+++ b/pkgs/by-name/mc/mcpelauncher-client-qt5/package.nix
@@ -0,0 +1,137 @@
+{
+  lib,
+  clangStdenv,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  openssl,
+  zlib,
+  libpng,
+  libglvnd,
+  xorg,
+  libevdev,
+  curl,
+  pulseaudio,
+  qt5,
+  glfw,
+  withQtWebview ? false,
+  withQtErrorWindow ? !stdenv.hostPlatform.isDarwin,
+  fetchzip,
+  zenity,
+  xdg-utils,
+  sdl3,
+  darwin,
+}:
+
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "mcpelauncher-client-qt5";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "minecraft-linux";
+    repo = "mcpelauncher-manifest";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-w/FmpQp/IA+FjR1sGmgjMxTPhTgVicEpnmLhLGuwniI=";
+  };
+
+  patches = [ ./dont_download_glfw_client.patch ];
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace mcpelauncher-client/src/jni/main_activity.cpp \
+      --replace-fail /usr/bin/xdg-open ${xdg-utils}/bin/xdg-open \
+      --replace-fail /usr/bin/zenity ${lib.getExe zenity}
+
+    substituteInPlace file-picker/src/file_picker_zenity.cpp \
+      --replace-fail 'EXECUTABLE_NAME = "zenity"' 'EXECUTABLE_NAME = "${lib.getExe zenity}"'
+  '';
+
+  hardeningDisable = [ "fortify" ];
+
+  nativeBuildInputs =
+    [
+      cmake
+      pkg-config
+    ]
+    ++ lib.optionals (withQtWebview || withQtErrorWindow) [
+      qt5.wrapQtAppsHook
+    ];
+
+  buildInputs =
+    [
+      openssl
+      zlib
+      libpng
+      curl
+      glfw
+      sdl3
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libglvnd
+      xorg.libX11
+      xorg.libXi
+      xorg.libXtst
+      libevdev
+      pulseaudio
+    ]
+    ++ lib.optionals (withQtWebview || withQtErrorWindow) [
+      qt5.qtbase
+      qt5.qttools
+    ]
+    ++ lib.optionals ((withQtWebview || withQtErrorWindow) && stdenv.hostPlatform.isLinux) [
+      qt5.qtwayland
+    ]
+    ++ lib.optionals (withQtWebview && stdenv.hostPlatform.isLinux) [
+      qt5.qtwebengine
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.apple_sdk.frameworks.AppKit
+      darwin.apple_sdk.frameworks.Foundation
+    ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_NLOHMANN_JSON_EXT" (
+      toString (fetchzip {
+        url = "https://github.com/nlohmann/json/releases/download/v3.7.3/include.zip";
+        hash = "sha256-h8czZ4f5vZqvHkDVQawrQdUeQnWxewu4OONisqlrmmM=";
+        stripRoot = false;
+      })
+    ))
+    (lib.cmakeBool "USE_OWN_CURL" false)
+    (lib.cmakeBool "ENABLE_DEV_PATHS" false)
+    (lib.cmakeFeature "GAMEWINDOW_SYSTEM" "GLFW")
+    (lib.cmakeBool "USE_SDL3_AUDIO" false)
+    (lib.cmakeBool "BUILD_WEBVIEW" withQtWebview)
+    (lib.cmakeBool "XAL_WEBVIEW_USE_CLI" (!withQtWebview))
+    (lib.cmakeBool "XAL_WEBVIEW_USE_QT" withQtWebview)
+    (lib.cmakeBool "ENABLE_QT_ERROR_UI" withQtErrorWindow)
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "OPENSSL_ROOT_DIR" "${openssl}")
+    (lib.cmakeFeature "CMAKE_PREFIX_PATH" "${qt5.qtbase}")
+    (lib.cmakeFeature "CMAKE_FRAMEWORK_PATH" "${darwin.apple_sdk.frameworks.AppKit}/Library/Frameworks:${darwin.apple_sdk.frameworks.Foundation}/Library/Frameworks")
+  ];
+
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_LDFLAGS = "-framework AppKit -framework Foundation";
+  };
+
+  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export LDFLAGS="$LDFLAGS -framework AppKit -framework Foundation"
+  '';
+
+  meta = {
+    description = "Unofficial Minecraft Bedrock Edition launcher with CLI (Qt5)";
+    homepage = "https://minecraft-linux.github.io";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      aleksana
+      morxemplum
+      phanirithvij
+      erkin
+    ];
+    mainProgram = "mcpelauncher-client";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/mc/mcpelauncher-ui-qt5/dont_download_glfw_ui.patch b/pkgs/by-name/mc/mcpelauncher-ui-qt5/dont_download_glfw_ui.patch
new file mode 100644
index 000000000000..3d28d9b46149
--- /dev/null
+++ b/pkgs/by-name/mc/mcpelauncher-ui-qt5/dont_download_glfw_ui.patch
@@ -0,0 +1,24 @@
+diff -urB mcpelauncher-ui/mcpelauncher-ui-qt/ext/glfw.cmake mcpelauncher-ui-b/mcpelauncher-ui-qt/ext/glfw.cmake
+--- mcpelauncher-ui/mcpelauncher-ui-qt/ext/glfw.cmake	2024-11-28 21:12:36.794926431 -0700
++++ mcpelauncher-ui-b/mcpelauncher-ui-qt/ext/glfw.cmake	2024-12-03 15:04:28.466197081 -0700
+@@ -1,19 +1,2 @@
+-include(FetchContent)
+-
+-set(GLFW_BUILD_DOCS OFF CACHE BOOL "" FORCE)
+-set(GLFW_BUILD_TESTS OFF CACHE BOOL "" FORCE)
+-set(GLFW_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
+-set(GLFW_INSTALL OFF CACHE BOOL "" FORCE)
+-set(GLFW_BUILD_WAYLAND OFF CACHE BOOL "" FORCE)
+-
+-FetchContent_Declare(
+-        glfw3_ext
+-        URL "https://github.com/glfw/glfw/archive/master.zip"
+-)
+-
+-FetchContent_GetProperties(glfw3_ext)
+-if(NOT glfw3_ext_POPULATED)
+-  FetchContent_Populate(glfw3_ext)
+-  add_subdirectory(${glfw3_ext_SOURCE_DIR} ${glfw3_ext_BINARY_DIR})
+-endif()
++find_package(glfw3 REQUIRED)
+ add_library(glfw3 ALIAS glfw)
diff --git a/pkgs/by-name/mc/mcpelauncher-ui-qt5/package.nix b/pkgs/by-name/mc/mcpelauncher-ui-qt5/package.nix
new file mode 100644
index 000000000000..b574bc077c7d
--- /dev/null
+++ b/pkgs/by-name/mc/mcpelauncher-ui-qt5/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  mcpelauncher-client-qt5,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  zlib,
+  libzip,
+  curl,
+  protobuf,
+  qt5,
+  glfw,
+  darwin,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mcpelauncher-ui-qt5";
+  inherit (mcpelauncher-client-qt5) version;
+
+  src = fetchFromGitHub {
+    owner = "minecraft-linux";
+    repo = "mcpelauncher-ui-manifest";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-+cWbuw5DtUASP+GPYygsjq5B4LyM1bfROwmtLQLx/Fw=";
+  };
+
+  patches = [
+    ./dont_download_glfw_ui.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    zlib
+    libzip
+    curl
+    protobuf
+    qt5.qtbase
+    qt5.qtsvg
+    qt5.qtquickcontrols
+    qt5.qtquickcontrols2
+    qt5.qtdeclarative
+    qt5.qtgraphicaleffects
+    glfw
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    qt5.qtwebengine
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.apple_sdk.frameworks.AppKit
+    darwin.apple_sdk.frameworks.Foundation
+  ];
+
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "CMAKE_PREFIX_PATH" "${qt5.qtbase}")
+    (lib.cmakeFeature "CMAKE_FRAMEWORK_PATH" "${darwin.apple_sdk.frameworks.AppKit}/Library/Frameworks:${darwin.apple_sdk.frameworks.Foundation}/Library/Frameworks")
+    (lib.cmakeBool "BUILD_WEBVIEW" false)
+    (lib.cmakeBool "ENABLE_WEBVIEW" false)
+    (lib.cmakeBool "USE_WEBENGINE" false)
+    (lib.cmakeBool "Qt5WebEngineWidgets_FOUND" false)
+  ];
+
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_LDFLAGS = "-framework AppKit -framework Foundation";
+  };
+
+  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export LDFLAGS="$LDFLAGS -framework AppKit -framework Foundation"
+  '';
+
+  # the program refuses to start when QT_STYLE_OVERRIDE is set
+  # https://github.com/minecraft-linux/mcpelauncher-ui-qt/issues/25
+  preFixup = ''
+    qtWrapperArgs+=(
+      --prefix PATH : ${lib.makeBinPath [ mcpelauncher-client-qt5 ]}
+      --unset QT_STYLE_OVERRIDE
+    )
+  '';
+
+  meta = mcpelauncher-client-qt5.meta // {
+    description = "Unofficial Minecraft Bedrock Edition launcher with GUI (Qt5)";
+    mainProgram = "mcpelauncher-ui-qt";
+    platforms = lib.platforms.unix;
+  };
+})
