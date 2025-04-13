From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freecad: add support for PCL
Date: Sun, 13 Apr 2025 15:36:43 +0000
Message-ID: <398393.patch.ede5bc80c38e@nixpkgs.nixlore.dev>
In-Reply-To: <398393@nixpkgs.nixlore.dev>
References: <398393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398393/commits/ede5bc80c38ee4777df1c0eeea76945f695923e0
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PCL supports generating surfaces from point clouds. FreeCAD can be built
with PCL support. Generating surfaces within FreeCAD is possible through
the 'Reverse Engineering' Toolbox. This support could be added without
bumping/changing the FreeCAD version. But, that would involve packaging
an older version of PCL (1.14) which is undesirable.

I tested this by generating a simple point cloud (.asc format)
```asc
$ cat ~/freecad/projects/foo/surface.asc
0 0 0
1 1 1
-1 -1 1
1 -1 1
-1 1 1
```
and using the Reverse Engineering → Surface Reconstruction → Poisson...
flow and saw my point cloud convert into a surface. Without these
changes, the menu item "Poison..." was greyed out. So, it seems to be
working as intended since:
1. It's no longer greyed out in the UI.
2. I'm able to convert the above point cloud into a surface.
---
 ...take-in-account-module-path-argument.patch | 101 +-----------------
 pkgs/by-name/fr/freecad/package.nix           |   8 +-
 2 files changed, 7 insertions(+), 102 deletions(-)

diff --git a/pkgs/by-name/fr/freecad/0003-Gui-take-in-account-module-path-argument.patch b/pkgs/by-name/fr/freecad/0003-Gui-take-in-account-module-path-argument.patch
index 1d274a373e96..fb51658c1302 100644
--- a/pkgs/by-name/fr/freecad/0003-Gui-take-in-account-module-path-argument.patch
+++ b/pkgs/by-name/fr/freecad/0003-Gui-take-in-account-module-path-argument.patch
@@ -15,8 +15,8 @@ Change-Id: If168dbd99a826757290ee6b918f5b712305fe2bb
 
 diff --git a/src/Gui/DlgPreferencePackManagementImp.cpp b/src/Gui/DlgPreferencePackManagementImp.cpp
 index a1a0dad41a..50f3982f21 100644
---- a/src/Gui/DlgPreferencePackManagementImp.cpp
-+++ b/src/Gui/DlgPreferencePackManagementImp.cpp
+--- a/src/Gui/Dialogs/DlgPreferencePackManagementImp.cpp
++++ b/src/Gui/Dialogs/DlgPreferencePackManagementImp.cpp
 @@ -54,7 +54,7 @@ void DlgPreferencePackManagementImp::showEvent(QShowEvent* event)
      // but can only disable individual installed packs (though we can completely uninstall the pack's
      // containing Addon by redirecting to the Addon Manager).
@@ -47,103 +47,6 @@ index a1a0dad41a..50f3982f21 100644
              }
          }
      }
