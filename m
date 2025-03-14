From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Fri, 14 Mar 2025 15:35:29 +0000
Message-ID: <384323.c2725053018@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#issuecomment-2725053018
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liberodark 

Same changes, but I removed the `passthru.updateScript` attribute because ruffle follows a nightly unstable release cycle so automatic updates don't really make sense (unless we want automatic PRs every few days)

It also requires the `'--version=unstable'` argument to be passed in. We can add this back in when ruffle uses a stable versioning scheme. Otherwise, we can do monthly updates in nixpkgs.

If users really want a up-to-date nightly version of ruffle then they should most likely stick to the binary releases provided by ruffle themselves. 

```diff
diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index ec839ef9b593..482d54f24adb 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -1,33 +1,24 @@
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
-  nix-update-script,
+  withRuffleTools ? false,
 }:
 let
-  pname = "ruffle";
-  version = "nightly-2025-03-10";
-  versionDate = lib.removePrefix "nightly-" version;
   openh264-241 =
     if stdenvNoCC.hostPlatform.isLinux then
       openh264.overrideAttrs (_: rec {
@@ -44,31 +35,35 @@ let
       null;
 in
 rustPlatform.buildRustPackage (finalAttrs: {
-  inherit pname version;
+  pname = "ruffle";
+  version = "nightly-2025-03-10";
 
   src = fetchFromGitHub {
     owner = "ruffle-rs";
     repo = "ruffle";
-    tag = "${finalAttrs.version}";
+    tag = finalAttrs.version;
     hash = "sha256-VwDnl2KNFt5Dq7/CxF0APtc8LqF91JTttXH5gpQDHxU=";
   };
 
   useFetchCargoVendor = true;
   cargoHash = "sha256-ccAp8BIZ9Xax6jNTr3SZVh4U9ZMyQds6iDL5XRcJsVU=";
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
@@ -76,15 +71,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
@@ -92,8 +81,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall =
     ''
-      # This name is too specific
       mv $out/bin/ruffle_desktop $out/bin/ruffle
+      install -Dm644 LICENSE.md -t $out/share/doc/ruffle
+      install -Dm644 README.md -t $out/share/doc/ruffle
     ''
     + lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
       install -Dm644 desktop/packages/linux/rs.ruffle.Ruffle.desktop \
@@ -123,10 +113,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = [ "--version" ];
   doInstallCheck = true;
 
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
   meta = {
     description = "Cross platform Adobe Flash Player emulator";
     longDescription = ''
@@ -134,6 +120,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       Adobe Flash content. It is capable of running ActionScript 1, 2
       and 3 programs with machine-native performance thanks to being
       written in the Rust programming language.
+
+      Additionally, overriding the `withRuffleTools` input to
+      `true` will build all the available packages in the ruffle
+      project, including the `exporter` and `scanner` utilities.
     '';
     homepage = "https://ruffle.rs/";
     downloadPage = "https://ruffle.rs/downloads";
```
