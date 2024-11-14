From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] libepoxy: format
Date: Thu, 14 Nov 2024 21:25:50 +0000
Message-ID: <356004.patch.387194769d46@nixpkgs.nixlore.dev>
In-Reply-To: <356004@nixpkgs.nixlore.dev>
References: <356004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356004/commits/387194769d467628eb33df2b0782169842732a55
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libepoxy/default.nix            | 110 ++++++++++--------
 1 file changed, 64 insertions(+), 46 deletions(-)

diff --git a/pkgs/development/libraries/libepoxy/default.nix b/pkgs/development/libraries/libepoxy/default.nix
index 5ff8055cedee..129ca04881bb 100644
--- a/pkgs/development/libraries/libepoxy/default.nix
+++ b/pkgs/development/libraries/libepoxy/default.nix
@@ -1,61 +1,77 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, meson
-, ninja
-, pkg-config
-, utilmacros
-, python3
-, libGL
-, libX11
-, Carbon
-, OpenGL
-, x11Support ? !stdenv.hostPlatform.isDarwin
-, testers
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  utilmacros,
+  python3,
+  libGL,
+  libX11,
+  Carbon,
+  OpenGL,
+  x11Support ? !stdenv.hostPlatform.isDarwin,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libepoxy";
   version = "1.5.10";
 
-  src = with finalAttrs; fetchFromGitHub {
-    owner = "anholt";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-gZiyPOW2PeTMILcPiUTqPUGRNlMM5mI1z9563v4SgEs=";
-  };
+  src =
+    with finalAttrs;
+    fetchFromGitHub {
+      owner = "anholt";
+      repo = pname;
+      rev = version;
+      sha256 = "sha256-gZiyPOW2PeTMILcPiUTqPUGRNlMM5mI1z9563v4SgEs=";
+    };
 
   patches = [ ./libgl-path.patch ];
 
-  postPatch = ''
-    patchShebangs src/*.py
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace src/dispatch_common.h --replace "PLATFORM_HAS_GLX 0" "PLATFORM_HAS_GLX 1"
-  ''
-  # cgl_core and cgl_epoxy_api fail in darwin sandbox and on Hydra (because it's headless?)
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace test/meson.build \
-      --replace "[ 'cgl_epoxy_api', [ 'cgl_epoxy_api.c' ] ]," ""
-  ''
-  + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
-    substituteInPlace test/meson.build \
-      --replace "[ 'cgl_core', [ 'cgl_core.c' ] ]," ""
-  '';
-
-  outputs = [ "out" "dev" ];
+  postPatch =
+    ''
+      patchShebangs src/*.py
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace src/dispatch_common.h --replace "PLATFORM_HAS_GLX 0" "PLATFORM_HAS_GLX 1"
+    ''
+    # cgl_core and cgl_epoxy_api fail in darwin sandbox and on Hydra (because it's headless?)
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace test/meson.build \
+        --replace "[ 'cgl_epoxy_api', [ 'cgl_epoxy_api.c' ] ]," ""
+    ''
+    + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
+      substituteInPlace test/meson.build \
+        --replace "[ 'cgl_core', [ 'cgl_core.c' ] ]," ""
+    '';
 
-  nativeBuildInputs = [ meson ninja pkg-config utilmacros python3 ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
-  buildInputs = lib.optionals (x11Support && !stdenv.hostPlatform.isDarwin) [
-    libGL
-  ] ++ lib.optionals x11Support [
-    libX11
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    Carbon
-    OpenGL
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    utilmacros
+    python3
   ];
 
+  buildInputs =
+    lib.optionals (x11Support && !stdenv.hostPlatform.isDarwin) [
+      libGL
+    ]
+    ++ lib.optionals x11Support [
+      libX11
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      Carbon
+      OpenGL
+    ];
+
   mesonFlags = [
     "-Degl=${if (x11Support && !stdenv.hostPlatform.isDarwin) then "yes" else "no"}"
     "-Dglx=${if x11Support then "yes" else "no"}"
@@ -63,7 +79,9 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dx11=${lib.boolToString x11Support}"
   ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (x11Support && !stdenv.hostPlatform.isDarwin) ''-DLIBGL_PATH="${lib.getLib libGL}/lib"'';
+  env.NIX_CFLAGS_COMPILE = lib.optionalString (
+    x11Support && !stdenv.hostPlatform.isDarwin
+  ) ''-DLIBGL_PATH="${lib.getLib libGL}/lib"'';
 
   doCheck = true;
 
