From: "Yury Shvedov" <yury.shvedov@kaspersky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ondsel: init at 2024.2.2
Date: Sun, 15 Sep 2024 07:43:51 +0000
Message-ID: <341993.patch.5db5ca895892@nixpkgs.nixlore.dev>
In-Reply-To: <341993@nixpkgs.nixlore.dev>
References: <341993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341993/commits/5db5ca895892188816ab8599de213ec5ed280954
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Ondsel](https://ondsel.com/) is commercial fork of general purpose Open Source
3D CAD/MCAD/CAx/CAE/PLM modeler FreeCAD

Change-Id: Ic88b03e4724ea4937d877e36b14d9abc3ed925ed
---
 .../0001-NIXOS-don-t-ignore-PYTHONPATH.patch  | 44 +++++++++++
 pkgs/by-name/on/ondsel/package.nix            | 75 +++++++++++++++++++
 2 files changed, 119 insertions(+)
 create mode 100644 pkgs/by-name/on/ondsel/0001-NIXOS-don-t-ignore-PYTHONPATH.patch
 create mode 100644 pkgs/by-name/on/ondsel/package.nix

diff --git a/pkgs/by-name/on/ondsel/0001-NIXOS-don-t-ignore-PYTHONPATH.patch b/pkgs/by-name/on/ondsel/0001-NIXOS-don-t-ignore-PYTHONPATH.patch
new file mode 100644
index 000000000000..d09ab9de40df
--- /dev/null
+++ b/pkgs/by-name/on/ondsel/0001-NIXOS-don-t-ignore-PYTHONPATH.patch
@@ -0,0 +1,44 @@
+From 1bc3d5306d591bf1892324ec76575f88e1f23796 Mon Sep 17 00:00:00 2001
+From: Andreas Rammhold <andreas@rammhold.de>
+Date: Sat, 14 Sep 2024 20:13:28 +0300
+Subject: [PATCH] NIXOS: don't ignore PYTHONPATH
+
+On NixOS or rather within nixpkgs we provide the runtime Python
+packages via the PYTHONPATH environment variable. FreeCAD tries its
+best to ignore Python environment variables that are being inherited
+from the environment.
+
+Upstream has purposely isolated the environments AFAIK and thus
+shouldn't accept this patch (as is). What they might accept (once
+support for older Python versions has been dropped) is removing the
+PYTHONPATH specific putenv calls.
+---
+ src/Main/MainGui.cpp | 3 ---
+ 1 file changed, 3 deletions(-)
+
+diff --git a/src/Main/MainGui.cpp b/src/Main/MainGui.cpp
+index 36087cffd6..89d49d2cc6 100644
+--- a/src/Main/MainGui.cpp
++++ b/src/Main/MainGui.cpp
+@@ -114,10 +114,8 @@ int main(int argc, char** argv)
+     // See https://forum.freecad.org/viewtopic.php?f=18&t=20600
+     // See Gui::Application::runApplication()
+     putenv("LC_NUMERIC=C");
+-    putenv("PYTHONPATH=");
+ #elif defined(FC_OS_MACOSX)
+     (void)QLocale::system();
+-    putenv("PYTHONPATH=");
+ #elif defined(__MINGW32__)
+     const char* mingw_prefix = getenv("MINGW_PREFIX");
+     const char* py_home = getenv("PYTHONHOME");
+@@ -125,7 +123,6 @@ int main(int argc, char** argv)
+         _putenv_s("PYTHONHOME", mingw_prefix);
+     }
+ #else
+-    _putenv("PYTHONPATH=");
+     // https://forum.freecad.org/viewtopic.php?f=4&t=18288
+     // https://forum.freecad.org/viewtopic.php?f=3&t=20515
+     const char* fc_py_home = getenv("FC_PYTHONHOME");
+-- 
+2.44.1
+
diff --git a/pkgs/by-name/on/ondsel/package.nix b/pkgs/by-name/on/ondsel/package.nix
new file mode 100644
index 000000000000..41b50cb5136a
--- /dev/null
+++ b/pkgs/by-name/on/ondsel/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  freecad,
+  gfortran,
+  makeDesktopItem,
+  ninja,
+  pkg-config,
+  yaml-cpp,
+}:
+freecad.overrideAttrs (
+  finalAttrs: previousAttrs: {
+    pname = "ondsel";
+    version = "2024.2.2";
+
+    src = fetchFromGitHub {
+      owner = "Ondsel-Development";
+      repo = "FreeCAD";
+      rev = finalAttrs.version;
+      hash = "sha256-mruDZnh00UPUEGNPDQ0/agJVOunKi57mECwJmqVFo1M=";
+      fetchSubmodules = true;
+    };
+    feedstock = fetchFromGitHub {
+      owner = "Ondsel-Development";
+      repo = "ondsel-es-feedstock";
+      rev = "386fab80c8aaa3bb1b9454aee8695c959d642bac";
+      hash = "sha256-H5LbcK5iXS+QFhMayvCDSfXk2ulc6BJXWVwv97nPH9o=";
+      fetchSubmodules = true;
+    };
+
+    nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [
+      cmake
+      ninja
+      pkg-config
+      gfortran
+      yaml-cpp
+    ];
+
+    patches = [
+      ./0001-NIXOS-don-t-ignore-PYTHONPATH.patch
+    ];
+
+    cmakeFlags = previousAttrs.cmakeFlags ++ [ "-DINSTALL_TO_SITEPACKAGES=OFF" ];
+
+    postPatch = ''
+      substituteInPlace src/3rdParty/OndselSolver/OndselSolver.pc.in \
+        --replace-fail "\''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@" "@CMAKE_INSTALL_FULL_LIBDIR@" \
+        --replace-fail "\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" "@CMAKE_INSTALL_FULL_INCLUDEDIR@"
+    '';
+
+    postFixup = ''
+      cp $feedstock/recipe/branding/branding.xml $out/bin
+      cp -r $feedstock/recipe/branding $out/share/Gui/Ondsel
+
+      mv $out/share/doc $out
+      mv $out/bin/FreeCAD $out/bin/Ondsel
+      mv $out/bin/FreeCADCmd $out/bin/OndselCmd
+      ln -s $out/bin/Ondsel $out/bin/ondsel
+      ln -s $out/bin/OndselCmd $out/bin/ondcelcmd
+    '';
+
+    meta = with lib; {
+      # mainProgram = "freecad";
+      homepage = "https://ondsel.com/";
+      description = "General purpose Open Source 3D CAD/MCAD/CAx/CAE/PLM modeler (Fork of FreeCAD)";
+      license = lib.licenses.lgpl2Plus;
+      maintainers = with lib.maintainers; [
+        shved
+        pinpox
+      ];
+      platforms = platforms.linux;
+    };
+  }
+)
