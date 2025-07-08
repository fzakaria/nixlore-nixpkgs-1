From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] gaphor: move to pkgs/by-name
Date: Tue, 08 Jul 2025 10:17:14 +0000
Message-ID: <423448.patch.2bcbe10dd029@nixpkgs.nixlore.dev>
In-Reply-To: <423448@nixpkgs.nixlore.dev>
References: <423448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423448/commits/2bcbe10dd029f40af735632b70d224c1f1fb977a
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 90b3f4931d1b279185ede78b1fca81a707267b86)
---
 pkgs/by-name/ga/gaphor/package.nix |  94 ++++++++++++++++++++++++
 pkgs/tools/misc/gaphor/default.nix | 112 -----------------------------
 pkgs/top-level/all-packages.nix    |   2 -
 3 files changed, 94 insertions(+), 114 deletions(-)
 create mode 100644 pkgs/by-name/ga/gaphor/package.nix
 delete mode 100644 pkgs/tools/misc/gaphor/default.nix

diff --git a/pkgs/by-name/ga/gaphor/package.nix b/pkgs/by-name/ga/gaphor/package.nix
new file mode 100644
index 000000000000..cc09eb63fa2f
--- /dev/null
+++ b/pkgs/by-name/ga/gaphor/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  fetchPypi,
+  copyDesktopItems,
+  gobject-introspection,
+  wrapGAppsHook4,
+  gtksourceview5,
+  libadwaita,
+  pango,
+  gtk4,
+  librsvg,
+  makeDesktopItem,
+  python3Packages,
+  nix-update-script,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "gaphor";
+  version = "3.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-I5n0XeZLQw4qje6gwh2aMu5Zo5tuXgESHhkR0xegaYM=";
+  };
+
+  pythonRelaxDeps = [
+    "defusedxml"
+    "gaphas"
+    "pydot"
+  ];
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    gobject-introspection
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtksourceview5
+    pango
+    libadwaita
+  ];
+
+  build-system = [ python3Packages.poetry-core ];
+
+  dependencies = with python3Packages; [
+    babel
+    better-exceptions
+    defusedxml
+    dulwich
+    gaphas
+    generic
+    jedi
+    pillow
+    pycairo
+    pydot
+    pygobject3
+    tinycss2
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = "gaphor";
+      icon = "gaphor";
+      comment = meta.description;
+      desktopName = "Gaphor";
+    })
+  ];
+
+  # Disable automatic wrapGAppsHook4 to prevent double wrapping
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=(
+      "''${gappsWrapperArgs[@]}" \
+      --prefix XDG_DATA_DIRS : "${gtk4}/share/gsettings-schemas/${gtk4.name}/" \
+      --set GDK_PIXBUF_MODULE_FILE "${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"
+    )
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Simple modeling tool written in Python";
+    homepage = "https://github.com/gaphor/gaphor";
+    changelog = "https://github.com/gaphor/gaphor/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.gnome-circle ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
deleted file mode 100644
index 725fa2a1305b..000000000000
--- a/pkgs/tools/misc/gaphor/default.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  copyDesktopItems,
-  gobject-introspection,
-  poetry-core,
-  wrapGAppsHook4,
-  gtksourceview5,
-  libadwaita,
-  pango,
-  gaphas,
-  generic,
-  jedi,
-  pycairo,
-  pillow,
-  dulwich,
-  pydot,
-  defusedxml,
-  better-exceptions,
-  babel,
-  pygobject3,
-  tinycss2,
-  gtk4,
-  librsvg,
-  makeDesktopItem,
-  python,
-  nix-update-script,
-}:
-
-buildPythonApplication rec {
-  pname = "gaphor";
-  version = "3.0.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-I5n0XeZLQw4qje6gwh2aMu5Zo5tuXgESHhkR0xegaYM=";
-  };
-
-  pythonRelaxDeps = [
-    "defusedxml"
-    "gaphas"
-  ];
-
-  nativeBuildInputs = [
-    copyDesktopItems
-    gobject-introspection
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    gtksourceview5
-    pango
-    libadwaita
-  ];
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    babel
-    better-exceptions
-    defusedxml
-    dulwich
-    gaphas
-    generic
-    jedi
-    pillow
-    pycairo
-    pydot
-    pygobject3
-    tinycss2
-  ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = pname;
-      exec = "gaphor";
-      icon = "gaphor";
-      comment = meta.description;
-      desktopName = "Gaphor";
-    })
-  ];
-
-  # Disable automatic wrapGAppsHook4 to prevent double wrapping
-  dontWrapGApps = true;
-
-  postInstall = ''
-    install -Dm644 $out/${python.sitePackages}/gaphor/ui/icons/hicolor/scalable/apps/org.gaphor.Gaphor.svg $out/share/pixmaps/gaphor.svg
-  '';
-
-  preFixup = ''
-    makeWrapperArgs+=(
-      "''${gappsWrapperArgs[@]}" \
-      --prefix XDG_DATA_DIRS : "${gtk4}/share/gsettings-schemas/${gtk4.name}/" \
-      --set GDK_PIXBUF_MODULE_FILE "${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"
-    )
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Simple modeling tool written in Python";
-    homepage = "https://github.com/gaphor/gaphor";
-    changelog = "https://github.com/gaphor/gaphor/releases/tag/${version}";
-    license = lib.licenses.asl20;
-    teams = [ lib.teams.gnome-circle ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 601fbc2a40d9..6a6218da6741 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3045,8 +3045,6 @@ with pkgs;
 
   gandi-cli = python3Packages.callPackage ../tools/networking/gandi-cli { };
 
-  gaphor = python3Packages.callPackage ../tools/misc/gaphor { };
-
   inherit (callPackages ../tools/filesystems/garage { })
     garage
     garage_0_8
