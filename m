From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mousecape: move to by-name/mo
Date: Wed, 27 Mar 2024 18:55:28 +0000
Message-ID: <299559.patch.77a9cae7754d@nixpkgs.nixlore.dev>
In-Reply-To: <299559@nixpkgs.nixlore.dev>
References: <299559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299559/commits/77a9cae7754dd45b4cd5169cab39544f1ddbb418
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Previously package resided in darwin/mousecape due to confusion, this
  breaks the pkgs category hierarchy as mentioned by
  https://github.com/NixOS/nixpkgs/pull/299032#issuecomment-2021684755
- Also switched to using fetchzip
- Fixed maintainer name

(cherry picked from commit ba1834b908cfc37e13e60d1eebafbbfe0519b4ff)
---
 pkgs/by-name/mo/mousecape/package.nix         | 33 ++++++++++++++++
 pkgs/os-specific/darwin/mousecape/default.nix | 38 -------------------
 2 files changed, 33 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/mo/mousecape/package.nix
 delete mode 100644 pkgs/os-specific/darwin/mousecape/default.nix

diff --git a/pkgs/by-name/mo/mousecape/package.nix b/pkgs/by-name/mo/mousecape/package.nix
new file mode 100644
index 000000000000..7604b360dd65
--- /dev/null
+++ b/pkgs/by-name/mo/mousecape/package.nix
@@ -0,0 +1,33 @@
+{ lib
+, stdenvNoCC
+, fetchzip
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "mousecape";
+  version = "1813";
+
+  src = fetchzip {
+    url = "https://github.com/alexzielenski/Mousecape/releases/download/${finalAttrs.version}/Mousecape_${finalAttrs.version}.zip";
+    hash = "sha256-VjbvrXfsRFpbTJfIHFvyCxRdDcGNv0zzLToWn7lyLM8=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications/Mousecape.app
+    cp -R . $out/Applications/Mousecape.app/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A cursor manager for macOS built using private, nonintrusive CoreGraphics APIs";
+    homepage = "https://github.com/alexzielenski/Mousecape";
+    license = with lib; licenses.free;
+    maintainers = with lib; with maintainers; [ donteatoreo ];
+    platforms = with lib; platforms.darwin;
+    sourceProvenance = with lib; with sourceTypes; [ binaryNativeCode ];
+  };
+})
+
diff --git a/pkgs/os-specific/darwin/mousecape/default.nix b/pkgs/os-specific/darwin/mousecape/default.nix
deleted file mode 100644
index 39ee1e5ca072..000000000000
--- a/pkgs/os-specific/darwin/mousecape/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchurl
-, unzip
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "mousecape";
-  version = "1813";
-
-  src = fetchurl {
-    url = "https://github.com/alexzielenski/Mousecape/releases/download/${finalAttrs.version}/Mousecape_${finalAttrs.version}.zip";
-    hash = "sha256-lp7HFGr1J+iQCUWVDplF8rFcTrGf+DX4baYzLsUi/9I=";
-  };
-
-  sourceRoot = ".";
-
-  nativeBuildInputs = [ unzip ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/Applications
-    mv Mousecape.app $out/Applications
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "A cursor manager for macOS built using private, nonintrusive CoreGraphics APIs";
-    homepage = "https://github.com/alexzielenski/Mousecape";
-    license = with lib; licenses.free;
-    maintainers = with lib; with maintainers; [ DontEatOreo ];
-    platforms = with lib; platforms.darwin;
-    sourceProvenance = with lib; with sourceTypes; [ binaryNativeCode ];
-  };
-})
-
