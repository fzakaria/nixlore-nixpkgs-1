From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] miriway: Move to by-name
Date: Wed, 02 Oct 2024 12:23:43 +0000
Message-ID: <345920.patch.cb53ffd4d40f@nixpkgs.nixlore.dev>
In-Reply-To: <345920@nixpkgs.nixlore.dev>
References: <345920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345920/commits/cb53ffd4d40f469d13d7272f4efb8dbf381c4586
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/miriway/default.nix       | 73 -------------------
 pkgs/by-name/mi/miriway/package.nix           | 73 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 73 insertions(+), 75 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/miriway/default.nix
 create mode 100644 pkgs/by-name/mi/miriway/package.nix

diff --git a/pkgs/applications/window-managers/miriway/default.nix b/pkgs/applications/window-managers/miriway/default.nix
deleted file mode 100644
index 9ae59bf05347..000000000000
--- a/pkgs/applications/window-managers/miriway/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  gitUpdater,
-  nixosTests,
-  cmake,
-  pkg-config,
-  mir,
-  libxkbcommon,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "miriway";
-  version = "24.09";
-
-  src = fetchFromGitHub {
-    owner = "Miriway";
-    repo = "Miriway";
-    rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-/0txc9ynC3rj9tbHwYNlDe2C1DlmjoE2Q2/uoBz2GFg=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    mir
-    libxkbcommon
-  ];
-
-  passthru = {
-    updateScript = gitUpdater { rev-prefix = "v"; };
-    providedSessions = [ "miriway" ];
-    tests = {
-      inherit (nixosTests) miriway;
-    };
-  };
-
-  meta = {
-    description = "Mir based Wayland compositor";
-    longDescription = ''
-      Miriway is a starting point for creating a Wayland based desktop environment using Mir.
-
-      At the core of Miriway is miriway-shell, a Mir based Wayland compositor that provides:
-
-      - A "floating windows" window managament policy;
-      - Support for Wayland (and via Xwayland) X11 applications;
-      - Dynamic workspaces;
-      - Additional Wayland support for "shell components" such as panels and docs; and,
-      - Configurable shortcuts for launching standard apps such as launcher and terminal emulator.
-
-      In addition to miriway-shell, Miriway has:
-
-      - A "terminal emulator finder" script miriway-terminal, that works with most terminal emulators;
-      - A launch script miriway to simplify starting Miriway;
-      - A default configuration file miriway-shell.config; and,
-      - A greeter configuration miriway.desktop so Miriway can be selected at login
-
-      Miriway has been tested with shell components from several desktop environments and there are notes on
-      enabling these in miriway-shell.config.
-    '';
-    homepage = "https://github.com/Miriway/Miriway";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
-    mainProgram = "miriway";
-    maintainers = with lib.maintainers; [ OPNA2608 ];
-  };
-})
diff --git a/pkgs/by-name/mi/miriway/package.nix b/pkgs/by-name/mi/miriway/package.nix
new file mode 100644
index 000000000000..9ae59bf05347
--- /dev/null
+++ b/pkgs/by-name/mi/miriway/package.nix
@@ -0,0 +1,73 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  nixosTests,
+  cmake,
+  pkg-config,
+  mir,
+  libxkbcommon,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "miriway";
+  version = "24.09";
+
+  src = fetchFromGitHub {
+    owner = "Miriway";
+    repo = "Miriway";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-/0txc9ynC3rj9tbHwYNlDe2C1DlmjoE2Q2/uoBz2GFg=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    mir
+    libxkbcommon
+  ];
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+    providedSessions = [ "miriway" ];
+    tests = {
+      inherit (nixosTests) miriway;
+    };
+  };
+
+  meta = {
+    description = "Mir based Wayland compositor";
+    longDescription = ''
+      Miriway is a starting point for creating a Wayland based desktop environment using Mir.
+
+      At the core of Miriway is miriway-shell, a Mir based Wayland compositor that provides:
+
+      - A "floating windows" window managament policy;
+      - Support for Wayland (and via Xwayland) X11 applications;
+      - Dynamic workspaces;
+      - Additional Wayland support for "shell components" such as panels and docs; and,
+      - Configurable shortcuts for launching standard apps such as launcher and terminal emulator.
+
+      In addition to miriway-shell, Miriway has:
+
+      - A "terminal emulator finder" script miriway-terminal, that works with most terminal emulators;
+      - A launch script miriway to simplify starting Miriway;
+      - A default configuration file miriway-shell.config; and,
+      - A greeter configuration miriway.desktop so Miriway can be selected at login
+
+      Miriway has been tested with shell components from several desktop environments and there are notes on
+      enabling these in miriway-shell.config.
+    '';
+    homepage = "https://github.com/Miriway/Miriway";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    mainProgram = "miriway";
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12aace53e661..221dfc3c9182 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25020,8 +25020,6 @@ with pkgs;
     mir
     mir_2_15;
 
-  miriway = callPackage ../applications/window-managers/miriway { };
-
   icinga2 = callPackage ../servers/monitoring/icinga2 { };
 
   icinga2-agent = callPackage ../servers/monitoring/icinga2 {
