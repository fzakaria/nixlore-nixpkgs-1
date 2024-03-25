From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/25] budgie.budgie-extras-daemon: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:29 +0000
Message-ID: <298832.patch.ef276121d6fe@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/ef276121d6fe9d6c4e414c3e7661354d37c2c641
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 .../budgie/budgie-extras-daemon/default.nix   | 62 +++++++++++++++++++
 .../budgie-extras-daemon/fix-paths.patch      | 13 ++++
 pkgs/desktops/budgie/default.nix              |  1 +
 .../budgie/plugins/budgie-extras/default.nix  |  1 +
 4 files changed, 77 insertions(+)
 create mode 100644 pkgs/desktops/budgie/budgie-extras-daemon/default.nix
 create mode 100644 pkgs/desktops/budgie/budgie-extras-daemon/fix-paths.patch

diff --git a/pkgs/desktops/budgie/budgie-extras-daemon/default.nix b/pkgs/desktops/budgie/budgie-extras-daemon/default.nix
new file mode 100644
index 000000000000..10759b216b4f
--- /dev/null
+++ b/pkgs/desktops/budgie/budgie-extras-daemon/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, substituteAll
+, plank
+, intltool
+, meson
+, ninja
+, pkg-config
+, vala
+, gtk3
+, keybinder3
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "budgie-extras-daemon";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "UbuntuBudgie";
+    repo = "budgie-extras";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-juPUs5qtY0Sqzh+AxuuWwJL34mL4t/bTbTFmfNg2JrY=";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./fix-paths.patch;
+      inherit plank;
+    })
+  ];
+
+  nativeBuildInputs = [
+    intltool
+    meson
+    ninja
+    pkg-config
+    vala
+  ];
+
+  buildInputs = [
+    gtk3
+    keybinder3
+  ];
+
+  mesonFlags = [
+    (lib.mesonBool "build-recommended" false)
+    (lib.mesonBool "with-default-schema" false)
+    (lib.mesonBool "build-extrasdaemon" true)
+  ];
+
+  strictDeps = true;
+
+  meta = {
+    description = "Manages keyboard shortcuts delivered via .bde files for various plugins";
+    homepage = "https://github.com/UbuntuBudgie/budgie-extras";
+    changelog = "https://github.com/UbuntuBudgie/budgie-extras/blob/v${finalAttrs.version}/NEWS";
+    license = lib.licenses.gpl3Plus;
+    maintainers = lib.teams.budgie.members;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/budgie/budgie-extras-daemon/fix-paths.patch b/pkgs/desktops/budgie/budgie-extras-daemon/fix-paths.patch
new file mode 100644
index 000000000000..eed928e1228a
--- /dev/null
+++ b/pkgs/desktops/budgie/budgie-extras-daemon/fix-paths.patch
@@ -0,0 +1,13 @@
+diff --git a/budgie-extras-daemon/src/layouts.vala b/budgie-extras-daemon/src/layouts.vala
+index 56bb0cc..5f5057e 100644
+--- a/budgie-extras-daemon/src/layouts.vala
++++ b/budgie-extras-daemon/src/layouts.vala
+@@ -20,7 +20,7 @@ namespace Layouts {
+     const string plank_settings_schema="net.launchpad.plank.dock.settings";
+     const string plank_path="/net/launchpad/plank/docks/xyz/";
+     const string panel_schema="com.solus-project.budgie-panel";
+-    const string plank_global_path="/usr/share/applications/plank.desktop";
++    const string plank_global_path="@plank@/share/applications/plank.desktop";
+     const string appmenu_budgie_schema="org.ubuntubudgie.plugins.budgie-appmenu";
+     const string budgiewm_schema="com.solus-project.budgie-wm";
+     const string nemo_window_schema="org.nemo.window-state";
diff --git a/pkgs/desktops/budgie/default.nix b/pkgs/desktops/budgie/default.nix
index 52f47d00bdeb..509a417ebe8a 100644
--- a/pkgs/desktops/budgie/default.nix
+++ b/pkgs/desktops/budgie/default.nix
@@ -8,6 +8,7 @@ in {
   budgie-desktop = callPackage ./budgie-desktop { };
   budgie-desktop-view = callPackage ./budgie-desktop-view { };
   budgie-desktop-with-plugins = callPackage ./budgie-desktop/wrapper.nix { };
+  budgie-extras-daemon = callPackage ./budgie-extras-daemon { };
   budgie-gsettings-overrides = callPackage ./budgie-gsettings-overrides { };
   budgie-screensaver = callPackage ./budgie-screensaver { };
   budgie-session = callPackage ./budgie-session { };
diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index 72ab8b30087b..af9a3a695293 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -5,6 +5,7 @@
 , gnome-menus
 , gtk3
 , json-glib
+, keybinder3
 , libgee
 , libhandy
 , libnma
