From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] gnome-tour: Move to by-name
Date: Sat, 31 Aug 2024 09:29:48 +0000
Message-ID: <338583.patch.cd0684fbb772@nixpkgs.nixlore.dev>
In-Reply-To: <338583@nixpkgs.nixlore.dev>
References: <338583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338583/commits/cd0684fbb7729ee425f3d04a702bf13e05bfab16
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-tour/package.nix        | 76 +++++++++++++++++++
 .../gnome/core/gnome-tour/default.nix         | 76 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 76 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-tour/package.nix
 delete mode 100644 pkgs/desktops/gnome/core/gnome-tour/default.nix

diff --git a/pkgs/by-name/gn/gnome-tour/package.nix b/pkgs/by-name/gn/gnome-tour/package.nix
new file mode 100644
index 000000000000..6c4fdddcf662
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-tour/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  gettext,
+  meson,
+  ninja,
+  fetchurl,
+  pkg-config,
+  gtk4,
+  glib,
+  gdk-pixbuf,
+  desktop-file-utils,
+  appstream-glib,
+  wrapGAppsHook4,
+  python3,
+  gnome,
+  libadwaita,
+  librsvg,
+  rustc,
+  cargo,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnome-tour";
+  version = "46.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-tour/${lib.versions.major finalAttrs.version}/gnome-tour-${finalAttrs.version}.tar.xz";
+    hash = "sha256-8yZSqp1+8GQ3YM5jkyCCz9NkHnczt2xCm3jQl4O3xGo=";
+  };
+
+  cargoVendorDir = "vendor";
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    appstream-glib
+    cargo
+    desktop-file-utils
+    gettext
+    glib # glib-compile-resources
+    meson
+    ninja
+    pkg-config
+    python3
+    rustPlatform.cargoSetupHook
+    rustc
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gdk-pixbuf
+    glib
+    gtk4
+    libadwaita
+    librsvg
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "gnome-tour";
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-tour";
+    description = "GNOME Greeter & Tour";
+    mainProgram = "gnome-tour";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/gnome/core/gnome-tour/default.nix b/pkgs/desktops/gnome/core/gnome-tour/default.nix
deleted file mode 100644
index 6c4fdddcf662..000000000000
--- a/pkgs/desktops/gnome/core/gnome-tour/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  gettext,
-  meson,
-  ninja,
-  fetchurl,
-  pkg-config,
-  gtk4,
-  glib,
-  gdk-pixbuf,
-  desktop-file-utils,
-  appstream-glib,
-  wrapGAppsHook4,
-  python3,
-  gnome,
-  libadwaita,
-  librsvg,
-  rustc,
-  cargo,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnome-tour";
-  version = "46.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-tour/${lib.versions.major finalAttrs.version}/gnome-tour-${finalAttrs.version}.tar.xz";
-    hash = "sha256-8yZSqp1+8GQ3YM5jkyCCz9NkHnczt2xCm3jQl4O3xGo=";
-  };
-
-  cargoVendorDir = "vendor";
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    appstream-glib
-    cargo
-    desktop-file-utils
-    gettext
-    glib # glib-compile-resources
-    meson
-    ninja
-    pkg-config
-    python3
-    rustPlatform.cargoSetupHook
-    rustc
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    gdk-pixbuf
-    glib
-    gtk4
-    libadwaita
-    librsvg
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-tour";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-tour";
-    description = "GNOME Greeter & Tour";
-    mainProgram = "gnome-tour";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 941f408e74c4..507b1845a424 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36511,8 +36511,6 @@ with pkgs;
 
   gnome-extensions-cli = python3Packages.callPackage ../desktops/gnome/misc/gnome-extensions-cli { };
 
-  gnome-tour = callPackage ../desktops/gnome/core/gnome-tour { };
-
   gnome-browser-connector = callPackage ../desktops/gnome/extensions/gnome-browser-connector { };
 
   gnome-2048 = callPackage ../desktops/gnome/games/gnome-2048 { };