-diff --git a/src/Gui/PreferencePackManager.cpp b/src/Gui/PreferencePackManager.cpp
-index dfc54240c0..83e32fa05e 100644
---- a/src/Gui/PreferencePackManager.cpp
-+++ b/src/Gui/PreferencePackManager.cpp
-@@ -30,6 +30,7 @@
- #endif
- 
- #include <boost/filesystem.hpp>
-+#include <boost/algorithm/string.hpp>
- #include <QDir>
- 
- #include "PreferencePackManager.h"
-@@ -134,12 +135,11 @@ void PreferencePack::applyConfigChanges() const
- }
- 
- PreferencePackManager::PreferencePackManager()
-+    : _preferencePackPaths(modPaths())
- {
--    auto modPath = fs::path(App::Application::getUserAppDataDir()) / "Mod";
-     auto savedPath = fs::path(App::Application::getUserAppDataDir()) / "SavedPreferencePacks";
-     auto resourcePath = fs::path(App::Application::getResourceDir()) / "Gui" / "PreferencePacks";
--    _preferencePackPaths.push_back(resourcePath);
--    _preferencePackPaths.push_back(modPath);
-+    _preferencePackPaths.insert(_preferencePackPaths.begin(), resourcePath);
-     _preferencePackPaths.push_back(savedPath);
-     rescan();
- 
-@@ -232,6 +232,26 @@ void Gui::PreferencePackManager::importConfig(const std::string& packName,
-     rescan();
- }
- 
-+// TODO(Shvedov): Is this suitable place for this method? It is more generic,
-+// and maybe more suitable place at Application?
-+std::vector<boost::filesystem::path> Gui::PreferencePackManager::modPaths() const
-+{
-+    auto userModPath = fs::path(App::Application::getUserAppDataDir()) / "Mod";
-+
-+    auto& config = App::Application::Config();
-+    auto additionalModules = config.find("AdditionalModulePaths");
-+    std::vector<boost::filesystem::path> result;
-+
-+    if (additionalModules != config.end()) {
-+        boost::split(result,
-+                     additionalModules->second,
-+                     boost::is_any_of(";"),
-+                     boost::token_compress_on);
-+    }
-+    result.emplace_back(userModPath);
-+    return result;
-+}
-+
- void Gui::PreferencePackManager::FindPreferencePacksInPackage(const fs::path &mod)
- {
-     try {
-@@ -528,7 +548,6 @@ std::vector<PreferencePackManager::TemplateFile> PreferencePackManager::template
-     // (alternate spellings are provided for packages using CamelCase and snake_case, and both major English dialects)
- 
-     auto resourcePath = fs::path(App::Application::getResourceDir()) / "Gui";
--    auto modPath = fs::path(App::Application::getUserAppDataDir()) / "Mod";
- 
-     std::string group = "Built-In";
-     if (fs::exists(resourcePath) && fs::is_directory(resourcePath)) {
-@@ -536,11 +555,13 @@ std::vector<PreferencePackManager::TemplateFile> PreferencePackManager::template
-         std::copy(localFiles.begin(), localFiles.end(), std::back_inserter(_templateFiles));
-     }
- 
--    if (fs::exists(modPath) && fs::is_directory(modPath)) {
--        for (const auto& mod : fs::directory_iterator(modPath)) {
--            group = mod.path().filename().string();
--            const auto localFiles = scanForTemplateFiles(group, mod);
--            std::copy(localFiles.begin(), localFiles.end(), std::back_inserter(_templateFiles));
-+    for (const auto& modPath : modPaths()) {
-+        if (fs::exists(modPath) && fs::is_directory(modPath)) {
-+            for (const auto& mod : fs::directory_iterator(modPath)) {
-+                group = mod.path().filename().string();
-+                const auto localFiles = scanForTemplateFiles(group, mod);
-+                std::copy(localFiles.begin(), localFiles.end(), std::back_inserter(_templateFiles));
-+            }
-         }
-     }
- 
-diff --git a/src/Gui/PreferencePackManager.h b/src/Gui/PreferencePackManager.h
-index 301e160df2..e5776e47a0 100644
---- a/src/Gui/PreferencePackManager.h
-+++ b/src/Gui/PreferencePackManager.h
-@@ -191,6 +191,11 @@ namespace Gui {
-          */
-         void importConfig(const std::string &packName, const boost::filesystem::path &path);
- 
-+        /**
-+         * Get a list of all mod directories.
-+         */
-+        std::vector<boost::filesystem::path> modPaths() const;
-+
-     private:
- 
-         void FindPreferencePacksInPackage(const boost::filesystem::path& mod);
 -- 
 2.44.1
 
diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 642c2fdf55a4..fde2d0564faa 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -22,6 +22,7 @@
   ode,
   opencascade-occt_7_6,
   opencascade-occt,
+  pcl,
   pkg-config,
   python311Packages,
   spaceNavSupport ? stdenv.hostPlatform.isLinux,
@@ -63,13 +64,13 @@ in
 freecad-utils.makeCustomizable (
   stdenv.mkDerivation (finalAttrs: {
     pname = "freecad";
-    version = "1.0.0";
+    version = "e990b456b9db3952cf785cb38619622415b13dca";
 
     src = fetchFromGitHub {
       owner = "FreeCAD";
       repo = "FreeCAD";
       rev = finalAttrs.version;
-      hash = "sha256-u7RYSImUMAgKaAQSAGCFha++RufpZ/QuHAirbSFOUCI=";
+      hash = "sha256-96Gvxc6fEAAIh01+FBwV8N21ObvlQuR6L5Xh/mbOQfs=";
       fetchSubmodules = true;
     };
 
@@ -104,6 +105,7 @@ freecad-utils.makeCustomizable (
         medfile
         mpi
         ode
+        pcl
         pivy
         ply # for openSCAD file support
         py-slvs
@@ -150,7 +152,6 @@ freecad-utils.makeCustomizable (
     patches = [
       ./0001-NIXOS-don-t-ignore-PYTHONPATH.patch
       ./0002-FreeCad-OndselSolver-pkgconfig.patch
-      ./0003-Gui-take-in-account-module-path-argument.patch
     ];
 
     cmakeFlags =
@@ -161,6 +162,7 @@ freecad-utils.makeCustomizable (
         "-DBUILD_FLAT_MESH:BOOL=ON"
         "-DINSTALL_TO_SITEPACKAGES=OFF"
         "-DFREECAD_USE_PYBIND11=ON"
+        "-DFREECAD_USE_PCL=ON"
       ]
       ++ lib.optionals (qtVersion == 5) [
         "-DBUILD_QT5=ON"
