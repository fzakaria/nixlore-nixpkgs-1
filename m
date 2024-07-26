From: "Augustin Trancart" <augustin.trancart@oslandia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeecad: add an option to support ifc files
Date: Fri, 26 Jul 2024 14:53:17 +0000
Message-ID: <330190.patch.64477a82198e@nixpkgs.nixlore.dev>
In-Reply-To: <330190@nixpkgs.nixlore.dev>
References: <330190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330190/commits/64477a82198e7d5c7cfbffcef4ddd444c7ca5d12
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freecad/README.md         | 7 +++++++
 pkgs/by-name/fr/freecad/package.nix       | 5 +++++
 pkgs/by-name/fr/freecad/tests/default.nix | 2 ++
 3 files changed, 14 insertions(+)
 create mode 100644 pkgs/by-name/fr/freecad/README.md

diff --git a/pkgs/by-name/fr/freecad/README.md b/pkgs/by-name/fr/freecad/README.md
new file mode 100644
index 000000000000..b8dd940578ee
--- /dev/null
+++ b/pkgs/by-name/fr/freecad/README.md
@@ -0,0 +1,7 @@
+This package supports the following parameters:
+
+- withWayland (default: true): when false, set QT_QPA_PLATFORM to xcb
+- spaceNavSupport (enabled by default on linux): whether to enable
+  [spacenavd support](https://spacenav.sourceforge.net/)
+- ifcSupport (default: false): whether to enable ifc support through
+  ifcopenshell
diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 551269240c4c..f840898d4804 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -23,6 +23,7 @@
 , pkg-config
 , python311Packages
 , spaceNavSupport ? stdenv.hostPlatform.isLinux
+, ifcSupport ? false
 , stdenv
 , swig
 , vtk
@@ -47,6 +48,7 @@ let
   inherit (python311Packages)
     boost
     gitpython
+    ifcopenshell
     matplotlib
     pivy
     ply
@@ -126,6 +128,9 @@ freecad-utils.makeCustomizable (stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals spaceNavSupport [
       libspnav
       qtx11extras
+    ]
+    ++ lib.optionals ifcSupport [
+      ifcopenshell
     ];
 
   patches = [
diff --git a/pkgs/by-name/fr/freecad/tests/default.nix b/pkgs/by-name/fr/freecad/tests/default.nix
index 26fa5db07640..954aadaf17ff 100644
--- a/pkgs/by-name/fr/freecad/tests/default.nix
+++ b/pkgs/by-name/fr/freecad/tests/default.nix
@@ -1,7 +1,9 @@
 {
   callPackage,
+  freecad,
 }:
 {
   python-path = callPackage ./python-path.nix { };
   modules = callPackage ./modules.nix { };
+  withIfcSupport = freecad.override { ifcSupport = true; };
 }
