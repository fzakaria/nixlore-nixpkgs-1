From: "Youwen Wu" <youwenw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprlandPlugins.hyprslidr: init at 0-unstable-2025-05-16
Date: Sat, 17 May 2025 05:53:28 +0000
Message-ID: <407819.patch.8d588f5f5cee@nixpkgs.nixlore.dev>
In-Reply-To: <407819@nixpkgs.nixlore.dev>
References: <407819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407819/commits/8d588f5f5cee7b29a048c7f9af802ca4e24d468b
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprslidr.nix

Co-authored-by: Joe Doe <austomus.minecraft@gmail.com>

fix: add patch to make it load
---
 .../hyprwm/hyprland-plugins/default.nix       |  1 +
 .../hyprland-plugins/hyprslidr-fix.patch      | 16 ++++++++
 .../hyprwm/hyprland-plugins/hyprslidr.nix     | 40 +++++++++++++++++++
 3 files changed, 57 insertions(+)
 create mode 100644 pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprslidr-fix.patch
 create mode 100644 pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprslidr.nix

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
index da2b2cbd51af..32e8e3d6672d 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
@@ -33,6 +33,7 @@ let
     } # Added 2025-05-09
     { hyprspace = import ./hyprspace.nix; }
     { hyprsplit = import ./hyprsplit.nix; }
+    { hyprslidr = import ./hyprslidr.nix; }
     (import ./hyprland-plugins.nix)
   ];
 in
diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprslidr-fix.patch b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprslidr-fix.patch
new file mode 100644
index 000000000000..763fa2afaa00
--- /dev/null
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprslidr-fix.patch
@@ -0,0 +1,16 @@
+diff --git a/src/Slider.cpp b/src/Slider.cpp
+index 78fb8a1..2567403 100644
+--- a/src/Slider.cpp
++++ b/src/Slider.cpp
+@@ -48,6 +48,11 @@ void WinStack::focusWindow(PHLWINDOW w) {
+     }
+ }
+ 
++bool WinStack::toggleFullscreenActiveWindow() {
++    g_pCompositor->setWindowFullscreenInternal(stack[act_idx], FSMODE_FULLSCREEN);
++    return stack[act_idx]->isFullscreen();
++}
++
+ bool WinStack::isFullscreenActiveWindow() {
+     return stack[act_idx]->isFullscreen();
+ }
diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprslidr.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprslidr.nix
new file mode 100644
index 000000000000..a5ba2765280e
--- /dev/null
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprslidr.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitLab,
+  hyprland,
+  mkHyprlandPlugin,
+  nix-update-script,
+}:
+mkHyprlandPlugin hyprland {
+  pluginName = "hyprslidr";
+  version = "0-unstable-2025-05-16";
+
+  src = fetchFromGitLab {
+    owner = "magus";
+    repo = "hyprslidr";
+    rev = "d0e0ba745df8e1ce17f58a4cac0072db7d85ab77";
+    hash = "sha256-TTxBjRYyI/JsmrFCAz0UNrpKbLxGm6SQvPj8LrDSKvI=";
+  };
+
+  # allows it to load in 0.49.1
+  patches = [ ./hyprslidr-fix.patch ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    mv ./hyprslidr.so $out/lib/libhyprslidr.so
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "A Hyprland plugin for a sliding window layout. Inspired by PaperWM.";
+    homepage = "https://gitlab.com/magus/hyprslidr";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ youwen5 ];
+    platforms = lib.platforms.linux;
+  };
+}
