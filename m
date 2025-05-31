From: "arminius-smh" <armin@sprejz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hyprswitch: rename to hyprshell
Date: Sat, 31 May 2025 22:14:47 +0000
Message-ID: <412775.patch.c27ca7e237f6@nixpkgs.nixlore.dev>
In-Reply-To: <412775@nixpkgs.nixlore.dev>
References: <412775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412775/commits/c27ca7e237f647c70fdb3bbe2b7a51feaa1b8f8c
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprshell/package.nix  | 41 ++++++++++++++++++++++++++
 pkgs/by-name/hy/hyprswitch/package.nix | 41 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 3 files changed, 42 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/hy/hyprshell/package.nix
 delete mode 100644 pkgs/by-name/hy/hyprswitch/package.nix

diff --git a/pkgs/by-name/hy/hyprshell/package.nix b/pkgs/by-name/hy/hyprshell/package.nix
new file mode 100644
index 000000000000..aa5737abee5c
--- /dev/null
+++ b/pkgs/by-name/hy/hyprshell/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook4,
+  gtk4-layer-shell,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hyprshell";
+  version = "3.3.2";
+
+  src = fetchFromGitHub {
+    owner = "H3rmt";
+    repo = "hyprswitch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cmo544QvdacVTHPqmc6er4xnSSc63e6Z71BS0FxSklE=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-DEifup2oAcqZplx2JoN3hkP1VmxwYVFS8ZqfpR80baA=";
+
+  nativeBuildInputs = [
+    wrapGAppsHook4
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtk4-layer-shell
+  ];
+
+  meta = {
+    description = "CLI/GUI that allows switching between windows in Hyprland";
+    mainProgram = "hyprshell";
+    homepage = "https://github.com/H3rmt/hyprswitch";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ arminius-smh ];
+  };
+})
diff --git a/pkgs/by-name/hy/hyprswitch/package.nix b/pkgs/by-name/hy/hyprswitch/package.nix
deleted file mode 100644
index 0eb1b46fc724..000000000000
--- a/pkgs/by-name/hy/hyprswitch/package.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  wrapGAppsHook4,
-  gtk4-layer-shell,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "hyprswitch";
-  version = "3.3.2";
-
-  src = fetchFromGitHub {
-    owner = "H3rmt";
-    repo = "hyprswitch";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-cmo544QvdacVTHPqmc6er4xnSSc63e6Z71BS0FxSklE=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-DEifup2oAcqZplx2JoN3hkP1VmxwYVFS8ZqfpR80baA=";
-
-  nativeBuildInputs = [
-    wrapGAppsHook4
-    pkg-config
-  ];
-
-  buildInputs = [
-    gtk4-layer-shell
-  ];
-
-  meta = {
-    description = "CLI/GUI that allows switching between windows in Hyprland";
-    mainProgram = "hyprswitch";
-    homepage = "https://github.com/H3rmt/hyprswitch";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ arminius-smh ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 761f9ec1c342..3b8f878aef6f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -881,6 +881,7 @@ mapAliases {
   hyenae = throw "hyenae has been removed because it fails to build and was unmaintained for 15 years"; # Added 2025-04-04
   hyprgui = throw "hyprgui has been removed as the repository is deleted"; # Added 2024-12-27
   hyprlauncher = throw "hyprlauncher has been removed as the repository is deleted"; # Added 2024-12-27
+  hyprswitch = throw "hyprswitch has been renamed to hyprshell"; # Added 2025-06-01
   hyprwall = throw "hyprwall has been removed as the repository is deleted"; # Added 2024-12-27
 
   ### I ###
