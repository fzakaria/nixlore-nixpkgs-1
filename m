From: "erkingoksuu" <erkingoksuu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Commit for failing tests:
Date: Thu, 10 Jul 2025 18:39:22 +0000
Message-ID: <424123.patch.586c174e8f19@nixpkgs.nixlore.dev>
In-Reply-To: <424123@nixpkgs.nixlore.dev>
References: <424123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424123/commits/586c174e8f198b08cbe3e927e73be3418bbac4bd
X-GitHub-Login: erkingoksuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Below you can see the fails in the first commit and the solutions I made in this commit.

1) PR/Eval/aarch64-darwin (pull_request_target)
error: attribute 'apple_sdk' missing
solution: change package darwin.apple_sdk to apple-sdk

2) PR/Eval/x86_64-darwin (pull_request_target)
error: attribute 'apple_sdk' missing
solution: change package darwin.apple_sdk to apple-sdk

3) PR/Lint/treefmt (pull_request_target)
error: Cannot build '/nix/store/crfsajcqv9akw68k3sj4i7kjlx5wgh42-treefmt-check.drv'.
solution: run "nix fmt"
---
 .../mc/mcpelauncher-client-qt5/package.nix    | 50 +++++++++----------
 .../mc/mcpelauncher-ui-qt5/package.nix        | 41 +++++++--------
 2 files changed, 46 insertions(+), 45 deletions(-)

diff --git a/pkgs/by-name/mc/mcpelauncher-client-qt5/package.nix b/pkgs/by-name/mc/mcpelauncher-client-qt5/package.nix
index d717340335e5..5be3efae87a4 100644
--- a/pkgs/by-name/mc/mcpelauncher-client-qt5/package.nix
+++ b/pkgs/by-name/mc/mcpelauncher-client-qt5/package.nix
@@ -21,7 +21,7 @@
   zenity,
   xdg-utils,
   sdl3,
-  darwin,
+  apple-sdk,
 }:
 
 clangStdenv.mkDerivation (finalAttrs: {
@@ -86,32 +86,32 @@ clangStdenv.mkDerivation (finalAttrs: {
       qt5.qtwebengine
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.apple_sdk.frameworks.AppKit
-      darwin.apple_sdk.frameworks.Foundation
+      apple-sdk
     ];
 
-  cmakeFlags = [
-    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_NLOHMANN_JSON_EXT" (
-      toString (fetchzip {
-        url = "https://github.com/nlohmann/json/releases/download/v3.7.3/include.zip";
-        hash = "sha256-h8czZ4f5vZqvHkDVQawrQdUeQnWxewu4OONisqlrmmM=";
-        stripRoot = false;
-      })
-    ))
-    (lib.cmakeBool "USE_OWN_CURL" false)
-    (lib.cmakeBool "ENABLE_DEV_PATHS" false)
-    (lib.cmakeFeature "GAMEWINDOW_SYSTEM" "GLFW")
-    (lib.cmakeBool "USE_SDL3_AUDIO" false)
-    (lib.cmakeBool "BUILD_WEBVIEW" withQtWebview)
-    (lib.cmakeBool "XAL_WEBVIEW_USE_CLI" (!withQtWebview))
-    (lib.cmakeBool "XAL_WEBVIEW_USE_QT" withQtWebview)
-    (lib.cmakeBool "ENABLE_QT_ERROR_UI" withQtErrorWindow)
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    (lib.cmakeFeature "OPENSSL_ROOT_DIR" "${openssl}")
-    (lib.cmakeFeature "CMAKE_PREFIX_PATH" "${qt5.qtbase}")
-    (lib.cmakeFeature "CMAKE_FRAMEWORK_PATH" "${darwin.apple_sdk.frameworks.AppKit}/Library/Frameworks:${darwin.apple_sdk.frameworks.Foundation}/Library/Frameworks")
-  ];
+  cmakeFlags =
+    [
+      (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
+      (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_NLOHMANN_JSON_EXT" (
+        toString (fetchzip {
+          url = "https://github.com/nlohmann/json/releases/download/v3.7.3/include.zip";
+          hash = "sha256-h8czZ4f5vZqvHkDVQawrQdUeQnWxewu4OONisqlrmmM=";
+          stripRoot = false;
+        })
+      ))
+      (lib.cmakeBool "USE_OWN_CURL" false)
+      (lib.cmakeBool "ENABLE_DEV_PATHS" false)
+      (lib.cmakeFeature "GAMEWINDOW_SYSTEM" "GLFW")
+      (lib.cmakeBool "USE_SDL3_AUDIO" false)
+      (lib.cmakeBool "BUILD_WEBVIEW" withQtWebview)
+      (lib.cmakeBool "XAL_WEBVIEW_USE_CLI" (!withQtWebview))
+      (lib.cmakeBool "XAL_WEBVIEW_USE_QT" withQtWebview)
+      (lib.cmakeBool "ENABLE_QT_ERROR_UI" withQtErrorWindow)
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      (lib.cmakeFeature "OPENSSL_ROOT_DIR" "${openssl}")
+      (lib.cmakeFeature "CMAKE_PREFIX_PATH" "${qt5.qtbase}")
+    ];
 
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
     NIX_LDFLAGS = "-framework AppKit -framework Foundation";
diff --git a/pkgs/by-name/mc/mcpelauncher-ui-qt5/package.nix b/pkgs/by-name/mc/mcpelauncher-ui-qt5/package.nix
index b574bc077c7d..6a2448bf6a0a 100644
--- a/pkgs/by-name/mc/mcpelauncher-ui-qt5/package.nix
+++ b/pkgs/by-name/mc/mcpelauncher-ui-qt5/package.nix
@@ -11,7 +11,7 @@
   protobuf,
   qt5,
   glfw,
-  darwin,
+  apple-sdk,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,28 +36,29 @@ stdenv.mkDerivation (finalAttrs: {
     qt5.wrapQtAppsHook
   ];
 
-  buildInputs = [
-    zlib
-    libzip
-    curl
-    protobuf
-    qt5.qtbase
-    qt5.qtsvg
-    qt5.qtquickcontrols
-    qt5.qtquickcontrols2
-    qt5.qtdeclarative
-    qt5.qtgraphicaleffects
-    glfw
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    qt5.qtwebengine
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.AppKit
-    darwin.apple_sdk.frameworks.Foundation
-  ];
+  buildInputs =
+    [
+      zlib
+      libzip
+      curl
+      protobuf
+      qt5.qtbase
+      qt5.qtsvg
+      qt5.qtquickcontrols
+      qt5.qtquickcontrols2
+      qt5.qtdeclarative
+      qt5.qtgraphicaleffects
+      glfw
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      qt5.qtwebengine
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk
+    ];
 
   cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     (lib.cmakeFeature "CMAKE_PREFIX_PATH" "${qt5.qtbase}")
-    (lib.cmakeFeature "CMAKE_FRAMEWORK_PATH" "${darwin.apple_sdk.frameworks.AppKit}/Library/Frameworks:${darwin.apple_sdk.frameworks.Foundation}/Library/Frameworks")
     (lib.cmakeBool "BUILD_WEBVIEW" false)
     (lib.cmakeBool "ENABLE_WEBVIEW" false)
     (lib.cmakeBool "USE_WEBENGINE" false)
