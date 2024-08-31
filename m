From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] gnome-text-editor: Move to by-name
Date: Sat, 31 Aug 2024 09:29:47 +0000
Message-ID: <338583.patch.8f455b413da4@nixpkgs.nixlore.dev>
In-Reply-To: <338583@nixpkgs.nixlore.dev>
References: <338583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338583/commits/8f455b413da474b116f6d8f82d4d0350afddd7fd
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-text-editor/package.nix | 71 +++++++++++++++++++
 .../gnome/apps/gnome-text-editor/default.nix  | 71 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 71 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-text-editor/package.nix
 delete mode 100644 pkgs/desktops/gnome/apps/gnome-text-editor/default.nix

diff --git a/pkgs/by-name/gn/gnome-text-editor/package.nix b/pkgs/by-name/gn/gnome-text-editor/package.nix
new file mode 100644
index 000000000000..1cbe5a2c32c7
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-text-editor/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  meson,
+  fetchurl,
+  python3,
+  pkg-config,
+  gtk4,
+  glib,
+  gtksourceview5,
+  gsettings-desktop-schemas,
+  wrapGAppsHook4,
+  ninja,
+  gnome,
+  cairo,
+  enchant,
+  icu,
+  itstool,
+  libadwaita,
+  editorconfig-core-c,
+  libxml2,
+  desktop-file-utils,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnome-text-editor";
+  version = "46.3";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-text-editor/${lib.versions.major finalAttrs.version}/gnome-text-editor-${finalAttrs.version}.tar.xz";
+    hash = "sha256-AFtIEEqQm+Zq4HRI0rxXBsfRE3gQV6JP9tpVvfMkxz0=";
+  };
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    itstool
+    libxml2 # for xmllint
+    meson
+    ninja
+    pkg-config
+    python3
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    cairo
+    enchant
+    icu
+    glib
+    gsettings-desktop-schemas
+    gtk4
+    gtksourceview5
+    libadwaita
+    editorconfig-core-c
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "gnome-text-editor";
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-text-editor";
+    description = "Text Editor for GNOME";
+    mainProgram = "gnome-text-editor";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/desktops/gnome/apps/gnome-text-editor/default.nix b/pkgs/desktops/gnome/apps/gnome-text-editor/default.nix
deleted file mode 100644
index 1cbe5a2c32c7..000000000000
--- a/pkgs/desktops/gnome/apps/gnome-text-editor/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  meson,
-  fetchurl,
-  python3,
-  pkg-config,
-  gtk4,
-  glib,
-  gtksourceview5,
-  gsettings-desktop-schemas,
-  wrapGAppsHook4,
-  ninja,
-  gnome,
-  cairo,
-  enchant,
-  icu,
-  itstool,
-  libadwaita,
-  editorconfig-core-c,
-  libxml2,
-  desktop-file-utils,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnome-text-editor";
-  version = "46.3";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-text-editor/${lib.versions.major finalAttrs.version}/gnome-text-editor-${finalAttrs.version}.tar.xz";
-    hash = "sha256-AFtIEEqQm+Zq4HRI0rxXBsfRE3gQV6JP9tpVvfMkxz0=";
-  };
-
-  nativeBuildInputs = [
-    desktop-file-utils
-    itstool
-    libxml2 # for xmllint
-    meson
-    ninja
-    pkg-config
-    python3
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    cairo
-    enchant
-    icu
-    glib
-    gsettings-desktop-schemas
-    gtk4
-    gtksourceview5
-    libadwaita
-    editorconfig-core-c
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-text-editor";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-text-editor";
-    description = "Text Editor for GNOME";
-    mainProgram = "gnome-text-editor";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b005d902b096..941f408e74c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36511,8 +36511,6 @@ with pkgs;
 
   gnome-extensions-cli = python3Packages.callPackage ../desktops/gnome/misc/gnome-extensions-cli { };
 
-  gnome-text-editor = callPackage ../desktops/gnome/apps/gnome-text-editor { };
-
   gnome-tour = callPackage ../desktops/gnome/core/gnome-tour { };
 
   gnome-browser-connector = callPackage ../desktops/gnome/extensions/gnome-browser-connector { };
