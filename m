From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gossip: format
Date: Wed, 11 Sep 2024 11:11:04 +0000
Message-ID: <341182.patch.fa7001de6db2@nixpkgs.nixlore.dev>
In-Reply-To: <341182@nixpkgs.nixlore.dev>
References: <341182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341182/commits/fa7001de6db29f6bf60094db30cb2dde47bf1745
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gossip/package.nix | 115 +++++++++++++++++------------
 1 file changed, 67 insertions(+), 48 deletions(-)

diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
index 9144634d6358..f6c4927316d9 100644
--- a/pkgs/by-name/go/gossip/package.nix
+++ b/pkgs/by-name/go/gossip/package.nix
@@ -1,20 +1,21 @@
-{ cmake
-, darwin
-, fetchFromGitHub
-, ffmpeg
-, fontconfig
-, git
-, lib
-, libGL
-, libxkbcommon
-, makeDesktopItem
-, openssl
-, pkg-config
-, rustPlatform
-, stdenv
-, wayland
-, wayland-scanner
-, xorg
+{
+  cmake,
+  darwin,
+  fetchFromGitHub,
+  ffmpeg,
+  fontconfig,
+  git,
+  lib,
+  libGL,
+  libxkbcommon,
+  makeDesktopItem,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+  wayland,
+  wayland-scanner,
+  xorg,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -48,37 +49,45 @@ rustPlatform.buildRustPackage rec {
   RUSTFLAGS = "--cfg tokio_unstable";
 
   # Some users might want to add "rustls-tls(-native)" for Rust TLS instead of OpenSSL.
-  buildFeatures = [ "video-ffmpeg" "lang-cjk" ];
-
-  nativeBuildInputs = [
-    cmake
-    git
-    pkg-config
-    rustPlatform.bindgenHook
-  ] ++ lib.optionals stdenv.isLinux [
-    wayland-scanner
+  buildFeatures = [
+    "video-ffmpeg"
+    "lang-cjk"
   ];
 
-  buildInputs = [
-    ffmpeg
-    fontconfig
-    libGL
-    libxkbcommon
-    openssl
-  ] ++ lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk.frameworks.AppKit
-    darwin.apple_sdk.frameworks.Cocoa
-    darwin.apple_sdk.frameworks.CoreGraphics
-    darwin.apple_sdk.frameworks.Foundation
-    darwin.apple_sdk.frameworks.ForceFeedback
-    darwin.apple_sdk.frameworks.AVFoundation
-  ] ++ lib.optionals stdenv.isLinux [
-    wayland
-    xorg.libX11
-    xorg.libXcursor
-    xorg.libXi
-    xorg.libXrandr
-  ];
+  nativeBuildInputs =
+    [
+      cmake
+      git
+      pkg-config
+      rustPlatform.bindgenHook
+    ]
+    ++ lib.optionals stdenv.isLinux [
+      wayland-scanner
+    ];
+
+  buildInputs =
+    [
+      ffmpeg
+      fontconfig
+      libGL
+      libxkbcommon
+      openssl
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      darwin.apple_sdk.frameworks.AppKit
+      darwin.apple_sdk.frameworks.Cocoa
+      darwin.apple_sdk.frameworks.CoreGraphics
+      darwin.apple_sdk.frameworks.Foundation
+      darwin.apple_sdk.frameworks.ForceFeedback
+      darwin.apple_sdk.frameworks.AVFoundation
+    ]
+    ++ lib.optionals stdenv.isLinux [
+      wayland
+      xorg.libX11
+      xorg.libXcursor
+      xorg.libXi
+      xorg.libXrandr
+    ];
 
   # Tests rely on local files, so disable them. (I'm too lazy to patch it.)
   doCheck = false;
@@ -92,7 +101,13 @@ rustPlatform.buildRustPackage rec {
 
   postFixup = lib.optionalString (!stdenv.isDarwin) ''
     patchelf $out/bin/gossip \
-      --add-rpath ${lib.makeLibraryPath [ libGL libxkbcommon wayland ]}
+      --add-rpath ${
+        lib.makeLibraryPath [
+          libGL
+          libxkbcommon
+          wayland
+        ]
+      }
   '';
 
   desktopItems = [
@@ -102,7 +117,11 @@ rustPlatform.buildRustPackage rec {
       icon = "gossip";
       comment = meta.description;
       desktopName = "Gossip";
-      categories = [ "Chat" "Network" "InstantMessaging" ];
+      categories = [
+        "Chat"
+        "Network"
+        "InstantMessaging"
+      ];
       startupWMClass = "gossip";
     })
   ];
