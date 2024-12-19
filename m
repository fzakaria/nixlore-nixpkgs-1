From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: 0.5.1 -> 0.5.4
Date: Thu, 19 Dec 2024 23:32:34 +0000
Message-ID: <360651.r2516415454@nixpkgs.nixlore.dev>
In-Reply-To: <360651@nixpkgs.nixlore.dev>
References: <360651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360651#pullrequestreview-2516415454
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this should work. We can also drop the in-tree Cargo.lock by using `fetchCargoVendor`

```diff
diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
index 6464520379d5..3b1268fafba4 100644
--- a/pkgs/by-name/tr/treedome/package.nix
+++ b/pkgs/by-name/tr/treedome/package.nix
@@ -6,9 +6,7 @@
   fetchYarnDeps,
   freetype,
   gsettings-desktop-schemas,
-  stdenv,
   yarnConfigHook,
-  yarnBuildHook,
   nodejs,
   openssl,
   pkg-config,
@@ -19,7 +17,7 @@
   sqlite,
 }:

-let
+rustPlatform.buildRustPackage rec {
   pname = "treedome";
   version = "0.5.3";

@@ -30,62 +28,25 @@ let
     fetchLFS = true;
   };

-  frontend-build = stdenv.mkDerivation (finalAttrs: {
-    pname = "treedome-ui";
-    inherit version src;
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-Jz0XgyFz+l0bfbgDmDSYNvepwWRowNgpefSGHi2IgbE=";

-    offlineCache = fetchYarnDeps {
-      yarnLock = "${src}/yarn.lock";
-      hash = "sha256-in1A1XcfZK5F/EV5CYgfqig+8vKsxd6XhzfSv7Z0nNQ=";
-    };
-
-    nativeBuildInputs = [
-      yarnConfigHook
-      yarnBuildHook
-      nodejs
-    ];
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/dist
-      cp -r dist/** $out/dist
-
-      runHook postInstall
-    '';
-  });
-in
-rustPlatform.buildRustPackage {
-  inherit version pname src;
-  sourceRoot = "${src.name}/src-tauri";
-
-  cargoLock = {
-    lockFile = ./Cargo.lock;
-    outputHashes = {
-      "fix-path-env-0.0.0" = "sha256-ewE3CwqLC8dvi94UrQsWbp0mjmrzEJIGPDYtdmQ/sGs=";
-    };
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${src}/yarn.lock";
+    hash = "sha256-in1A1XcfZK5F/EV5CYgfqig+8vKsxd6XhzfSv7Z0nNQ=";
   };

-  preConfigure = ''
-    mkdir -p dist
-    cp -R ${frontend-build}/dist/** dist
-  '';
-
-  # copy the frontend static resources to final build directory
-  # Also modify tauri.conf.json so that it expects the resources at the new location
   postPatch = ''
-    substituteInPlace ./tauri.conf.json \
-      --replace-fail '"frontendDist": "../dist",' '"frontendDist": "dist",' \
-      --replace-fail '"beforeBuildCommand": "yarn run build",' '"beforeBuildCommand": "",'
-
     substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
       --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
   '';

   nativeBuildInputs = [
     cargo-tauri.hook
+    nodejs
     pkg-config
     wrapGAppsHook3
+    yarnConfigHook
   ];

   buildInputs = [
@@ -98,6 +59,9 @@ rustPlatform.buildRustPackage {
     sqlite
   ];

+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = cargoRoot;
+
   env = {
     VERGEN_GIT_DESCRIBE = version;
   };
```
