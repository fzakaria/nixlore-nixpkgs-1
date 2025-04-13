From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chore: remove unused patch file
Date: Sun, 13 Apr 2025 15:36:44 +0000
Message-ID: <398393.patch.97ac886886ce@nixpkgs.nixlore.dev>
In-Reply-To: <398393@nixpkgs.nixlore.dev>
References: <398393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398393/commits/97ac886886ce979ec1cbef34fc297e717ef5c182
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...take-in-account-module-path-argument.patch | 52 -------------------
 1 file changed, 52 deletions(-)
 delete mode 100644 pkgs/by-name/fr/freecad/0003-Gui-take-in-account-module-path-argument.patch

diff --git a/pkgs/by-name/fr/freecad/0003-Gui-take-in-account-module-path-argument.patch b/pkgs/by-name/fr/freecad/0003-Gui-take-in-account-module-path-argument.patch
deleted file mode 100644
index fb51658c1302..000000000000
--- a/pkgs/by-name/fr/freecad/0003-Gui-take-in-account-module-path-argument.patch
+++ /dev/null
@@ -1,52 +0,0 @@
-From 23ddb6ff148ec5c27da050ba0eb7a2e449b8450b Mon Sep 17 00:00:00 2001
-From: Yury Shvedov <yury.shvedov@kaspersky.com>
-Date: Mon, 4 Nov 2024 14:22:22 +0300
-Subject: [PATCH] Gui: take in account module-path argument
-
-Use paths passed with `--module-path` argument to search for preference
-packs
-
-Change-Id: If168dbd99a826757290ee6b918f5b712305fe2bb
----
- src/Gui/DlgPreferencePackManagementImp.cpp | 16 +++++----
- src/Gui/PreferencePackManager.cpp          | 39 +++++++++++++++++-----
- src/Gui/PreferencePackManager.h            |  5 +++
- 3 files changed, 44 insertions(+), 16 deletions(-)
-
-diff --git a/src/Gui/DlgPreferencePackManagementImp.cpp b/src/Gui/DlgPreferencePackManagementImp.cpp
-index a1a0dad41a..50f3982f21 100644
---- a/src/Gui/Dialogs/DlgPreferencePackManagementImp.cpp
-+++ b/src/Gui/Dialogs/DlgPreferencePackManagementImp.cpp
-@@ -54,7 +54,7 @@ void DlgPreferencePackManagementImp::showEvent(QShowEvent* event)
-     // but can only disable individual installed packs (though we can completely uninstall the pack's
-     // containing Addon by redirecting to the Addon Manager).
-     auto savedPreferencePacksDirectory = fs::path(App::Application::getUserAppDataDir()) / "SavedPreferencePacks";
--    auto modDirectory = fs::path(App::Application::getUserAppDataDir()) / "Mod";
-+    auto modDirectories = Application::Instance->prefPackManager()->modPaths();
-     auto resourcePath = fs::path(App::Application::getResourceDir()) / "Gui" / "PreferencePacks";
- 
-     // The displayed tree has two levels: at the toplevel is either "User-Saved Packs" or the name
-@@ -66,12 +66,14 @@ void DlgPreferencePackManagementImp::showEvent(QShowEvent* event)
-     auto builtinPacks = getPacksFromDirectory(resourcePath);
- 
-     std::map<std::string, std::vector<std::string>> installedPacks;
--    if (fs::exists(modDirectory) && fs::is_directory(modDirectory)) {
--        for (const auto& mod : fs::directory_iterator(modDirectory)) {
--            auto packs = getPacksFromDirectory(mod);
--            if (!packs.empty()) {
--                auto modName = mod.path().filename().string();
--                installedPacks.emplace(modName, packs);
-+    for (const auto& modDirectory : modDirectories) {
-+        if (fs::exists(modDirectory) && fs::is_directory(modDirectory)) {
-+            for (const auto& mod : fs::directory_iterator(modDirectory)) {
-+                auto packs = getPacksFromDirectory(mod);
-+                if (!packs.empty()) {
-+                    auto modName = mod.path().filename().string();
-+                    installedPacks.emplace(modName, packs);
-+                }
-             }
-         }
-     }
--- 
-2.44.1
-
