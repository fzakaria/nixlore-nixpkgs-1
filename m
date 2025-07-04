From: "erkingoksuu" <erkingoksuu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] amulet-map-editor: init 0.10.42 -> init 0.10.44, fix build and runtime
Date: Fri, 04 Jul 2025 15:55:51 +0000
Message-ID: <422452.patch.88c5a4f0a8b5@nixpkgs.nixlore.dev>
In-Reply-To: <422452@nixpkgs.nixlore.dev>
References: <422452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422452/commits/88c5a4f0a8b59ebfe3c455be7fa403b1ea2d5b8d
X-GitHub-Login: erkingoksuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit updates Amulet Map Editor to version 0.10.44 and applies
several critical fixes to make the package buildable and stable on
NixOS.

Key changes include:

1- Runtime Crash Fix: Resolved a `GLib-GIO-ERROR` that occurred when
  opening the file picker. The application is now correctly wrapped using
  `wrapGAppsHook3` to provide the necessary GSettings schemas and desktop
  integration.

    In detail:
      fix: Wrap package to resolve file picker crash

      The `amulet-map-editor` application would consistently crash with a
      `GLib-GIO-ERROR` upon attempting to open a file dialog. The root
      cause was the absence of GSettings schemas in the pure Nix environment,
      a common issue for applications with a GTK backend (used by wxPython
      on Linux).

      The issue is fixed by vendoring the package derivation and
      correctly preparing its runtime environment.

      i.  Wrap Application: The derivation is now processed by the
          `wrapGAppsHook3`. This hook ensures that environment variables like
          `XDG_DATA_DIRS` are correctly populated at runtime, allowing the
          application to find its schemas and other resources.

      ii.  Add Runtime Dependencies: The following dependencies were added
          to the package's `buildInputs` to provide necessary runtime data:
          - `gsettings-desktop-schemas`: Provides the core desktop schemas.
          - `adwaita-icon-theme`: Provides a default icon set.
          - `xdg-desktop-portal-gtk`: Provides the GTK backend for the XDG
            file chooser portal, which is essential on Wayland.

2- Build Fix: Pinned the package to `python312` to resolve a build
  failure caused by a `numpy-1.26.4` with `python313` incompatibility.

3- Maintenance:
  - Updated hashes for several dependencies to ensure correct builds.
  - Added a new maintainer erkin (me) for the package.
  - Format fixed from,

  `maintainers = with lib.maintainers; [ tibso erkin ];`

   to,

   `maintainers = with lib.maintainers; [
      tibso
      erkin
    ];`

    for fix the format error.
---
 maintainers/maintainer-list.nix               |  6 ++++
 pkgs/by-name/am/amulet-map-editor/package.nix | 32 ++++++++++++-------
 .../python-modules/amulet-core/default.nix    |  2 +-
 .../python-modules/amulet-nbt/default.nix     |  2 +-
 .../python-modules/pymctranslate/default.nix  |  2 +-
 5 files changed, 30 insertions(+), 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4e6777abee45..eb606539bcea 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7694,6 +7694,12 @@
     github = "ErinvanderVeen";
     githubId = 10973664;
   };
