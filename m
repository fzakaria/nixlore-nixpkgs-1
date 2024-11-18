From: "gale" <git@galewebsite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] slimevr: init at 0.13.2
Date: Mon, 18 Nov 2024 05:25:18 +0000
Message-ID: <356873.patch.4b80c986dc33@nixpkgs.nixlore.dev>
In-Reply-To: <356873@nixpkgs.nixlore.dev>
References: <356873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356873/commits/4b80c986dc3369c851a3919fb16e7841d4d8b5d2
X-GitHub-Login: gale-explores
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slimevr-server/package.nix |  16 +--
 pkgs/by-name/sl/slimevr/gui-no-git.patch   |  21 +++
 pkgs/by-name/sl/slimevr/package.nix        | 145 +++++++++++++++++++++
 pkgs/by-name/sl/slimevr/update.sh          |   5 +
 4 files changed, 177 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/sl/slimevr/gui-no-git.patch
 create mode 100644 pkgs/by-name/sl/slimevr/package.nix
 create mode 100755 pkgs/by-name/sl/slimevr/update.sh

diff --git a/pkgs/by-name/sl/slimevr-server/package.nix b/pkgs/by-name/sl/slimevr-server/package.nix
index a19b69987e4d..2cc03b62f794 100644
--- a/pkgs/by-name/sl/slimevr-server/package.nix
+++ b/pkgs/by-name/sl/slimevr-server/package.nix
@@ -1,9 +1,9 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
   runCommand,
   replaceVars,
+  slimevr,
   jdk17_headless,
   gradle,
   hidapi,
@@ -32,16 +32,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "slimevr-server";
-  version = "0.13.2";
 
