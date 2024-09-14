From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] devpod{,-desktop}: 0.5.20 -> 0.6.15
Date: Sat, 14 Sep 2024 17:26:16 +0000
Message-ID: <341884.patch.7f02d05e0ab7@nixpkgs.nixlore.dev>
In-Reply-To: <341884@nixpkgs.nixlore.dev>
References: <341884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341884/commits/7f02d05e0ab747003572add791e12247ea2c9266
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/devpod/default.nix     | 47 +++++++++++++------
 .../devpod/exit-update-checker-loop.patch     | 13 +++++
 2 files changed, 45 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/development/tools/devpod/exit-update-checker-loop.patch

diff --git a/pkgs/development/tools/devpod/default.nix b/pkgs/development/tools/devpod/default.nix
index 0f31faf8427b..db37f9aded68 100644
--- a/pkgs/development/tools/devpod/default.nix
+++ b/pkgs/development/tools/devpod/default.nix
@@ -6,10 +6,12 @@
   fetchFromGitHub,
   fetchYarnDeps,
 
-  cargo-tauri_1,
+  cargo-tauri,
   desktop-file-utils,
   installShellFiles,
+  jq,
   makeBinaryWrapper,
+  moreutils,
   nodejs,
   pkg-config,
   yarnConfigHook,
@@ -17,21 +19,20 @@
 
   glib-networking,
   libayatana-appindicator,
-  libsoup_2_4,
   openssl,
-  webkitgtk_4_0,
+  webkitgtk_4_1,
 
   testers,
 }:
 
 let
-  version = "0.5.20";
+  version = "0.6.15";
 
   src = fetchFromGitHub {
     owner = "loft-sh";
     repo = "devpod";
     tag = "v${version}";
-    hash = "sha256-8LbqrOKC1als3Xm6ZuU2AySwT0UWjLN2xh+/CvioYew=";
+    hash = "sha256-fLUJeEwNDyzMYUEYVQL9XGQv/VAxjH4IZ1SJa6jx4Mw=";
   };
 
   meta = {
@@ -83,14 +84,14 @@ let
 
     offlineCache = fetchYarnDeps {
       yarnLock = "${src}/desktop/yarn.lock";
-      hash = "sha256-vUV4yX+UvEKrP0vHxjGwtW2WyONGqHVmFor+WqWbkCc=";
+      hash = "sha256-0Ov+Ik+th2IiuuqJyiO9t8vTyMqxDa9juEwbwHFaoi4=";
     };
 
     cargoRoot = "src-tauri";
     buildAndTestSubdir = "src-tauri";
 
     useFetchCargoVendor = true;
-    cargoHash = "sha256-HD9b7OWilltL5Ymj28zoZwv5TJV3HT3LyCdagMqLH6E=";
+    cargoHash = "sha256-BwuV5nAQcTAtdfK4+NKEt8Cj7gqnatRwHh/BYJJrIPo=";
 
     patches = [
       # don't create a .desktop file automatically registered to open the devpod:// URI scheme
@@ -102,11 +103,18 @@ let
       # and don't show popup where it prompts you to press the above mentioned button
       # we'll symlink it manually to $out/bin/devpod in postInstall
       ./dont-copy-sidecar-out-of-store.patch
+
+      # otherwise it's going to get stuck in an endless error cycle, quickly increasing the log file size
+      ./exit-update-checker-loop.patch
     ];
 
     postPatch =
       ''
         ln -s ${lib.getExe devpod} src-tauri/bin/devpod-cli-${stdenv.hostPlatform.rust.rustcTarget}
+
+        # disable upstream updater
+        jq '.plugins.updater.endpoints = [ ] | .bundle.createUpdaterArtifacts = false' src-tauri/tauri.conf.json \
+          | sponge src-tauri/tauri.conf.json
       ''
       + lib.optionalString stdenv.hostPlatform.isLinux ''
         substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
@@ -115,7 +123,9 @@ let
 
     nativeBuildInputs =
       [
-        cargo-tauri_1.hook
+        cargo-tauri.hook
+        jq
+        moreutils
         nodejs
         yarnConfigHook
       ]
@@ -131,9 +141,8 @@ let
     buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
       glib-networking
       libayatana-appindicator
-      libsoup_2_4
       openssl
-      webkitgtk_4_0
+      webkitgtk_4_1
     ];
 
     postInstall =
@@ -141,16 +150,24 @@ let
         # replace sidecar binary with symlink
         ln -sf ${lib.getExe devpod} "$out/Applications/DevPod.app/Contents/MacOS/devpod-cli"
 
-        makeWrapper "$out/Applications/DevPod.app/Contents/MacOS/DevPod" "$out/bin/dev-pod"
+        makeWrapper "$out/Applications/DevPod.app/Contents/MacOS/DevPod Desktop" "$out/bin/DevPod Desktop"
       ''
       + lib.optionalString stdenv.hostPlatform.isLinux ''
         # replace sidecar binary with symlink
         ln -sf ${lib.getExe devpod} "$out/bin/devpod-cli"
 
         # set up scheme handling
-        desktop-file-edit "$out/share/applications/dev-pod.desktop" \
-          --set-key="Exec"     --set-value="dev-pod %u" \
+        desktop-file-edit "$out/share/applications/DevPod.desktop" \
+          --set-key="Exec"     --set-value="\"DevPod Desktop\" %u" \
           --set-key="MimeType" --set-value="x-scheme-handler/devpod"
+
+        # whitespace in the icon name causes gtk-update-icon-cache to fail
+        desktop-file-edit "$out/share/applications/DevPod.desktop" \
+          --set-key="Icon"     --set-value="DevPod-Desktop"
+
+        for dir in "$out"/share/icons/hicolor/*/apps; do
+          mv "$dir/DevPod Desktop.png" "$dir/DevPod-Desktop.png"
+        done
       ''
       + ''
         # propagate the `devpod` command
@@ -161,11 +178,11 @@ let
     dontWrapGApps = true;
 
     postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-      wrapGApp "$out/bin/dev-pod"
+      wrapGApp "$out/bin/DevPod Desktop"
     '';
 
     meta = meta // {
-      mainProgram = "dev-pod";
+      mainProgram = "DevPod Desktop";
       platforms = lib.platforms.linux ++ lib.platforms.darwin;
     };
   };
diff --git a/pkgs/development/tools/devpod/exit-update-checker-loop.patch b/pkgs/development/tools/devpod/exit-update-checker-loop.patch
new file mode 100644
index 000000000000..39080eca1af7
--- /dev/null
+++ b/pkgs/development/tools/devpod/exit-update-checker-loop.patch
@@ -0,0 +1,13 @@
+diff --git a/src-tauri/src/updates.rs b/src-tauri/src/updates.rs
+index 51b8c41..9cc954d 100644
+--- a/src-tauri/src/updates.rs
++++ b/src-tauri/src/updates.rs
+@@ -176,7 +176,7 @@ impl<'a> UpdateHelper<'a> {
+             if updater.is_err() {
+                 error!("Failed to get updater");
+ 
+-                continue;
++                return;
+             }
+             info!("Attempting to check update");
+             if let Ok(update) = updater.unwrap().check().await {
