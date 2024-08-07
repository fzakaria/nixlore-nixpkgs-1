From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hyprland: 0.41.2 -> 0.42.0
Date: Wed, 07 Aug 2024 20:23:44 +0000
Message-ID: <333074.patch.73bad3c5e451@nixpkgs.nixlore.dev>
In-Reply-To: <333074@nixpkgs.nixlore.dev>
References: <333074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333074/commits/73bad3c5e451d4f19f2e2a8767ec36deee5de5e7
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland/info.json   |   8 +-
 pkgs/by-name/hy/hyprland/package.nix | 227 ++++++++++++++-------------
 pkgs/by-name/hy/hyprland/update.sh   |   7 +-
 3 files changed, 123 insertions(+), 119 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/info.json b/pkgs/by-name/hy/hyprland/info.json
index f4a78b0e8bf0..1b81e8684842 100644
--- a/pkgs/by-name/hy/hyprland/info.json
+++ b/pkgs/by-name/hy/hyprland/info.json
@@ -1,7 +1,7 @@
 {
   "branch": "main",
-  "commit_hash": "918d8340afd652b011b937d29d5eea0be08467f5",
-  "commit_message": "flake.lock: update",
-  "date": "2024-06-25",
-  "tag": "v0.41.2"
+  "commit_hash": "9a09eac79b85c846e3a865a9078a3f8ff65a9259",
+  "commit_message": "props: bump version to 0.42.0",
+  "date": "2024-08-07",
+  "tag": "v0.42.0"
 }
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 2f3d5f7e6327..e098f80cce7a 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -1,77 +1,78 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkg-config
-, makeWrapper
-, meson
-, cmake
-, ninja
-, binutils
-, cairo
-, epoll-shim
-, expat
-, fribidi
-, git
-, hyprcursor
-, hyprland-protocols
-, hyprlang
-, hyprutils
-, hyprwayland-scanner
-, jq
-, libGL
-, libdrm
-, libdatrie
-, libexecinfo
-, libinput
-, libselinux
-, libsepol
-, libthai
-, libuuid
-, libxkbcommon
-, mesa
-, pango
-, pciutils
-, pcre2
-, pkgconf
-, python3
-, systemd
-, tomlplusplus
-, wayland
-, wayland-protocols
-, wayland-scanner
-, xwayland
-, hwdata
-, seatd
-, libdisplay-info
-, libliftoff
-, xorg
-, debug ? false
-, enableXWayland ? true
-, legacyRenderer ? false
-, withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
-, wrapRuntimeDeps ? true
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  cmake,
+  ninja,
+  aquamarine,
+  binutils,
+  cairo,
+  epoll-shim,
+  expat,
+  fribidi,
+  git,
+  hwdata,
+  hyprcursor,
+  hyprlang,
+  hyprutils,
+  hyprwayland-scanner,
+  jq,
+  libGL,
+  libdatrie,
+  libdisplay-info,
+  libdrm,
+  libexecinfo,
+  libinput,
+  libliftoff,
+  libselinux,
+  libsepol,
+  libthai,
+  libuuid,
+  libxkbcommon,
+  mesa,
+  pango,
+  pciutils,
+  pcre2,
+  pkgconf,
+  python3,
+  seatd,
+  systemd,
+  tomlplusplus,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  xorg,
+  xwayland,
+  debug ? false,
+  enableXWayland ? true,
+  legacyRenderer ? false,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  wrapRuntimeDeps ? true,
   # deprecated flags
-, nvidiaPatches ? false
-, hidpiXWayland ? false
-, enableNvidiaPatches ? false
+  nvidiaPatches ? false,
+  hidpiXWayland ? false,
+  enableNvidiaPatches ? false,
 }:
 let
   info = builtins.fromJSON (builtins.readFile ./info.json);
 in
 assert lib.assertMsg (!nvidiaPatches) "The option `nvidiaPatches` has been removed.";
 assert lib.assertMsg (!enableNvidiaPatches) "The option `enableNvidiaPatches` has been removed.";
-assert lib.assertMsg (!hidpiXWayland) "The option `hidpiXWayland` has been removed. Please refer https://wiki.hyprland.org/Configuring/XWayland";
+assert lib.assertMsg (!hidpiXWayland)
+  "The option `hidpiXWayland` has been removed. Please refer https://wiki.hyprland.org/Configuring/XWayland";
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hyprland" + lib.optionalString debug "-debug";
-  version = "0.41.2";
+  version = "0.42.0";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprland";
     fetchSubmodules = true;
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-JmfnYz+9a4TjNl3mAus1VpoWtTI9d1xkW9MHbkcV0Po=";
+    hash = "sha256-deu8zvgseDg2gQEnZiCda4TrbA6pleE9iItoZlsoMtE=";
   };
 
   postPatch = ''
