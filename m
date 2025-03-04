From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Tue, 04 Mar 2025 01:30:19 +0000
Message-ID: <384323.r2655708390@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#pullrequestreview-2655708390
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Summary of recommendations:
- Reorder parameter list roughly based on appearance in derivation
- Since we are using `finalAttrs` we can remove the pname and version bindings and leave only the overridden derivation of openh264
- Build only ruffle by default by have extra parameter that controls whether other tools are built as well.
- Remove unneeded dependencies: `glib`, `gsettings-desktop-schemas`, `cairo`, `python3`, `makeWrapper` and `xorg`
- small style fixes (trivial string interpolation, attribute ordering, etc)
```diff
diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index ce5836cfc7e0..4539ec3cb826 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -1,33 +1,26 @@
 {
-  alsa-lib,
+  lib,
+  stdenvNoCC,
+  rustPlatform,
   fetchFromGitHub,
-  makeWrapper,
-  openssl,
+  jre_minimal,
   pkg-config,
-  python3,
-  rustPlatform,
-  stdenvNoCC,
-  lib,
+  wrapGAppsHook3,
+  darwin,
+  alsa-lib,
+  gtk3,
+  openssl,
   wayland,
-  xorg,
   vulkan-loader,
   udev,
-  jre_minimal,
-  cairo,
-  gtk3,
-  wrapGAppsHook3,
-  gsettings-desktop-schemas,
-  glib,
   libxkbcommon,
   openh264,
-  darwin,
   versionCheckHook,
   nix-update-script,
+  withRuffleTools ? false,
 }:
 let
-  pname = "ruffle";
-  version = "nightly-2025-03-03";
-  versionDate = lib.removePrefix "nightly-" version;
+  # Required for preventing ruffle from downloading openh264 at runtime
   openh264-241 =
     if stdenvNoCC.hostPlatform.isLinux then
       openh264.overrideAttrs (_: rec {
@@ -44,31 +37,35 @@ let
       null;
 in
 rustPlatform.buildRustPackage (finalAttrs: {
-  inherit pname version;
+  pname = "ruffle";
+  version = "nightly-2025-03-03";

   src = fetchFromGitHub {
     owner = "ruffle-rs";
     repo = "ruffle";
-    tag = "${finalAttrs.version}";
+    tag = finalAttrs.version;
     hash = "sha256-4bsqbMGwiEpDyrkte6mLcBXdpCB96u/8S2Hapg+FGUA=";
   };

   useFetchCargoVendor = true;
   cargoHash = "sha256-DpCKu1XQc1JMw4EIMeD146N8GmgfmOVyZwDPD8zgD9w=";
+  cargoBuildFlags = lib.optional withRuffleTools "--workspace";

-  env.VERGEN_IDEMPOTENT = "1";
-  env.VERGEN_GIT_SHA = version;
-  env.VERGEN_GIT_COMMIT_DATE = versionDate;
-  env.VERGEN_GIT_COMMIT_TIMESTAMP = "${versionDate}T00:00:00Z";
+  env =
+    let
+      commitDate = lib.removePrefix "nightly-" finalAttrs.version;
+    in
+    {
+      VERGEN_IDEMPOTENT = "1";
+      VERGEN_GIT_SHA = finalAttrs.version;
+      VERGEN_GIT_COMMIT_DATE = commitDate;
+      VERGEN_GIT_COMMIT_TIMESTAMP = "${commitDate}T00:00:00Z";
+    };

   nativeBuildInputs =
     [ jre_minimal ]
     ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
-      glib
-      gsettings-desktop-schemas
-      makeWrapper
       pkg-config
-      python3
       wrapGAppsHook3
     ]
     ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [ rustPlatform.bindgenHook ];
@@ -76,15 +73,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs =
     lib.optionals stdenvNoCC.hostPlatform.isLinux [
       alsa-lib
-      cairo
       gtk3
       openssl
       wayland
-      xorg.libX11
-      xorg.libXcursor
-      xorg.libXi
-      xorg.libxcb
-      xorg.libXrender
       vulkan-loader
       udev
     ]
@@ -92,8 +83,9 @@ rustPlatform.buildRustPackage (finalAttrs: {

   postInstall =
     ''
-      # This name is too specific
       mv $out/bin/ruffle_desktop $out/bin/ruffle
+      install -Dm644 LICENSE.md -t $out/share/doc/ruffle
+      install -Dm644 README.md -t $out/share/doc/ruffle
     ''
     + lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
       install -Dm644 desktop/packages/linux/rs.ruffle.Ruffle.desktop \
@@ -123,9 +115,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = [ "--version" ];
   doInstallCheck = true;

-  passthru = {
-    updateScript = nix-update-script { };
-  };
+  passthru.updateScript = nix-update-script { };

   meta = {
     description = "Cross platform Adobe Flash Player emulator";
@@ -134,6 +124,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       Adobe Flash content. It is capable of running ActionScript 1, 2
       and 3 programs with machine-native performance thanks to being
       written in the Rust programming language.
+
+      Additionally, overriding the `withRuffleTools` argument to
+      `true` will build all the available packages in the ruffle
+      project, including the `exporter` and `scanner` utilities.
     '';
     homepage = "https://ruffle.rs/";
     downloadPage = "https://ruffle.rs/downloads";
```
