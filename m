From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] raycast: move to `pkgs/by-name`
Date: Fri, 01 Nov 2024 18:40:06 +0000
Message-ID: <352954.patch.afcf33777529@nixpkgs.nixlore.dev>
In-Reply-To: <352954@nixpkgs.nixlore.dev>
References: <352954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352954/commits/afcf337775298f4c0da03a2d1b08dcd5a0e8d382
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eff46693028bfae03145c95334f5f3e13560420a)
---
 pkgs/by-name/ra/raycast/package.nix         | 69 +++++++++++++++++++++
 pkgs/os-specific/darwin/raycast/default.nix | 69 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 69 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/ra/raycast/package.nix
 delete mode 100644 pkgs/os-specific/darwin/raycast/default.nix

diff --git a/pkgs/by-name/ra/raycast/package.nix b/pkgs/by-name/ra/raycast/package.nix
new file mode 100644
index 000000000000..03003c5a4b43
--- /dev/null
+++ b/pkgs/by-name/ra/raycast/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  writeShellApplication,
+  curl,
+  jq,
+  common-updater-scripts,
+  undmg,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "raycast";
+  version = "1.84.8";
+
+  src = fetchurl {
+    name = "Raycast.dmg";
+    url = "https://releases.raycast.com/releases/${finalAttrs.version}/download?build=universal";
+    hash = "sha256-MSxscz2c5eNfdlWxn8sEVtqg2iXlPnIfJHnaiMvwtgY=";
+  };
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = "Raycast.app";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications/Raycast.app
+    cp -R . $out/Applications/Raycast.app
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "raycast-update-script";
+    runtimeInputs = [
+      curl
+      jq
+      common-updater-scripts
+    ];
+    text = ''
+      url=$(curl --silent "https://releases.raycast.com/releases/latest?build=universal")
+      version=$(echo "$url" | jq -r '.version')
+      update-source-version raycast "$version" --file=./pkgs/os-specific/darwin/raycast/default.nix
+    '';
+  });
+
+  meta = {
+    description = "Control your tools with a few keystrokes";
+    homepage = "https://raycast.app/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      lovesegfault
+      stepbrobd
+      donteatoreo
+    ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/os-specific/darwin/raycast/default.nix b/pkgs/os-specific/darwin/raycast/default.nix
deleted file mode 100644
index 03003c5a4b43..000000000000
--- a/pkgs/os-specific/darwin/raycast/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  writeShellApplication,
-  curl,
-  jq,
-  common-updater-scripts,
-  undmg,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "raycast";
-  version = "1.84.8";
-
-  src = fetchurl {
-    name = "Raycast.dmg";
-    url = "https://releases.raycast.com/releases/${finalAttrs.version}/download?build=universal";
-    hash = "sha256-MSxscz2c5eNfdlWxn8sEVtqg2iXlPnIfJHnaiMvwtgY=";
-  };
-
-  dontPatch = true;
-  dontConfigure = true;
-  dontBuild = true;
-  dontFixup = true;
-
-  nativeBuildInputs = [ undmg ];
-
-  sourceRoot = "Raycast.app";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/Applications/Raycast.app
-    cp -R . $out/Applications/Raycast.app
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = lib.getExe (writeShellApplication {
-    name = "raycast-update-script";
-    runtimeInputs = [
-      curl
-      jq
-      common-updater-scripts
-    ];
-    text = ''
-      url=$(curl --silent "https://releases.raycast.com/releases/latest?build=universal")
-      version=$(echo "$url" | jq -r '.version')
-      update-source-version raycast "$version" --file=./pkgs/os-specific/darwin/raycast/default.nix
-    '';
-  });
-
-  meta = {
-    description = "Control your tools with a few keystrokes";
-    homepage = "https://raycast.app/";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      lovesegfault
-      stepbrobd
-      donteatoreo
-    ];
-    platforms = [
-      "aarch64-darwin"
-      "x86_64-darwin"
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39aac77560e1..564e1b5bbc57 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37155,8 +37155,6 @@ with pkgs;
 
   raylib-games = callPackage ../games/raylib-games { };
 
-  raycast = callPackage ../os-specific/darwin/raycast { };
-
   redeclipse = callPackage ../games/redeclipse { };
 
   rftg = callPackage ../games/rftg { };
