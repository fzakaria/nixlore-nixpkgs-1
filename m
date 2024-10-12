From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: add darwin support
Date: Sat, 12 Oct 2024 22:49:44 +0000
Message-ID: <348165.patch.94efc3271543@nixpkgs.nixlore.dev>
In-Reply-To: <348165@nixpkgs.nixlore.dev>
References: <348165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348165/commits/94efc3271543f5d896e56b076a5f7d271eaf6548
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../signal-desktop/default.nix                |  2 +
 .../signal-desktop/generic.nix                |  2 +-
 .../signal-desktop/signal-desktop-darwin.nix  | 61 +++++++++++++++++++
 .../signal-desktop/update.sh                  |  6 ++
 4 files changed, 70 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-darwin.nix

diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
index 57185f5e42e5..f7a3a80dff62 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
@@ -3,6 +3,8 @@
   signal-desktop =
     if hostPlatform.system == "aarch64-linux" then
       callPackage ./signal-desktop-aarch64.nix { }
+    else if hostPlatform.isDarwin then
+      callPackage ./signal-desktop-darwin.nix { }
     else
       callPackage ./signal-desktop.nix { };
   signal-desktop-beta = (callPackage ./signal-desktop-beta.nix { }).overrideAttrs (old: {
diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
index 97abf0e749f6..85e9b9c9f667 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
@@ -273,7 +273,7 @@ stdenv.mkDerivation rec {
       emily
     ];
     mainProgram = pname;
-    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 }
diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-darwin.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-darwin.nix
new file mode 100644
index 000000000000..01a0aaff1eee
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-darwin.nix
@@ -0,0 +1,61 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  _7zz,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "signal-desktop";
+  version = "7.28.0";
+
+  src = fetchurl {
+    url = "https://updates.signal.org/desktop/signal-desktop-mac-universal-${finalAttrs.version}.dmg";
+    hash = "sha256-yPObHZPCXRycuf9VexooWkXDJLReEiTuFSmCxlHA/OU=";
+  };
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ _7zz ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r Signal.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript.command = [ ./update.sh ];
+  };
+
+  meta = {
+    description = "Private, simple, and secure messenger";
+    longDescription = ''
+      Signal Desktop is an Electron application that links with your
+      "Signal Android" or "Signal iOS" app.
+    '';
+    homepage = "https://signal.org/";
+    downloadPage = "https://signal.org/download/macos/";
+    changelog = "https://github.com/signalapp/Signal-Desktop/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      agpl3Only
+
+      # Various npm packages
+      free
+
+      # has non-redistributable Apple emoji packaged, see main derivation
+      unfree
+    ];
+    maintainers = with lib.maintainers; [ nickhu ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/update.sh b/pkgs/applications/networking/instant-messengers/signal-desktop/update.sh
index 37c0f33d12f7..1c5f2386da29 100755
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/update.sh
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/update.sh
@@ -26,6 +26,12 @@ signal-desktop)
     --system aarch64-linux \
     --override-filename "$SCRIPT_DIR/signal-desktop-aarch64.nix" \
     signal-desktop
+
+  echo "Updating signal-desktop for darwin"
+  nix-update --version "$latestVersion" \
+    --system aarch64-darwin \
+    --override-filename "$SCRIPT_DIR/signal-desktop-darwin.nix" \
+    signal-desktop
   ;;
 signal-desktop-beta)
   latestTagBeta=$(curl_github https://api.github.com/repos/signalapp/Signal-Desktop/releases | jq -r ".[0].tag_name")
