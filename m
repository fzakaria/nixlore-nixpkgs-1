From: "Walter Huf" <hufman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mopidy-argos: init at version 1.14.0
Date: Mon, 11 Dec 2023 03:40:17 +0000
Message-ID: <273471.patch.96e16344ac09@nixpkgs.nixlore.dev>
In-Reply-To: <273471@nixpkgs.nixlore.dev>
References: <273471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273471/commits/96e16344ac0974ed317a1e51213fa1a337633778
X-GitHub-Login: hufman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/argos.nix   | 67 ++++++++++++++++++++++
 pkgs/applications/audio/mopidy/default.nix |  2 +
 pkgs/top-level/all-packages.nix            |  1 +
 3 files changed, 70 insertions(+)
 create mode 100644 pkgs/applications/audio/mopidy/argos.nix

diff --git a/pkgs/applications/audio/mopidy/argos.nix b/pkgs/applications/audio/mopidy/argos.nix
new file mode 100644
index 000000000000..08eaff7aca29
--- /dev/null
+++ b/pkgs/applications/audio/mopidy/argos.nix
@@ -0,0 +1,67 @@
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
+  python3,
+  wrapGAppsHook3,
+  gobject-introspection,
+}:
+stdenv.mkDerivation rec {
+  pname = "mopidy-argos";
+  version = "1.14.0";
+
+  src = fetchFromGitHub {
+    owner = "orontee";
+    repo = "argos";
+    rev = "refs/tags/v${version}";
+    sha256 = "1G4o5gltRpgn4hu8+xBhx8YMjUwbmFRevFfmweQMFLA=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    appstream-glib
+    desktop-file-utils
+    python3
+    wrapGAppsHook3
+    python3Packages.wrapPython
+  ];
+
+  propagatedBuildInputs =
+    [
+      gobject-introspection
+    ]
+    ++ (with python3Packages; [
+      aiohttp
+      pycairo
+      pygobject3
+      pyxdg
+      zeroconf
+    ]);
+
+  postPatch = ''
+    patchShebangs build-aux/meson/postinstall.py
+  '';
+  dontWrapGApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+  postFixup = ''
+    wrapPythonPrograms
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
diff --git a/pkgs/applications/audio/mopidy/default.nix b/pkgs/applications/audio/mopidy/default.nix
index 958be098d7bb..80c025175236 100644
--- a/pkgs/applications/audio/mopidy/default.nix
+++ b/pkgs/applications/audio/mopidy/default.nix
@@ -7,6 +7,8 @@ lib.makeScope newScope (self: with self; {
 
   mopidy = callPackage ./mopidy.nix { };
 
+  mopidy-argos = callPackage ./argos.nix { };
+
   mopidy-bandcamp = callPackage ./bandcamp.nix { };
 
   mopidy-iris = callPackage ./iris.nix { };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2fd71f490809..2f684f541f2f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30899,6 +30899,7 @@ with pkgs;
 
   inherit (mopidyPackages)
     mopidy
+    mopidy-argos
     mopidy-bandcamp
     mopidy-iris
     mopidy-jellyfin