-  src = fetchFromGitHub {
-    owner = "SlimeVR";
-    repo = "SlimeVR-Server";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-XQDbP+LO/brpl7viSxuV3H4ALN0yIkj9lwr5eS1txNs=";
-    # solarxr
-    fetchSubmodules = true;
-  };
+  inherit (slimevr)
+    src
+    version
+    ;
 
   mitmCache = gradle.fetchDeps {
     inherit (finalAttrs) pname;
@@ -88,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit java javaOptions;
+    # `slimevr-server` is updated by the `slimevr` update script.
   };
 
   meta = {
diff --git a/pkgs/by-name/sl/slimevr/gui-no-git.patch b/pkgs/by-name/sl/slimevr/gui-no-git.patch
new file mode 100644
index 000000000000..6e259a4fbefb
--- /dev/null
+++ b/pkgs/by-name/sl/slimevr/gui-no-git.patch
@@ -0,0 +1,21 @@
+diff --git a/gui/vite.config.ts b/gui/vite.config.ts
+index c9eb27be..4b3757f0 100644
+--- a/gui/vite.config.ts
++++ b/gui/vite.config.ts
+@@ -4,13 +4,10 @@ import { execSync } from 'child_process';
+ import path from 'path';
+ import { visualizer } from 'rollup-plugin-visualizer';
+ 
+-const commitHash = execSync('git rev-parse --verify --short HEAD').toString().trim();
+-const versionTag = execSync('git --no-pager tag --sort -taggerdate --points-at HEAD')
+-  .toString()
+-  .split('\n')[0]
+-  .trim();
++const commitHash = "";
++const versionTag = "@version@";
+ // If not empty then it's not clean
+-const gitClean = execSync('git status --porcelain').toString() ? false : true;
++const gitClean = true;
+ 
+ console.log(`version is ${versionTag || commitHash}${gitClean ? '' : '-dirty'}`);
+ 
diff --git a/pkgs/by-name/sl/slimevr/package.nix b/pkgs/by-name/sl/slimevr/package.nix
new file mode 100644
index 000000000000..951d17ebe5b7
--- /dev/null
+++ b/pkgs/by-name/sl/slimevr/package.nix
@@ -0,0 +1,145 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  stdenv,
+  replaceVars,
+  makeWrapper,
+  slimevr-server,
+  nodejs,
+  pnpm_9,
+  rustPlatform,
+  cargo-tauri,
+  wrapGAppsHook3,
+  pkg-config,
+  openssl,
+  glib-networking,
+  webkitgtk_4_1,
+  gst_all_1,
+  libayatana-appindicator,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "slimevr";
+  version = "0.13.2";
+
+  src = fetchFromGitHub {
+    owner = "SlimeVR";
+    repo = "SlimeVR-Server";
+    rev = "v${version}";
+    hash = "sha256-XQDbP+LO/brpl7viSxuV3H4ALN0yIkj9lwr5eS1txNs=";
+    # solarxr
+    fetchSubmodules = true;
+  };
+
+  buildAndTestSubdir = "gui/src-tauri";
+
+  cargoHash = "sha256-jvt5x2Jr185XVSFjob4cusP/zYJklJ/eqZe47qUg58s=";
+
+  pnpmDeps = pnpm_9.fetchDeps {
+    pname = "${pname}-pnpm-deps";
+    inherit version src;
+    hash = "sha256-5IqIUwVvufrws6/xpCAilmgRNG4mUGX8NXajZcVZypM=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_9.configHook
+    cargo-tauri.hook
+    pkg-config
+    wrapGAppsHook3
+    makeWrapper
+  ];
+
+  buildInputs =
+    [
+      openssl
+      gst_all_1.gstreamer
+      gst_all_1.gst-plugins-base
+      gst_all_1.gst-plugins-good
+      gst_all_1.gst-plugins-bad
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      glib-networking
+      libayatana-appindicator
+      webkitgtk_4_1
+    ];
+
+  patches = [
+    # Upstream code uses Git to find the program version.
+    (replaceVars ./gui-no-git.patch {
+      inherit version;
+    })
+  ];
+
+  cargoPatches = [
+    # Fix Tauri dependencies issue.
+    # FIXME: Remove with next package update.
+    (fetchpatch {
+      name = "enable-rustls-feature.patch";
+      url = "https://github.com/SlimeVR/SlimeVR-Server/commit/2708b5a15b7c1b8af3e86d942c5e842d83cf078f.patch";
+      hash = "sha256-UDVztPGPaKp2Hld3bMDuPMAu5s1OhvKEsTiXoDRK7cU=";
+    })
+  ];
+
+  postPatch =
+    ''
+      # Tauri bundler expects slimevr.jar to exist.
+      mkdir -p server/desktop/build/libs
+      touch server/desktop/build/libs/slimevr.jar
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      # Both libappindicator-rs and SlimeVR need to know where Nix's appindicator lib is.
+      pushd $cargoDepsCopy/libappindicator-sys
+      oldHash=$(sha256sum src/lib.rs | cut -d " " -f 1)
+      substituteInPlace src/lib.rs \
+        --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
+      # Cargo doesn't like it when vendored dependencies are edited.
+      substituteInPlace .cargo-checksum.json \
+        --replace-warn $oldHash $(sha256sum src/lib.rs | cut -d " " -f 1)
+      popd
+      substituteInPlace gui/src-tauri/src/tray.rs \
+        --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
+    '';
+
+  # solarxr needs to be installed after compiling its Typescript files. This isn't
+  # done the first time, because `pnpm_9.configHook` ignores `package.json` scripts.
+  preBuild = ''
+    pnpm --filter solarxr-protocol install
+  '';
+
+  doCheck = false; # No tests
+
+  # Get rid of placeholder slimevr.jar
+  postInstall = ''
+    rm $out/share/slimevr/slimevr.jar
+    rm -d $out/share/slimevr
+  '';
+
+  # `JAVA_HOME`, `JAVA_TOOL_OPTIONS`, and `--launch-from-path` are so the GUI can
+  # launch the server.
+  postFixup = ''
+    wrapProgram "$out/bin/slimevr" \
+      --set JAVA_HOME "${slimevr-server.passthru.java.home}" \
+      --set JAVA_TOOL_OPTIONS "${slimevr-server.passthru.javaOptions}" \
+      --add-flags "--launch-from-path ${slimevr-server}/share/slimevr"
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    homepage = "https://docs.slimevr.dev/";
+    description = "App for facilitating full-body tracking in virtual reality";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [
+      gale-username
+      imurx
+    ];
+    platforms = with lib.platforms; darwin ++ linux;
+    broken = stdenv.hostPlatform.isDarwin;
+    mainProgram = "slimevr";
+  };
+}
diff --git a/pkgs/by-name/sl/slimevr/update.sh b/pkgs/by-name/sl/slimevr/update.sh
new file mode 100755
index 000000000000..ea1fca36e49a
--- /dev/null
+++ b/pkgs/by-name/sl/slimevr/update.sh
@@ -0,0 +1,5 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update
+
+nix-update slimevr
+$(nix-build -A slimevr-server.mitmCache.updateScript)
