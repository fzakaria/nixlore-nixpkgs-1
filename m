From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_63/66]_gst=5Fall=5F1.gst-devtools:_1.24.10_=E2=86=92_1.2?= =?utf-8?q?6.0?=
Date: Thu, 27 Mar 2025 16:32:17 +0000
Message-ID: <393771.patch.aff65fcb08b6@nixpkgs.nixlore.dev>
In-Reply-To: <393771@nixpkgs.nixlore.dev>
References: <393771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393771/commits/aff65fcb08b6098524ae9fee506472c62a9eaf74
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update https://gstreamer.freedesktop.org/releases/1.26/
  - New tool dots-viewer, requires Rust
- Format expression
- Use `finalAttrs` pattern
- Move `outputs` above `src` for consistency with other GStreamer packages
- Add `updateScript`

(cherry picked from commit e7c996a54b03edee2a320895ea2fd59e410b567e)
---
 .../libraries/gstreamer/devtools/default.nix  | 106 ++++++++++++++----
 1 file changed, 83 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/devtools/default.nix b/pkgs/development/libraries/gstreamer/devtools/default.nix
index a48ae45e77f4..d946ef4d99e6 100644
--- a/pkgs/development/libraries/gstreamer/devtools/default.nix
+++ b/pkgs/development/libraries/gstreamer/devtools/default.nix
@@ -1,34 +1,61 @@
-{ lib, stdenv
-, fetchurl
-, cairo
-, meson
-, ninja
-, pkg-config
-, gstreamer
-, gst-plugins-base
-, gst-plugins-bad
-, gst-rtsp-server
-, python3
-, gobject-introspection
-, json-glib
-# Checks meson.is_cross_build(), so even canExecute isn't enough.
-, enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform, hotdoc
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  cairo,
+  meson,
+  ninja,
+  pkg-config,
+  gstreamer,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-rtsp-server,
+  python3,
+  gobject-introspection,
+  rustPlatform,
+  rustc,
+  cargo,
+  json-glib,
+  # Checks meson.is_cross_build(), so even canExecute isn't enough.
+  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
+  hotdoc,
+  directoryListingUpdater,
+  _experimental-update-script-combinators,
+  common-updater-scripts,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gst-devtools";
-  version = "1.24.10";
-
-  src = fetchurl {
-    url = "https://gstreamer.freedesktop.org/src/${pname}/${pname}-${version}.tar.xz";
-    hash = "sha256-KYNTcUiwqNUrrSo/TJ3MqAj9WqEvzO4lrMSkJ38HgOw=";
-  };
+  version = "1.26.0";
 
   outputs = [
     "out"
     "dev"
   ];
 
+  src = fetchurl {
+    url = "https://gstreamer.freedesktop.org/src/gst-devtools/gst-devtools-${finalAttrs.version}.tar.xz";
+    hash = "sha256-7/M9fcKSuwdKJ4jqiHtigzmP/e+vpJ+30I7+ZlimVkg=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src cargoRoot;
+    name = "gst-devtools-${finalAttrs.version}";
+    hash = "sha256-p26jeKRDSPTgQzf4ckhLPSFa8RKsgkjUEXJG8IlPPZo=";
+  };
+
+  patches = [
+    # Fix Requires in gstreamer-validate-1.0.pc
+    # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/8661
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/8c002efa867ae7fc566f9f977a15e338a488de50.patch";
+      stripLen = 3;
+      extraPrefix = "";
+      hash = "sha256-JH5rs9LT1YYOnOS1B1mbci9UFg/LfPyKmQ1J4LwQj7Q=";
+    })
+  ];
+
   depsBuildBuild = [
     pkg-config
   ];
@@ -38,6 +65,9 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     gobject-introspection
+    rustPlatform.cargoSetupHook
+    rustc
+    cargo
   ] ++ lib.optionals enableDocumentation [
     hotdoc
   ];
@@ -59,6 +89,36 @@ stdenv.mkDerivation rec {
     (lib.mesonEnable "doc" enableDocumentation)
   ];
 
+  cargoRoot = "dots-viewer";
+
+  passthru = {
+    updateScript =
+      let
+        updateSource = directoryListingUpdater { };
+
+        updateLockfile = {
+          command = [
+            "sh"
+            "-c"
+            ''
+              PATH=${
+                lib.makeBinPath [
+                  common-updater-scripts
+                ]
+              }
+              update-source-version gst_all_1.gst-devtools --ignore-same-version --source-key=cargoDeps.vendorStaging > /dev/null
+            ''
+          ];
+          # Experimental feature: do not copy!
+          supportedFeatures = [ "silent" ];
+        };
+      in
+      _experimental-update-script-combinators.sequence [
+        updateSource
+        updateLockfile
+      ];
+  };
+
   meta = with lib; {
     description = "Integration testing infrastructure for the GStreamer framework";
     homepage = "https://gstreamer.freedesktop.org";
@@ -66,4 +126,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = [ ];
   };
-}
+})
