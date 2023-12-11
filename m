From: "Walter Huf" <hufman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Move to pkgs/by-name
Date: Mon, 11 Dec 2023 03:40:19 +0000
Message-ID: <273471.patch.84500a07429c@nixpkgs.nixlore.dev>
In-Reply-To: <273471@nixpkgs.nixlore.dev>
References: <273471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273471/commits/84500a07429cc0e6d690521ceb6505a0c3127094
X-GitHub-Login: hufman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/argos.nix   | 59 ----------------------
 pkgs/applications/audio/mopidy/default.nix |  2 -
 pkgs/by-name/mo/mopidy-argos/package.nix   | 59 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  1 -
 4 files changed, 59 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/applications/audio/mopidy/argos.nix
 create mode 100644 pkgs/by-name/mo/mopidy-argos/package.nix

diff --git a/pkgs/applications/audio/mopidy/argos.nix b/pkgs/applications/audio/mopidy/argos.nix
deleted file mode 100644
index bbdecbdd4496..000000000000
--- a/pkgs/applications/audio/mopidy/argos.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  stdenv,
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  pkg-config,
-  meson,
-  ninja,
-  appstream-glib,
-  desktop-file-utils,
-  wrapGAppsHook3,
-  gobject-introspection,
-}:
-python3Packages.buildPythonApplication rec {
-  pname = "mopidy-argos";
-  version = "1.14.0";
-  pyproject = false; # Built with meson
-
-  src = fetchFromGitHub {
-    owner = "orontee";
-    repo = "argos";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-1G4o5gltRpgn4hu8+xBhx8YMjUwbmFRevFfmweQMFLA=";
-  };
-  postPatch = ''
-    patchShebangs build-aux/meson/postinstall.py
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    appstream-glib
-    gobject-introspection
-    desktop-file-utils
-    wrapGAppsHook3
-  ];
-
-  dependencies = with python3Packages; [
-    aiohttp
-    pycairo
-    pygobject3
-    pyxdg
-    zeroconf
-  ];
-
-  dontWrapGApps = true;
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  meta = {
-    homepage = "https://github.com/orontee/argos";
-    description = "Gtk front-end to control a Mopidy server";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.hufman ];
-    mainProgram = "argos";
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/default.nix b/pkgs/applications/audio/mopidy/default.nix
index 80c025175236..958be098d7bb 100644
--- a/pkgs/applications/audio/mopidy/default.nix
+++ b/pkgs/applications/audio/mopidy/default.nix
@@ -7,8 +7,6 @@ lib.makeScope newScope (self: with self; {
 
   mopidy = callPackage ./mopidy.nix { };
 
-  mopidy-argos = callPackage ./argos.nix { };
-
   mopidy-bandcamp = callPackage ./bandcamp.nix { };
 
   mopidy-iris = callPackage ./iris.nix { };
diff --git a/pkgs/by-name/mo/mopidy-argos/package.nix b/pkgs/by-name/mo/mopidy-argos/package.nix
new file mode 100644
index 000000000000..bbdecbdd4496
--- /dev/null
+++ b/pkgs/by-name/mo/mopidy-argos/package.nix
@@ -0,0 +1,59 @@
+{
+  stdenv,
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  pkg-config,
+  meson,
+  ninja,
+  appstream-glib,
+  desktop-file-utils,
+  wrapGAppsHook3,
+  gobject-introspection,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "mopidy-argos";
+  version = "1.14.0";
+  pyproject = false; # Built with meson
+
+  src = fetchFromGitHub {
+    owner = "orontee";
+    repo = "argos";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-1G4o5gltRpgn4hu8+xBhx8YMjUwbmFRevFfmweQMFLA=";
+  };
+  postPatch = ''
+    patchShebangs build-aux/meson/postinstall.py
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    appstream-glib
+    gobject-introspection
+    desktop-file-utils
+    wrapGAppsHook3
+  ];
+
+  dependencies = with python3Packages; [
+    aiohttp
+    pycairo
+    pygobject3
+    pyxdg
+    zeroconf
+  ];
+
+  dontWrapGApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  meta = {
+    homepage = "https://github.com/orontee/argos";
+    description = "Gtk front-end to control a Mopidy server";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.hufman ];
+    mainProgram = "argos";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2f684f541f2f..2fd71f490809 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30899,7 +30899,6 @@ with pkgs;
 
   inherit (mopidyPackages)
     mopidy
-    mopidy-argos
     mopidy-bandcamp
     mopidy-iris
     mopidy-jellyfin
