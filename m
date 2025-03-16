From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cherry-studio: refactor
Date: Sun, 16 Mar 2025 15:38:22 +0000
Message-ID: <390414.patch.eaa8c08047a3@nixpkgs.nixlore.dev>
In-Reply-To: <390414@nixpkgs.nixlore.dev>
References: <390414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390414/commits/eaa8c08047a3600fa9e81dff9ed000be5f04a8f5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/cherry-studio/package.nix | 43 ++++++-----------------
 1 file changed, 10 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/ch/cherry-studio/package.nix b/pkgs/by-name/ch/cherry-studio/package.nix
index 3a7398b62182..b8c7471b0e55 100644
--- a/pkgs/by-name/ch/cherry-studio/package.nix
+++ b/pkgs/by-name/ch/cherry-studio/package.nix
@@ -1,11 +1,9 @@
 {
   lib,
-  stdenv,
   stdenvNoCC,
   fetchFromGitHub,
   cacert,
   yarn-berry,
-  nodejs,
   electron,
   makeWrapper,
   writableTmpDirAsHomeHook,
@@ -15,7 +13,7 @@
   commandLineArgs ? "",
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cherry-studio";
   version = "1.0.1";
 
@@ -36,30 +34,13 @@ stdenv.mkDerivation (finalAttrs: {
       writableTmpDirAsHomeHook
     ];
 
-    postConfigure =
-      let
-        supportedArchitectures = builtins.toJSON {
-          os = [
-            "darwin"
-            "linux"
-          ];
-          cpu = [
-            "x64"
-            "ia32"
-            "arm64"
-          ];
-          libc = [
-            "glibc"
-            "musl"
-          ];
-        };
-      in
-      ''
-        yarn config set enableTelemetry false
-        yarn config set enableGlobalCache false
-        yarn config set supportedArchitectures --json '${supportedArchitectures}'
-        yarn config set cacheFolder $out
-      '';
+    postConfigure = ''
+      yarn config set enableTelemetry false
+      yarn config set enableGlobalCache false
+      yarn config set --json supportedArchitectures.os '[ "linux", "darwin" ]'
+      yarn config set --json supportedArchitectures.cpu '["arm", "arm64", "ia32", "x64"]'
+      yarn config set cacheFolder $out
+    '';
 
     buildPhase = ''
       runHook preBuild
@@ -80,11 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     copyDesktopItems
   ];
 
-  env = {
-    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-    npm_config_build_from_source = "true";
-    npm_config_nodedir = nodejs;
-  };
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
   postConfigure = ''
     yarn config set enableTelemetry false
@@ -126,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/lib/cherry-studio
     cp -r dist/linux-unpacked/{resources,LICENSE*} $out/lib/cherry-studio
     install -Dm644 build/icon.png $out/share/pixmaps/cherry-studio.png
-    makeWrapper "${lib.getExe electron}" $out/bin/cherry-studio \
+    makeWrapper ${lib.getExe electron} $out/bin/cherry-studio \
       --inherit-argv0 \
       --add-flags $out/lib/cherry-studio/resources/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
