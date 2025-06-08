From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnomeExtensions.gtk4-desktop-icons-ng-ding: update patch
Date: Sun, 08 Jun 2025 03:55:24 +0000
Message-ID: <414907.patch.547ccb4e988d@nixpkgs.nixlore.dev>
In-Reply-To: <414907@nixpkgs.nixlore.dev>
References: <414907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414907/commits/547ccb4e988d35e696ecdbb5281f284348b2e3fd
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/extensionOverrides.nix   |  1 -
 .../gtk4-ding_at_smedius.gitlab.com.patch     | 22 -------------------
 2 files changed, 23 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index 1045d8f7f266..c3ebb90d377f 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -142,7 +142,6 @@ lib.trivial.pipe super [
         xdg_utils = xdg-utils;
         gtk_update_icon_cache = "${gtk4.out}/bin/gtk4-update-icon-cache";
         update_desktop_database = "${desktop-file-utils.out}/bin/update-desktop-database";
-        xdg_user_dirs = lib.getExe xdg-user-dirs;
         nautilus_gsettings_path = glib.getSchemaPath nautilus;
       })
     ];
diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch
index 315c3e87d74d..7de9259d30dd 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch
+++ b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch
@@ -26,28 +26,6 @@ index 42cb878c..929ddce2 100755
                      `${GLib.path_get_dirname(appDesktopFile)}`
                  );
  
-diff --git a/app/adwPreferencesWindow.js b/app/adwPreferencesWindow.js
-index 93d53554..8f5bb8fe 100644
---- a/app/adwPreferencesWindow.js
-+++ b/app/adwPreferencesWindow.js
-@@ -540,7 +540,7 @@ const AdwPreferencesWindow = class {
-     }
- 
-     setDesktopFolder(path) {
--        const command = 'xdg-user-dirs-update --set DESKTOP';
-+        const command = '@xdg_user_dirs@/bin/xdg-user-dirs-update --set DESKTOP';
- 
-         try {
-             GLib.spawn_command_line_async(
-@@ -564,7 +564,7 @@ const AdwPreferencesWindow = class {
-     }
- 
-     getCurrentDesktopFolder() {
--        const command = 'xdg-user-dir DESKTOP';
-+        const command = '@xdg_user_dirs@/bin/xdg-user-dir DESKTOP';
-         const decoder = new TextDecoder();
-         const [, out,, status] = GLib.spawn_command_line_sync(command);
- 
 diff --git a/app/enums.js b/app/enums.js
 index 5434fa7a..e36d3670 100644
 --- a/app/enums.js
