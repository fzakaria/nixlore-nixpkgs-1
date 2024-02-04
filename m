From: "lactose" <juuyokka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: init darwin at 7.5.1
Date: Sun, 04 Feb 2024 00:45:31 +0000
Message-ID: <286188.patch.0b2c556b0dfd@nixpkgs.nixlore.dev>
In-Reply-To: <286188@nixpkgs.nixlore.dev>
References: <286188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286188/commits/0b2c556b0dfde3f886394074e16d180da84f7559
X-GitHub-Login: juuyokka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../signal-desktop/default.nix                |  8 +++---
 .../signal-desktop/generic.nix                | 25 +++++++++++++------
 .../signal-desktop-aarch64-darwin.nix         |  8 ++++++
 .../signal-desktop-aarch64-linux.nix          |  8 ++++++
 .../signal-desktop/signal-desktop-aarch64.nix |  8 ------
 .../signal-desktop-x86_64-darwin.nix          |  8 ++++++
 .../signal-desktop-x86_64-linux.nix           |  8 ++++++
 .../signal-desktop/signal-desktop.nix         |  8 ------
 .../signal-desktop/update.sh                  | 18 ++++++++++---
 9 files changed, 67 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-aarch64-darwin.nix
 create mode 100644 pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-aarch64-linux.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-aarch64.nix
 create mode 100644 pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-x86_64-darwin.nix
 create mode 100644 pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-x86_64-linux.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop.nix
 mode change 100755 => 100644 pkgs/applications/networking/instant-messengers/signal-desktop/update.sh

diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
index 364843e7bfa8..24f868406488 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
@@ -1,6 +1,4 @@
-{ hostPlatform, callPackage }: {
-  signal-desktop = if hostPlatform.system == "aarch64-linux"
-    then callPackage ./signal-desktop-aarch64.nix { }
-    else callPackage ./signal-desktop.nix { };
-  signal-desktop-beta = callPackage ./signal-desktop-beta.nix{ };
+{ targetPlatform, callPackage }: {
+  signal-desktop = callPackage ./signal-desktop-${targetPlatform.system}.nix { };
+  signal-desktop-beta = callPackage ./signal-desktop-beta.nix { };
 }
diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
index e8518c310a7c..4ea612e22238 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
@@ -3,6 +3,7 @@
 , fetchurl
 , autoPatchelfHook
 , dpkg
+, undmg
 , wrapGAppsHook
 , makeWrapper
 , nixosTests
@@ -72,13 +73,13 @@ in stdenv.mkDerivation rec {
     inherit url hash;
   };
 
-  nativeBuildInputs = [
+  nativeBuildInputs = lib.optionals stdenv.isLinux [
     autoPatchelfHook
     dpkg
     (wrapGAppsHook.override { inherit makeWrapper; })
-  ];
+  ] ++ lib.optional stdenv.isDarwin undmg;
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.isLinux [
     alsa-lib
     at-spi2-atk
     at-spi2-core
@@ -115,7 +116,7 @@ in stdenv.mkDerivation rec {
     xorg.libxshmfence
   ];
 
-  runtimeDependencies = [
+  runtimeDependencies = lib.optionals stdenv.isLinux [
     (lib.getLib systemd)
     libappindicator-gtk3
     libnotify
@@ -126,12 +127,12 @@ in stdenv.mkDerivation rec {
     wayland
   ];
 
-  unpackPhase = "dpkg-deb -x $src .";
+  unpackPhase = if stdenv.isLinux then "dpkg-deb -x $src ." else "undmg $src";
 
   dontBuild = true;
   dontConfigure = true;
 
-  installPhase = ''
+  installPhase = if stdenv.isLinux then ''
     runHook preInstall
 
     mkdir -p $out/lib
@@ -146,10 +147,18 @@ in stdenv.mkDerivation rec {
     # Create required symlinks:
     ln -s libGLESv2.so "$out/lib/${dir}/libGLESv2.so.2"
 
+    runHook postInstall
+  ''
+  else ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    mv Signal.app $out/Applications
+
     runHook postInstall
   '';
 
-  preFixup = ''
+  preFixup = lib.optionalString stdenv.isLinux ''
     gappsWrapperArgs+=(
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
       --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
@@ -182,7 +191,7 @@ in stdenv.mkDerivation rec {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ eclairevoyant mic92 equirosa urandom bkchr ];
     mainProgram = pname;
-    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 }
diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-aarch64-darwin.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-aarch64-darwin.nix
new file mode 100644
index 000000000000..2d30b6f0c4e5
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-aarch64-darwin.nix
@@ -0,0 +1,8 @@
+{ callPackage }:
+callPackage ./generic.nix { } rec {
+  pname = "signal-desktop";
+  dir = "Signal";
+  version = "7.5.1";
+  url = "https://updates.signal.org/desktop/signal-desktop-mac-arm64-${version}.dmg";
+  hash = "sha256-q3+v5u//niA+ortlGMsNuVSJaIM72PF97NgG0yaGHlI=";
+}
diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-aarch64-linux.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-aarch64-linux.nix
new file mode 100644
index 000000000000..cccaa12cc2b0
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-aarch64-linux.nix
@@ -0,0 +1,8 @@
+{ callPackage }:
+callPackage ./generic.nix { } rec {
+  pname = "signal-desktop";
+  dir = "Signal";
+  version = "7.5.1";
+  url = "https://github.com/0mniteck/Signal-Desktop-Mobian/raw/${version}/builds/release/signal-desktop_${version}_arm64.deb";
+  hash = "sha256-X7B7eQQXTZ+ADLrrLI9XUsl7rHO9akMeW2zAgduXfLY=";
+}
diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-aarch64.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-aarch64.nix
deleted file mode 100644
index cccaa12cc2b0..000000000000
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-aarch64.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ callPackage }:
-callPackage ./generic.nix { } rec {
-  pname = "signal-desktop";
-  dir = "Signal";
-  version = "7.5.1";
-  url = "https://github.com/0mniteck/Signal-Desktop-Mobian/raw/${version}/builds/release/signal-desktop_${version}_arm64.deb";
-  hash = "sha256-X7B7eQQXTZ+ADLrrLI9XUsl7rHO9akMeW2zAgduXfLY=";
-}
diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-x86_64-darwin.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-x86_64-darwin.nix
new file mode 100644
index 000000000000..63ea5d1b896f
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-x86_64-darwin.nix
@@ -0,0 +1,8 @@
+{ callPackage }:
+callPackage ./generic.nix { } rec {
+  pname = "signal-desktop";
+  dir = "Signal";
+  version = "7.5.1";
+  url = "https://updates.signal.org/desktop/signal-desktop-mac-x64-${version}.dmg";
+  hash = "sha256-3GFGiMWYQSQX1EQPYPWikr+0iAo36KZUjsTGkR9MQdA=";
+}
diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-x86_64-linux.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-x86_64-linux.nix
new file mode 100644
index 000000000000..130508f95e30
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-x86_64-linux.nix
@@ -0,0 +1,8 @@
+{ callPackage }:
+callPackage ./generic.nix { } rec {
+  pname = "signal-desktop";
+  dir = "Signal";
+  version = "7.5.1";
+  url = "https://updates.signal.org/desktop/apt/pool/s/signal-desktop/signal-desktop_${version}_amd64.deb";
+  hash = "sha256-afKR+P2YPkv4OMIr8LzWeAMZWr0zaJ1R0BQD87gQuSk=";
+}
diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop.nix
deleted file mode 100644
index 130508f95e30..000000000000
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ callPackage }:
-callPackage ./generic.nix { } rec {
-  pname = "signal-desktop";
-  dir = "Signal";
-  version = "7.5.1";
-  url = "https://updates.signal.org/desktop/apt/pool/s/signal-desktop/signal-desktop_${version}_amd64.deb";
-  hash = "sha256-afKR+P2YPkv4OMIr8LzWeAMZWr0zaJ1R0BQD87gQuSk=";
-}
diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/update.sh b/pkgs/applications/networking/instant-messengers/signal-desktop/update.sh
old mode 100755
new mode 100644
index 37c0f33d12f7..6b0d63e76f54
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/update.sh
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/update.sh
@@ -18,13 +18,25 @@ signal-desktop)
   echo "Updating signal-desktop for x86_64-linux"
   nix-update --version "$latestVersion" \
     --system x86_64-linux \
-    --override-filename "$SCRIPT_DIR/signal-desktop.nix" \
-  signal-desktop
+    --override-filename "$SCRIPT_DIR/signal-desktop-x86_64-linux.nix" \
+    signal-desktop
 
   echo "Updating signal-desktop for aarch64-linux"
   nix-update --version "$latestVersionAarch64" \
     --system aarch64-linux \
-    --override-filename "$SCRIPT_DIR/signal-desktop-aarch64.nix" \
+    --override-filename "$SCRIPT_DIR/signal-desktop-aarch64-linux.nix" \
+    signal-desktop
+
+  echo "Updating signal-desktop for x86_64-darwin"
+  nix-update --version "$latestVersion" \
+    --system x86_64-darwin \
+    --override-filename "$SCRIPT_DIR/signal-desktop-x86_64-darwin.nix" \
+    signal-desktop
+
+  echo "Updating signal-desktop for aarch64-darwin"
+  nix-update --version "$latestVersion" \
+    --system aarch64-darwin \
+    --override-filename "$SCRIPT_DIR/signal-desktop-aarch64-darwin.nix" \
     signal-desktop
   ;;
 signal-desktop-beta)
