From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] etterna: format as nixfmt rfc style
Date: Wed, 06 Nov 2024 06:36:28 +0000
Message-ID: <353956.patch.1b86cdc2cde9@nixpkgs.nixlore.dev>
In-Reply-To: <353956@nixpkgs.nixlore.dev>
References: <353956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353956/commits/1b86cdc2cde9f7b416604bca8a5dd23bccdebabd
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etterna/package.nix | 66 +++++++++++++++--------------
 1 file changed, 34 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
index b985e21619a7..46b22407f39f 100644
--- a/pkgs/by-name/et/etterna/package.nix
+++ b/pkgs/by-name/et/etterna/package.nix
@@ -1,24 +1,25 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, writeShellScript
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  writeShellScript,
 
   # dependencies
-, alsa-lib
-, clang
-, cmake
-, curl
-, libGLU
-, libjack2
-, libogg
-, mesa
-, openssl
-, xorg
+  alsa-lib,
+  clang,
+  cmake,
+  curl,
+  libGLU,
+  libjack2,
+  libogg,
+  mesa,
+  openssl,
+  xorg,
 
   # enable crash reporting. makes insecure due to dependency on python2
   # @TODO: fix crashpad; needs depot_tools
-, enableCrashpad ? false
-, python2
+  enableCrashpad ? false,
+  python2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -32,22 +33,23 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-LdJDTO8c7kS8G52b0MRO4oFhZZlcsexwJl1deVz9vf0=";
   };
 
-  nativeBuildInputs = [
-    alsa-lib
-    clang
-    cmake
-    curl
-    libGLU
-    libjack2
-    libogg
-    mesa
-    openssl
-    xorg.libX11
-    xorg.libXext
-    xorg.libXrandr
-  ]
-  # crashpad relies on python2 and depot_tools
-  ++ lib.optionals enableCrashpad [ python2 ];
+  nativeBuildInputs =
+    [
+      alsa-lib
+      clang
+      cmake
+      curl
+      libGLU
+      libjack2
+      libogg
+      mesa
+      openssl
+      xorg.libX11
+      xorg.libXext
+      xorg.libXrandr
+    ]
+    # crashpad relies on python2 and depot_tools
+    ++ lib.optionals enableCrashpad [ python2 ];
 
   installPhase = ''
     runHook preInstall
