From: "Justinas Stankevicius" <justinas@justinas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teleport_15: remove
Date: Fri, 28 Mar 2025 17:27:45 +0000
Message-ID: <394056.patch.8cdef69a0814@nixpkgs.nixlore.dev>
In-Reply-To: <394056@nixpkgs.nixlore.dev>
References: <394056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394056/commits/8cdef69a0814cfc04df70b5df796adda37cc734b
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/teleport.nix             |  1 -
 pkgs/servers/teleport/15/default.nix | 11 ----
 pkgs/servers/teleport/default.nix    | 10 ----
 pkgs/servers/teleport/generic.nix    | 89 ++++++++--------------------
 pkgs/top-level/aliases.nix           |  1 +
 pkgs/top-level/all-packages.nix      |  2 +-
 6 files changed, 26 insertions(+), 88 deletions(-)
 delete mode 100644 pkgs/servers/teleport/15/default.nix

diff --git a/nixos/tests/teleport.nix b/nixos/tests/teleport.nix
index 0031986f7de8..e9b3193448d3 100644
--- a/nixos/tests/teleport.nix
+++ b/nixos/tests/teleport.nix
@@ -9,7 +9,6 @@ with import ../lib/testing-python.nix { inherit system pkgs; };
 
 let
   packages = with pkgs; {
-    "15" = teleport_15;
     "16" = teleport_16;
     "17" = teleport_17;
   };
diff --git a/pkgs/servers/teleport/15/default.nix b/pkgs/servers/teleport/15/default.nix
deleted file mode 100644
index be8652704535..000000000000
--- a/pkgs/servers/teleport/15/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-args:
-import ../generic.nix (
-  args
-  // {
-    version = "15.4.30";
-    hash = "sha256-qLGlhCDfIPVJfKI37Wv2XNl5tdloq48wJu8V/ww0yHc=";
-    vendorHash = "sha256-aM7VYauCC6zytFELKNyUa30H17ErFmBkyEr+eDoF92g=";
-    yarnHash = "sha256-63JX0rAMyZA58CdaqHlTXlL7npvKcYnhVIh1NaJEmBk=";
-    cargoHash = "sha256-2lIhtIWl26xoH7XxhPEmG/2FpfwgTC7kmahCim1W4To=";
-  }
-)
diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
index 2a222f58aa9f..6da79f81936b 100644
--- a/pkgs/servers/teleport/default.nix
+++ b/pkgs/servers/teleport/default.nix
@@ -2,20 +2,11 @@
   callPackages,
   lib,
   wasm-bindgen-cli_0_2_95,
-  wasm-bindgen-cli_0_2_100,
   buildGo123Module,
   ...
 }@args:
 let
   f = args: rec {
-    # wasm-bindgen-cli version must match the version of wasm-bindgen in Cargo.lock
-    teleport_15 = import ./15 (
-      args
-      // {
-        wasm-bindgen-cli = wasm-bindgen-cli_0_2_100;
-        buildGoModule = buildGo123Module;
-      }
-    );
     teleport_16 = import ./16 (
       args
       // {
@@ -39,7 +30,6 @@ callPackages f' (
   builtins.removeAttrs args [
     "callPackages"
     "wasm-bindgen-cli_0_2_95"
-    "wasm-bindgen-cli_0_2_100"
     "buildGo123Module"
   ]
 )
diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
index b09fbb4caf8b..0663d08b2424 100644
--- a/pkgs/servers/teleport/generic.nix
+++ b/pkgs/servers/teleport/generic.nix
@@ -3,7 +3,6 @@
   buildGoModule,
   rustPlatform,
   fetchFromGitHub,
-  fetchYarnDeps,
   fetchpatch,
   makeWrapper,
   CoreFoundation,
@@ -19,10 +18,8 @@
   Security,
   stdenv,
   xdg-utils,
-  yarn,
   wasm-bindgen-cli,
   wasm-pack,
-  fixup-yarn-lock,
   nixosTests,
 
   withRdpClient ? true,
@@ -31,11 +28,9 @@
   hash,
   vendorHash,
   extPatches ? [ ],
-  cargoHash ? null,
-  yarnHash ? null,
-  pnpmHash ? null,
+  cargoHash,
+  pnpmHash,
 }:
-assert yarnHash != null || pnpmHash != null;
 let
   # This repo has a private submodule "e" which fetchgit cannot handle without failing.
   src = fetchFromGitHub {
@@ -75,11 +70,6 @@ let
     '';
   };
 
-  yarnOfflineCache = fetchYarnDeps {
-    yarnLock = "${src}/yarn.lock";
-    hash = yarnHash;
-  };
-
   webassets = stdenv.mkDerivation {
     pname = "teleport-webassets";
     inherit src version;
@@ -89,38 +79,24 @@ let
       hash = cargoHash;
     };
 
