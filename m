From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xdg-desktop-portal-hyprland: move to by-name
Date: Mon, 22 Jul 2024 14:36:28 +0000
Message-ID: <329170.patch.431e28a1a2c3@nixpkgs.nixlore.dev>
In-Reply-To: <329170@nixpkgs.nixlore.dev>
References: <329170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329170/commits/431e28a1a2c3c1f1e6cbbdab89b9f3b0e62f931b
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xdg-desktop-portal-hyprland/default.nix   | 104 ------------------
 .../xdg-desktop-portal-hyprland/package.nix   | 104 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +-
 3 files changed, 105 insertions(+), 105 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix
 create mode 100644 pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix

diff --git a/pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix b/pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix
deleted file mode 100644
index aae6d6d695f3..000000000000
--- a/pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  pkg-config,
-  wayland-scanner,
-  makeWrapper,
-  wrapQtAppsHook,
-  nix-update-script,
-  hyprland-protocols,
-  hyprlang,
-  libdrm,
-  mesa,
-  pipewire,
-  qtbase,
-  qttools,
-  qtwayland,
-  sdbus-cpp,
-  systemd,
-  wayland,
-  wayland-protocols,
-  hyprland,
-  hyprpicker,
-  slurp,
-}:
-stdenv.mkDerivation (self: {
-  pname = "xdg-desktop-portal-hyprland";
-  version = "1.3.2";
-
-  src = fetchFromGitHub {
-    owner = "hyprwm";
-    repo = "xdg-desktop-portal-hyprland";
-    rev = "v${self.version}";
-    hash = "sha256-KsX7sAwkEFpXiwyjt0HGTnnrUU58wW1jlzj5IA/LRz8=";
-  };
-
-  patches = [
-    # TODO: remove on next upgrade
-    (fetchpatch {
-      name = "fix-compilation-pipewire-1.2.0.patch";
-      url = "https://github.com/hyprwm/xdg-desktop-portal-hyprland/commit/c5b30938710d6c599f3f5cd99a3ffac35381fb0f.patch";
-      hash = "sha256-f9OgW9tLuGuHXYH6bR1Y+CEuBPHOhRiHfEPebJzlwK8=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wayland-scanner
-    makeWrapper
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    hyprland-protocols
-    hyprlang
-    libdrm
-    mesa
-    pipewire
-    qtbase
-    qttools
-    qtwayland
-    sdbus-cpp
-    systemd
-    wayland
-    wayland-protocols
-  ];
-
-  dontWrapQtApps = true;
-
-  postInstall = ''
-    wrapProgramShell $out/bin/hyprland-share-picker \
-      "''${qtWrapperArgs[@]}" \
-      --prefix PATH ":" ${
-        lib.makeBinPath [
-          slurp
-          hyprland
-        ]
-      }
-
-    wrapProgramShell $out/libexec/xdg-desktop-portal-hyprland \
-      --prefix PATH ":" ${
-        lib.makeBinPath [
-          (placeholder "out")
-          hyprpicker
-        ]
-      }
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    homepage = "https://github.com/hyprwm/xdg-desktop-portal-hyprland";
-    description = "xdg-desktop-portal backend for Hyprland";
-    mainProgram = "hyprland-share-picker";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ fufexan ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix
new file mode 100644
index 000000000000..aae6d6d695f3
--- /dev/null
+++ b/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  pkg-config,
+  wayland-scanner,
+  makeWrapper,
+  wrapQtAppsHook,
+  nix-update-script,
+  hyprland-protocols,
+  hyprlang,
+  libdrm,
+  mesa,
+  pipewire,
+  qtbase,
+  qttools,
+  qtwayland,
+  sdbus-cpp,
+  systemd,
+  wayland,
+  wayland-protocols,
+  hyprland,
+  hyprpicker,
+  slurp,
+}:
+stdenv.mkDerivation (self: {
+  pname = "xdg-desktop-portal-hyprland";
+  version = "1.3.2";
+
+  src = fetchFromGitHub {
+    owner = "hyprwm";
+    repo = "xdg-desktop-portal-hyprland";
+    rev = "v${self.version}";
+    hash = "sha256-KsX7sAwkEFpXiwyjt0HGTnnrUU58wW1jlzj5IA/LRz8=";
+  };
+
+  patches = [
+    # TODO: remove on next upgrade
+    (fetchpatch {
+      name = "fix-compilation-pipewire-1.2.0.patch";
+      url = "https://github.com/hyprwm/xdg-desktop-portal-hyprland/commit/c5b30938710d6c599f3f5cd99a3ffac35381fb0f.patch";
+      hash = "sha256-f9OgW9tLuGuHXYH6bR1Y+CEuBPHOhRiHfEPebJzlwK8=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wayland-scanner
+    makeWrapper
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    hyprland-protocols
+    hyprlang
+    libdrm
+    mesa
+    pipewire
+    qtbase
+    qttools
+    qtwayland
+    sdbus-cpp
+    systemd
+    wayland
+    wayland-protocols
+  ];
+
+  dontWrapQtApps = true;
+
+  postInstall = ''
+    wrapProgramShell $out/bin/hyprland-share-picker \
+      "''${qtWrapperArgs[@]}" \
+      --prefix PATH ":" ${
+        lib.makeBinPath [
+          slurp
+          hyprland
+        ]
+      }
+
+    wrapProgramShell $out/libexec/xdg-desktop-portal-hyprland \
+      --prefix PATH ":" ${
+        lib.makeBinPath [
+          (placeholder "out")
+          hyprpicker
+        ]
+      }
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    homepage = "https://github.com/hyprwm/xdg-desktop-portal-hyprland";
+    description = "xdg-desktop-portal backend for Hyprland";
+    mainProgram = "hyprland-share-picker";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fufexan ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cad427f99100..7afb83c548f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35135,7 +35135,7 @@ with pkgs;
 
   xdg-desktop-portal-gtk = callPackage ../development/libraries/xdg-desktop-portal-gtk { };
 
-  xdg-desktop-portal-hyprland = callPackage ../applications/window-managers/hyprwm/xdg-desktop-portal-hyprland {
+  xdg-desktop-portal-hyprland = callPackage ../by-name/xd/xdg-desktop-portal-hyprland/package.nix {
     inherit (qt6) qtbase qttools qtwayland wrapQtAppsHook;
   };
 