@@ -97,16 +98,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    hwdata
     hyprwayland-scanner
     jq
     makeWrapper
     cmake
-    meson # for wlroots
     ninja
     pkg-config
-    wayland-scanner
     python3 # for udis86
+    wayland-scanner
   ];
 
   outputs = [
@@ -115,54 +114,54 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  buildInputs = [
-    cairo
-    expat
-    fribidi
-    git
-    hyprcursor.dev
-    hyprland-protocols
-    hyprlang
-    hyprutils
-    libGL
-    libdatrie
-    libdrm
-    libinput
-    libselinux
-    libsepol
-    libthai
-    libuuid
-    libxkbcommon
-    mesa
-    wayland
-    wayland-protocols
-    pango
-    pciutils
-    pcre2
-    tomlplusplus
-    # for subproject wlroots-hyprland
-    seatd
-    libliftoff
-    libdisplay-info
-    xorg.xcbutilerrors
-    xorg.xcbutilrenderutil
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isBSD [ epoll-shim ]
-  ++ lib.optionals stdenv.hostPlatform.isMusl [ libexecinfo ]
-  ++ lib.optionals enableXWayland [
-    xorg.libxcb
-    xorg.libXdmcp
-    xorg.xcbutil
-    xorg.xcbutilwm
-    xwayland
-  ]
-  ++ lib.optionals withSystemd [ systemd ];
-
-  cmakeBuildType =
-    if debug
-    then "Debug"
-    else "RelWithDebInfo";
-
+  buildInputs =
+    [
+      aquamarine
+      cairo
+      expat
+      fribidi
+      git
+      hwdata
+      hyprcursor.dev
+      hyprlang
+      hyprutils
+      libGL
+      libdatrie
+      libdisplay-info
+      libdrm
+      libinput
+      libliftoff
+      libselinux
+      libsepol
+      libthai
+      libuuid
+      libxkbcommon
+      mesa
+      pango
+      pciutils
+      pcre2
+      seatd
+      tomlplusplus
+      wayland
+      wayland-protocols
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isBSD [ epoll-shim ]
+    ++ lib.optionals stdenv.hostPlatform.isMusl [ libexecinfo ]
+    ++ lib.optionals enableXWayland [
+      xorg.libxcb
+      xorg.libXcursor
+      xorg.libXdmcp
+      xorg.xcbutil
+      xorg.xcbutilerrors
+      xorg.xcbutilrenderutil
+      xorg.xcbutilwm
+      xwayland
+    ]
+    ++ lib.optionals withSystemd [ systemd ];
+
+  cmakeBuildType = if debug then "Debug" else "RelWithDebInfo";
+
+  dontStrip = debug;
 
   cmakeFlags = [
     (lib.cmakeBool "NO_XWAYLAND" (!enableXWayland))
@@ -173,7 +172,13 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     ${lib.optionalString wrapRuntimeDeps ''
       wrapProgram $out/bin/Hyprland \
-        --suffix PATH : ${lib.makeBinPath [binutils pciutils pkgconf]}
+        --suffix PATH : ${
+          lib.makeBinPath [
+            binutils
+            pciutils
+            pkgconf
+          ]
+        }
     ''}
   '';
 
@@ -191,6 +196,6 @@ stdenv.mkDerivation (finalAttrs: {
       wozeparrot
     ];
     mainProgram = "Hyprland";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
   };
 })
diff --git a/pkgs/by-name/hy/hyprland/update.sh b/pkgs/by-name/hy/hyprland/update.sh
index c729705f6b1d..a7f18bef1951 100755
--- a/pkgs/by-name/hy/hyprland/update.sh
+++ b/pkgs/by-name/hy/hyprland/update.sh
@@ -22,9 +22,8 @@ date=${date%T*}
 # update version; otherwise fail
 update-source-version hyprland "$version" --ignore-same-hash
 
-# find hyprland dir
-files="$(fd --full-path /hyprland/ | head -1)"
-dir="${files%/*}"
+# set hyprland dir
+dir="pkgs/by-name/hy/hyprland"
 
 echo -e '{
   "branch": "'"$branch"'",
@@ -32,4 +31,4 @@ echo -e '{
   "commit_message": "'"$commit_message"'",
   "date": "'"$date"'",
   "tag": "'"$tag"'"
-}' >"$dir/info.json"
+}' >"$dir/info.json" || echo "Please run the script in the root of the Nixpkgs repo"
