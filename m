From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] budgie-media-player-applet: move from budgiePlugins scope to top-level
Date: Mon, 15 Jul 2024 15:38:11 +0000
Message-ID: <327402.patch.cb1ef2ba8b65@nixpkgs.nixlore.dev>
In-Reply-To: <327402@nixpkgs.nixlore.dev>
References: <327402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327402/commits/cb1ef2ba8b65b95a6d4a2376e6f2ec81d08c3be8
X-GitHub-Login: Montmorency
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bu/budgie-media-player-applet/package.nix | 51 +++++++++++++++++++
 .../budgie-media-player-applet/default.nix    | 51 -------------------
 pkgs/desktops/budgie/plugins/default.nix      |  1 -
 3 files changed, 51 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/bu/budgie-media-player-applet/package.nix
 delete mode 100644 pkgs/desktops/budgie/plugins/budgie-media-player-applet/default.nix

diff --git a/pkgs/by-name/bu/budgie-media-player-applet/package.nix b/pkgs/by-name/bu/budgie-media-player-applet/package.nix
new file mode 100644
index 000000000000..37e2429ac2c7
--- /dev/null
+++ b/pkgs/by-name/bu/budgie-media-player-applet/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  glib,
+  meson,
+  ninja,
+  python3Packages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "budgie-media-player-applet";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "zalesyc";
+    repo = "budgie-media-player-applet";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-E4aD7/SJNvWe6B3iX8fUZeZj14+uxjn0s+30BhU0dxE=";
+  };
+
+  nativeBuildInputs = [
+    glib # glib-compile-schemas
+    meson
+    ninja
+    python3Packages.wrapPython
+  ];
+
+  pythonPath = with python3Packages; [
+    pillow
+    requests
+  ];
+
+  postPatch = ''
+    substituteInPlace meson.build --replace-fail "/usr" "$out"
+    substituteInPlace meson_post_install.py --replace-fail '"/", "usr"' "\"$out\""
+  '';
+
+  postFixup = ''
+    buildPythonPath "$out $pythonPath"
+    patchPythonScript "$out/lib/budgie-desktop/plugins/budgie-media-player-applet/applet.py"
+  '';
+
+  meta = {
+    description = "Media Control Applet for the Budgie Panel";
+    homepage = "https://github.com/zalesyc/budgie-media-player-applet";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = lib.teams.budgie.members;
+  };
+})
diff --git a/pkgs/desktops/budgie/plugins/budgie-media-player-applet/default.nix b/pkgs/desktops/budgie/plugins/budgie-media-player-applet/default.nix
deleted file mode 100644
index 37e2429ac2c7..000000000000
--- a/pkgs/desktops/budgie/plugins/budgie-media-player-applet/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  glib,
-  meson,
-  ninja,
-  python3Packages,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "budgie-media-player-applet";
-  version = "1.0.1";
-
-  src = fetchFromGitHub {
-    owner = "zalesyc";
-    repo = "budgie-media-player-applet";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-E4aD7/SJNvWe6B3iX8fUZeZj14+uxjn0s+30BhU0dxE=";
-  };
-
-  nativeBuildInputs = [
-    glib # glib-compile-schemas
-    meson
-    ninja
-    python3Packages.wrapPython
-  ];
-
-  pythonPath = with python3Packages; [
-    pillow
-    requests
-  ];
-
-  postPatch = ''
-    substituteInPlace meson.build --replace-fail "/usr" "$out"
-    substituteInPlace meson_post_install.py --replace-fail '"/", "usr"' "\"$out\""
-  '';
-
-  postFixup = ''
-    buildPythonPath "$out $pythonPath"
-    patchPythonScript "$out/lib/budgie-desktop/plugins/budgie-media-player-applet/applet.py"
-  '';
-
-  meta = {
-    description = "Media Control Applet for the Budgie Panel";
-    homepage = "https://github.com/zalesyc/budgie-media-player-applet";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = lib.teams.budgie.members;
-  };
-})
diff --git a/pkgs/desktops/budgie/plugins/default.nix b/pkgs/desktops/budgie/plugins/default.nix
index 885e7c01bb67..66d60303d55a 100644
--- a/pkgs/desktops/budgie/plugins/default.nix
+++ b/pkgs/desktops/budgie/plugins/default.nix
@@ -1,5 +1,4 @@
 { callPackage }:
 {
-  budgie-media-player-applet = callPackage ./budgie-media-player-applet { };
   budgie-user-indicator-redux = callPackage ./budgie-user-indicator-redux { };
 }