-    pnpmDeps =
-      if pnpmHash != null then
-        pnpm_10.fetchDeps {
-          inherit src pname version;
-          hash = pnpmHash;
-        }
-      else
-        null;
+    pnpmDeps = pnpm_10.fetchDeps {
+      inherit src pname version;
+      hash = pnpmHash;
+    };
 
-    nativeBuildInputs =
-      [ nodejs ]
-      ++ lib.optional (lib.versionAtLeast version "15") [
-        binaryen
-        cargo
-        nodejs
-        rustc
-        rustc.llvmPackages.lld
-        rustPlatform.cargoSetupHook
-        wasm-bindgen-cli
-        wasm-pack
-      ]
-      ++ (
-        if lib.versionAtLeast version "16" then
-          [ pnpm_10.configHook ]
-        else
-          [
-            yarn
-            fixup-yarn-lock
-          ]
-      );
+    nativeBuildInputs = [
+      binaryen
+      cargo
+      nodejs
+      pnpm_10.configHook
+      rustc
+      rustc.llvmPackages.lld
+      rustPlatform.cargoSetupHook
+      wasm-bindgen-cli
+      wasm-pack
+    ];
 
-    patches = lib.optional (lib.versionAtLeast version "16") [
+    patches = [
       (fetchpatch {
         name = "disable-wasm-opt-for-ironrdp.patch";
         url = "https://github.com/gravitational/teleport/commit/994890fb05360b166afd981312345a4cf01bc422.patch?full_index=1";
@@ -137,30 +113,13 @@ let
     '';
 
     buildPhase = ''
-      ${lib.optionalString (lib.versionOlder version "16") ''
-        yarn config --offline set yarn-offline-mirror ${yarnOfflineCache}
-        fixup-yarn-lock yarn.lock
-
-        yarn install --offline \
-          --frozen-lockfile \
-          --ignore-engines --ignore-scripts
-        patchShebangs .
-      ''}
-
       PATH=$PATH:$PWD/node_modules/.bin
 
-      ${
-        if lib.versionAtLeast version "15" then
-          ''
-            pushd web/packages/teleport
-            # https://github.com/gravitational/teleport/blob/6b91fe5bbb9e87db4c63d19f94ed4f7d0f9eba43/web/packages/teleport/README.md?plain=1#L18-L20
-            RUST_MIN_STACK=16777216 wasm-pack build ./src/ironrdp --target web --mode no-install
-            vite build
-            popd
-          ''
-        else
-          "yarn build-ui-oss"
-      }
+      pushd web/packages/teleport
+      # https://github.com/gravitational/teleport/blob/6b91fe5bbb9e87db4c63d19f94ed4f7d0f9eba43/web/packages/teleport/README.md?plain=1#L18-L20
+      RUST_MIN_STACK=16777216 wasm-pack build ./src/ironrdp --target web --mode no-install
+      vite build
+      popd
     '';
 
     installPhase = ''
@@ -248,7 +207,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Certificate authority and access plane for SSH, Kubernetes, web applications, and databases";
     homepage = "https://goteleport.com/";
-    license = if lib.versionAtLeast version "15" then licenses.agpl3Plus else licenses.asl20;
+    license = licenses.agpl3Plus;
     maintainers = with maintainers; [
       arianvp
       justinas
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dd3de5da4ec4..95a31bec6034 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1539,6 +1539,7 @@ mapAliases {
   teck-programmer = throw "teck-programmer was removed because it was broken and unmaintained"; # added 2024-08-23
   teleport_13 = throw "teleport 13 has been removed as it is EOL. Please upgrade to Teleport 14 or later"; # Added 2024-05-26
   teleport_14 = throw "teleport 14 has been removed as it is EOL. Please upgrade to Teleport 15 or later"; # Added 2024-10-18
+  teleport_15 = throw "teleport 15 has been removed as it is EOL. Please upgrade to Teleport 16 or later"; # Added 2025-03-28
   terminus-nerdfont = lib.warnOnInstantiate "terminus-nerdfont is redundant. Use nerd-fonts.terminess-ttf instead." nerd-fonts.terminess-ttf; # Added 2024-11-10
   temurin-bin-20 = throw "Temurin 20 has been removed as it has reached its end of life"; # Added 2024-08-01
   temurin-jre-bin-20 = throw "Temurin 20 has been removed as it has reached its end of life"; # Added 2024-08-01
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f2da390f74a..4f1bf0c38021 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4904,7 +4904,7 @@ with pkgs;
 
   inherit (callPackages ../servers/teleport {
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security AppKit;
-  }) teleport_15 teleport_16 teleport_17 teleport;
+  }) teleport_16 teleport_17 teleport;
 
   telepresence = callPackage ../tools/networking/telepresence {
     pythonPackages = python3Packages;
