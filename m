From: "Ate329" <justin.he814@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] create list option remotes
Date: Wed, 09 Oct 2024 21:58:11 +0000
Message-ID: <347605.patch.27dcd43faf78@nixpkgs.nixlore.dev>
In-Reply-To: <347605@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605/commits/27dcd43faf787fd5e48e9bce7d56fed8d767dffe
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/flatpak.md  | 17 +++++----
 nixos/modules/services/desktops/flatpak.nix | 38 ++++++++++++++++-----
 2 files changed, 40 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/desktops/flatpak.md b/nixos/modules/services/desktops/flatpak.md
index 0ef0da9f14af..03f54c6c85d8 100644
--- a/nixos/modules/services/desktops/flatpak.md
+++ b/nixos/modules/services/desktops/flatpak.md
@@ -32,6 +32,16 @@ Flatpak packages to be installed or removed through your {file}`configuration.ni
 {
   services.flatpak = {
     enable = true;
+    remotes = [
+      {
+        name = "flathub";
+        url = "https://flathub.org/repo/flathub.flatpakrepo";
+      }
+      {
+        name = "gnome";
+        url = "https://sdk.gnome.org/repo/flatpak/gnome-nightly.flatpakrepo";
+      }
+    ];
     packages = [ "org.blender.Blender" "net.ankiweb.Anki" ];
     removeUnmanagedPackages = true;
     update = {
@@ -41,21 +51,17 @@ Flatpak packages to be installed or removed through your {file}`configuration.ni
       };
       duringBuild = false;
     };
-    remote = {
-      name = "flathub";
-      url = "https://flathub.org/repo/flathub.flatpakrepo";
-    };
   };
 }
 ```
 
 This example configuration will:
 - Enable Flatpak
+- Add the specified Flatpak remotes (Flathub and GNOME nightly in this example)
 - Ensure the specified packages are installed (Blender and Anki in this example)
 - Remove any Flatpak packages not listed in the `packages` option (if `removeUnmanagedPackages` is true)
 - Enable automatic weekly updates of Flatpak packages
 - Disable package updates when building your system
-- Add the Flathub remote repository
 
 Important notes:
 - Package versions are managed by Flatpak's servers, not nixpkgs.
@@ -63,7 +69,6 @@ Important notes:
 - The `update.auto.enable` option defaults to `false`. When set to `true`, it allows automatic updates of installed Flatpak packages.
 - The `update.auto.onCalendar` option uses systemd calendar syntax. If not set, no timer will be created even if `update.auto.enable` is `true`.
 - The `update.duringBuild` option defaults to `false`. When set to `true`, it updates Flatpak packages during system rebuild.
-- The `remote` option is `null` by default. If set, it adds the specified Flatpak remote repository. If `null`, no remote will be added automatically.
 
 Be aware that while Flatpak packages are managed through NixOS, they operate in a somewhat separate environment. If you encounter issues with a Flatpak package:
 - First, check if the issue is related to NixOS configuration, such as missing portals or system dependencies.
diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
index 55e6c050cc0e..a6040034b88f 100644
--- a/nixos/modules/services/desktops/flatpak.nix
+++ b/nixos/modules/services/desktops/flatpak.nix
@@ -103,8 +103,8 @@ in
         };
       };
 
-      remote = lib.mkOption {
-        type = lib.types.nullOr (
+      remotes = lib.mkOption {
+        type = lib.types.listOf (
           lib.types.submodule {
             options = {
               name = lib.mkOption {
@@ -118,12 +118,18 @@ in
             };
           }
         );
-        default = null;
-        example = {
-          name = "flathub";
-          url = "https://flathub.org/repo/flathub.flatpakrepo";
-        };
-        description = "Flatpak remote to add. If null, no remote will be added automatically.";
+        default = [ ];
+        example = [
+          {
+            name = "flathub";
+            url = "https://flathub.org/repo/flathub.flatpakrepo";
+          }
+          {
+            name = "gnome";
+            url = "https://sdk.gnome.org/repo/flatpak/gnome-nightly.flatpakrepo";
+          }
+        ];
+        description = "List of Flatpak remotes to add.";
       };
     };
   };
@@ -157,7 +163,21 @@ in
 
     # Activation script for installation and optionally updating during build
     system.activationScripts.flatpak-setup = ''
-      echo "Managing Flatpak packages..."
+      set -eou pipefail
+
+      # Handle remotes
+      for remote in ${toString cfg.remotes}; do
+        remote_name=$(echo $remote | jq -r .name)
+        remote_url=$(echo $remote | jq -r .url)
+        if ! ${flatpakCommand} remotes | grep -q "^$remote_name"; then
+          echo "Adding Flatpak remote: $remote_name"
+          ${flatpakCommand} remote-add --if-not-exists "$remote_name" "$remote_url"
+        else
+          echo "Flatpak remote already exists: $remote_name"
+        fi
+      done
+
+      echo "Installing specified Flatpak packages..."
       ${manageFlatpaks}
     '';
 
