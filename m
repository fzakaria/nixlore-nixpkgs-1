From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] weylus: move to by-name
Date: Thu, 20 Mar 2025 16:24:38 +0000
Message-ID: <391603.patch.8044e7113c84@nixpkgs.nixlore.dev>
In-Reply-To: <391603@nixpkgs.nixlore.dev>
References: <391603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391603/commits/8044e7113c84b51913436161f14305a4abb63f46
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/weylus/default.nix | 114 ------------------
 pkgs/by-name/we/weylus/package.nix            | 114 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 3 files changed, 114 insertions(+), 118 deletions(-)
 delete mode 100644 pkgs/applications/graphics/weylus/default.nix
 create mode 100644 pkgs/by-name/we/weylus/package.nix

diff --git a/pkgs/applications/graphics/weylus/default.nix b/pkgs/applications/graphics/weylus/default.nix
deleted file mode 100644
index 2ad897d8d921..000000000000
--- a/pkgs/applications/graphics/weylus/default.nix
+++ /dev/null
@@ -1,114 +0,0 @@
-{
-  autoconf,
-  cmake,
-  dbus,
-  fetchFromGitHub,
-  ffmpeg,
-  git,
-  gst_all_1,
-  lib,
-  libdrm,
-  libtool,
-  libva,
-  libxkbcommon,
-  makeWrapper,
-  nix-update-script,
-  pango,
-  pipewire,
-  pkg-config,
-  rustPlatform,
-  stdenv,
-  typescript,
-  versionCheckHook,
-  xorg,
-  x264,
-  wayland,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "weylus";
-  version = "0.11.4-unstable-2025-02-24";
-
-  src = fetchFromGitHub {
-    owner = "H-M-H";
-    repo = "Weylus";
-    rev = "5202806798ccca67c24da52ba51ee50b973b7089";
-    hash = "sha256-lx1ZVp5DkQiL9/vw6PAZ34Lge+K8dfEVh6vLnCUNf7M=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-dLhlYOrLjoBSRGDJB0qTEIb+oGnp9X+ADHddpYITdl8=";
-
-  nativeBuildInputs = [
-    autoconf
-    cmake
-    git
-    libtool
-    makeWrapper
-    pkg-config
-    typescript
-  ];
-
-  buildInputs =
-    [
-      ffmpeg
-      x264
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      dbus
-      gst_all_1.gst-plugins-base
-      libdrm
-      libva
-      libxkbcommon
-      pango
-      xorg.libXcomposite
-      xorg.libXcursor
-      xorg.libXext
-      xorg.libXfixes
-      xorg.libXft
-      xorg.libXi
-      xorg.libXinerama
-      xorg.libXrandr
-      xorg.libXrender
-      xorg.libXtst
-      xorg.libXv
-      wayland
-    ];
-
-  cargoBuildFlags = [ "--features=ffmpeg-system" ];
-  cargoTestFlags = [ "--features=ffmpeg-system" ];
-
-  postUnpack = ''
-    substituteInPlace source/Cargo.toml --replace-fail "version = \"0.11.4\"" "version = \"${finalAttrs.version}\""
-  '';
-
-  postFixup =
-    let
-      GST_PLUGIN_PATH = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
-        gst_all_1.gst-plugins-base
-        pipewire
-      ];
-    in
-    lib.optionalString stdenv.hostPlatform.isLinux ''
-      wrapProgram $out/bin/weylus --prefix GST_PLUGIN_PATH : ${GST_PLUGIN_PATH}
-    '';
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -vDm755 weylus.desktop $out/share/applications/weylus.desktop
-  '';
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "--version";
-
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
-
-  meta = {
-    description = "Use your tablet as graphic tablet/touch screen on your computer";
-    homepage = "https://github.com/H-M-H/Weylus";
-    license = with lib.licenses; [ agpl3Only ];
-    mainProgram = "weylus";
-    maintainers = with lib.maintainers; [ lom ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/we/weylus/package.nix b/pkgs/by-name/we/weylus/package.nix
new file mode 100644
index 000000000000..2ad897d8d921
--- /dev/null
+++ b/pkgs/by-name/we/weylus/package.nix
@@ -0,0 +1,114 @@
+{
+  autoconf,
+  cmake,
+  dbus,
+  fetchFromGitHub,
+  ffmpeg,
+  git,
+  gst_all_1,
+  lib,
+  libdrm,
+  libtool,
+  libva,
+  libxkbcommon,
+  makeWrapper,
+  nix-update-script,
+  pango,
+  pipewire,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+  typescript,
+  versionCheckHook,
+  xorg,
+  x264,
+  wayland,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "weylus";
+  version = "0.11.4-unstable-2025-02-24";
+
+  src = fetchFromGitHub {
+    owner = "H-M-H";
+    repo = "Weylus";
+    rev = "5202806798ccca67c24da52ba51ee50b973b7089";
+    hash = "sha256-lx1ZVp5DkQiL9/vw6PAZ34Lge+K8dfEVh6vLnCUNf7M=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-dLhlYOrLjoBSRGDJB0qTEIb+oGnp9X+ADHddpYITdl8=";
+
+  nativeBuildInputs = [
+    autoconf
+    cmake
+    git
+    libtool
+    makeWrapper
+    pkg-config
+    typescript
+  ];
+
+  buildInputs =
+    [
+      ffmpeg
+      x264
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      dbus
+      gst_all_1.gst-plugins-base
+      libdrm
+      libva
+      libxkbcommon
+      pango
+      xorg.libXcomposite
+      xorg.libXcursor
+      xorg.libXext
+      xorg.libXfixes
+      xorg.libXft
+      xorg.libXi
+      xorg.libXinerama
+      xorg.libXrandr
+      xorg.libXrender
+      xorg.libXtst
+      xorg.libXv
+      wayland
+    ];
+
+  cargoBuildFlags = [ "--features=ffmpeg-system" ];
+  cargoTestFlags = [ "--features=ffmpeg-system" ];
+
+  postUnpack = ''
+    substituteInPlace source/Cargo.toml --replace-fail "version = \"0.11.4\"" "version = \"${finalAttrs.version}\""
+  '';
+
+  postFixup =
+    let
+      GST_PLUGIN_PATH = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
+        gst_all_1.gst-plugins-base
+        pipewire
+      ];
+    in
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapProgram $out/bin/weylus --prefix GST_PLUGIN_PATH : ${GST_PLUGIN_PATH}
+    '';
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -vDm755 weylus.desktop $out/share/applications/weylus.desktop
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Use your tablet as graphic tablet/touch screen on your computer";
+    homepage = "https://github.com/H-M-H/Weylus";
+    license = with lib.licenses; [ agpl3Only ];
+    mainProgram = "weylus";
+    maintainers = with lib.maintainers; [ lom ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c253c9d35785..896e865fb9a1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -996,10 +996,6 @@ with pkgs;
 
   fontbakery = with python3Packages; toPythonApplication fontbakery;
 
-  weylus = callPackage ../applications/graphics/weylus  {
-    inherit (darwin.apple_sdk.frameworks) ApplicationServices Carbon Cocoa VideoToolbox;
-  };
-
   genealogos-api = genealogos-cli.override {
     crate = "api";
   };
