From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Sun, 16 Mar 2025 18:06:01 +0000
Message-ID: <384323.r2688760159@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#pullrequestreview-2688760159
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@liberodark This is the final set of changes.

- I think that `pname`, `version`, and `versionDate` and `openh264-241` should be moved into the derivation itself since there's no real use for them to be in the `let` binding scope. Feel free to disagree though, I'm open to the potential benefit of not changing this.
- Also `withRuffleTools` can be placed at the bottom of the package arguments because to signify even more that it's a ruffle specific input.

This is the home stretch, I don't have any other comments or suggestions besides this one. 

```diff
diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index eb2e61bf1dc5..71e3421df0b6 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenvNoCC,
   rustPlatform,
-  withRuffleTools ? false,
   fetchFromGitHub,
   jre_minimal,
   pkg-config,
@@ -18,28 +17,11 @@
   openh264,
   versionCheckHook,
   nix-update-script,
+  withRuffleTools ? false,
 }:
-let
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ruffle";
   version = "nightly-2025-03-16";
-  versionDate = lib.removePrefix "nightly-" version;
-  openh264-241 =
-    if stdenvNoCC.hostPlatform.isLinux then
-      openh264.overrideAttrs (_: rec {
-        version = "2.4.1";
-        src = fetchFromGitHub {
-          owner = "cisco";
-          repo = "openh264";
-          tag = "v${version}";
-          hash = "sha256-ai7lcGcQQqpsLGSwHkSs7YAoEfGCIbxdClO6JpGA+MI=";
-        };
-        postPatch = null;
-      })
-    else
-      null;
-in
-rustPlatform.buildRustPackage (finalAttrs: {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "ruffle-rs";
@@ -52,10 +34,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-Cg5oZ7fRULlSgn879dBfRkQIyBSjROkM0RAMTEpoMlc=";
   cargoBuildFlags = lib.optional withRuffleTools "--workspace";
 
-  env.VERGEN_IDEMPOTENT = "1";
-  env.VERGEN_GIT_SHA = version;
-  env.VERGEN_GIT_COMMIT_DATE = versionDate;
-  env.VERGEN_GIT_COMMIT_TIMESTAMP = "${versionDate}T00:00:00Z";
+  env =
+    let
+      versionDate = lib.removePrefix "nightly-" finalAttrs.version;
+    in
+    {
+      VERGEN_IDEMPOTENT = "1";
+      VERGEN_GIT_SHA = finalAttrs.version;
+      VERGEN_GIT_COMMIT_DATE = versionDate;
+      VERGEN_GIT_COMMIT_TIMESTAMP = "${versionDate}T00:00:00Z";
+    };
 
   nativeBuildInputs =
     [ jre_minimal ]
@@ -93,11 +81,27 @@ rustPlatform.buildRustPackage (finalAttrs: {
                      -t $out/share/metainfo/
     '';
 
+  # Prevents ruffle from downloading openh264 at runtime for Linux
+  openh264-241 =
+    if stdenvNoCC.hostPlatform.isLinux then
+      openh264.overrideAttrs (_: rec {
+        version = "2.4.1";
+        src = fetchFromGitHub {
+          owner = "cisco";
+          repo = "openh264";
+          tag = "v${version}";
+          hash = "sha256-ai7lcGcQQqpsLGSwHkSs7YAoEfGCIbxdClO6JpGA+MI=";
+        };
+        postPatch = null;
+      })
+    else
+      null;
+
   preFixup = lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
     gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : ${
       lib.makeLibraryPath [
         libxkbcommon
-        openh264-241
+        finalAttrs.openh264-241
         vulkan-loader
         wayland
       ]
```