+  erkin = {
+    name = "Erkin Göksu";
+    email = "erkingoksuu@gmail.com";
+    github = "erkingoksuu";
+    githubId = 92168507;
+  };
   ern775 = {
     email = "eren.demir2479090@gmail.com";
     github = "ern775";
diff --git a/pkgs/by-name/am/amulet-map-editor/package.nix b/pkgs/by-name/am/amulet-map-editor/package.nix
index c76ad89e02c5..e643e213339c 100644
--- a/pkgs/by-name/am/amulet-map-editor/package.nix
+++ b/pkgs/by-name/am/amulet-map-editor/package.nix
@@ -1,4 +1,5 @@
 {
+  pkgs,
   lib,
   fetchFromGitHub,
   python3,
@@ -6,7 +7,8 @@
   writableTmpDirAsHomeHook,
 }:
 let
-  version = "0.10.42";
+  version = "0.10.44";
+  python3 = pkgs.python312;
 in
 python3.pkgs.buildPythonApplication {
   pname = "amulet-map-editor";
@@ -17,20 +19,26 @@ python3.pkgs.buildPythonApplication {
     owner = "Amulet-Team";
     repo = "Amulet-Map-Editor";
     tag = version;
-    hash = "sha256-rMLRNE+DwZXpB9tNPHwQo53HLGnRtAy0kt6subMF778=";
+    hash = "sha256-+6u7Ou+zyDkuyHZXH5J/pX3ygKJx2AsXJK+KmaIMSh0=";
   };
 
-  build-system = with python3.pkgs; [
-    setuptools
-    wheel
-    cython
-    versioneer
-    numpy_1
+  nativeBuildInputs = with pkgs; [
+    (python3.pkgs.setuptools)
+    (python3.pkgs.wheel)
+    (python3.pkgs.cython)
+    (python3.pkgs.versioneer)
+    (python3.pkgs.numpy_1)
+    wrapGAppsHook3
+  ];
+
+  buildInputs = with pkgs; [
+    gsettings-desktop-schemas
+    adwaita-icon-theme
+    xdg-desktop-portal-gtk
   ];
 
   dependencies = with python3.pkgs; [
     pillow
-    # need wxpython to use "numpy_1" instead of latest version
     (wxpython.overridePythonAttrs (_: {
       propagatedBuildInputs = [
         numpy_1
@@ -58,7 +66,6 @@ python3.pkgs.buildPythonApplication {
     ];
   };
 
-  # "requirements.py" is asking for older versions
   pythonRelaxDeps = [ "platformdirs" ];
 
   pythonImportsCheck = [ "amulet_map_editor" ];
@@ -74,6 +81,9 @@ python3.pkgs.buildPythonApplication {
     homepage = "https://github.com/Amulet-Team/Amulet-Map-Editor";
     changelog = "https://github.com/Amulet-Team/Amulet-Map-Editor/releases/tag/${version}";
     license = with lib.licenses; [ amulet ];
-    maintainers = with lib.maintainers; [ tibso ];
+    maintainers = with lib.maintainers; [
+      tibso
+      erkin
+    ];
   };
 }
diff --git a/pkgs/development/python-modules/amulet-core/default.nix b/pkgs/development/python-modules/amulet-core/default.nix
index 9d77a398cb92..7f5898900bc0 100644
--- a/pkgs/development/python-modules/amulet-core/default.nix
+++ b/pkgs/development/python-modules/amulet-core/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage {
     owner = "Amulet-Team";
     repo = "Amulet-Core";
     tag = version;
-    hash = "sha256-nEtOSL8uZ9rTEjts2sLTy5mRltumlKvxj4+5ifL1WXY=";
+    hash = "sha256-wAqju95s5HD61lvaxbYLUi0AdGKejvzDkUlXt2QtY5k=";
   };
 
   disabled = pythonOlder "3.9";
diff --git a/pkgs/development/python-modules/amulet-nbt/default.nix b/pkgs/development/python-modules/amulet-nbt/default.nix
index 3596dd0d83fe..2f9f9c763f9e 100644
--- a/pkgs/development/python-modules/amulet-nbt/default.nix
+++ b/pkgs/development/python-modules/amulet-nbt/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage {
     owner = "Amulet-Team";
     repo = "Amulet-NBT";
     tag = version;
-    hash = "sha256-bpGaNEk5i5bqAgFbRGQYsFmMIntHx3sV0iPZD/HXqGQ=";
+    hash = "sha256-sxA/kijsDoql5jWuY7rzVjAmeVNFP0YNGCeb8wkztwY=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/pymctranslate/default.nix b/pkgs/development/python-modules/pymctranslate/default.nix
index 831435f3da3d..441319c3fbf2 100644
--- a/pkgs/development/python-modules/pymctranslate/default.nix
+++ b/pkgs/development/python-modules/pymctranslate/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage {
     owner = "gentlegiantJGC";
     repo = "PyMCTranslate";
     tag = version;
-    hash = "sha256-9EKaDEg9IK6ozZEyx/MY3KdE0i5YOr7Oi7N1QSET6Rs=";
+    hash = "sha256-RNVR56fv36NvSztVC7TPdr8Z0XMtuMCwbpKPDyNuXgs=";
   };
 
   disabled = pythonOlder "3.9";
