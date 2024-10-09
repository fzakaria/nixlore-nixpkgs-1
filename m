From: "Ate329" <justin.he814@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] update script and config for unmanaged remotes
Date: Wed, 09 Oct 2024 21:58:13 +0000
Message-ID: <347605.patch.6f3177c98c29@nixpkgs.nixlore.dev>
In-Reply-To: <347605@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605/commits/6f3177c98c29e0ba237fae55c936dd0a4770e6cd
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/flatpak.md  |  8 +++++-
 nixos/modules/services/desktops/flatpak.nix | 27 ++++++++++++++++++++-
 2 files changed, 33 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/desktops/flatpak.md b/nixos/modules/services/desktops/flatpak.md
index cf4859cf7910..5509171f7624 100644
--- a/nixos/modules/services/desktops/flatpak.md
+++ b/nixos/modules/services/desktops/flatpak.md
@@ -44,6 +44,7 @@ Flatpak packages to be installed or removed through your {file}`configuration.ni
     ];
     packages = [ "org.blender.Blender" "net.ankiweb.Anki" ];
     removeUnmanagedPackages = true;
+    removeUnmanagedRemotes = true;
     update = {
       auto = {
         enable = true;
@@ -60,12 +61,14 @@ This example configuration will:
 - Add the specified Flatpak remotes (Flathub and GNOME nightly in this example)
 - Ensure the specified packages are installed (Blender and Anki in this example)
 - Remove any Flatpak packages not listed in the `packages` option (if `removeUnmanagedPackages` is true)
+- Remove any Flatpak remotes not listed in the `remotes` option (if `removeUnmanagedRemotes` is true)
 - Enable automatic weekly updates of Flatpak packages
 - Disable package updates when building your system
 
 Important notes:
 - Package versions are managed by Flatpak's servers, not nixpkgs.
 - The `removeUnmanagedPackages` option defaults to `false`.
+- The `removeUnmanagedRemotes` option defaults to `false`.
 - The `update.auto.enable` option defaults to `false`. When set to `true`, it allows automatic updates of installed Flatpak packages.
 - The `update.auto.onCalendar` option uses systemd calendar syntax. If not set, no timer will be created even if `update.auto.enable` is `true`.
 - The `update.duringBuild` option defaults to `false`. When set to `true`, it updates Flatpak packages during system rebuild.
@@ -101,4 +104,7 @@ $ flatpak run org.freedesktop.Bustle
 
 GNOME Software and KDE Discover offer a graphical interface for these tasks.
 
-Note: When using NixOS-integrated package management, manually installed packages may be removed if `removeUnmanagedPackages` is set to `true` and the package is not listed in the `packages` option. If automatic updates are disabled, you will need to manually update your Flatpak packages using the `flatpak update` command.
+Note: When using NixOS-integrated package management:
+- Manually installed packages may be removed if `removeUnmanagedPackages` is set to `true` and the package is not listed in the `packages` option.
+- Manually added remotes may be removed if `removeUnmanagedRemotes` is set to `true` and the remote is not listed in the `remotes` option.
+- If automatic updates are disabled, you will need to manually update your Flatpak packages using the `flatpak update` command.
diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
index 93084e033e5c..78dae8b2bcf4 100644
--- a/nixos/modules/services/desktops/flatpak.nix
+++ b/nixos/modules/services/desktops/flatpak.nix
@@ -136,6 +136,12 @@ in
         ];
         description = "List of Flatpak remotes to add. By default, includes Flathub.";
       };
+
+      removeUnmanagedRemotes = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Whether to remove Flatpak remotes not listed in 'remotes'.";
+      };
     };
   };
 
@@ -170,7 +176,24 @@ in
     system.activationScripts.flatpak-setup = ''
       set -eou pipefail
 
-      # Handle remotes
+      # Get list of configured remote names
+      configured_remotes=""
+      for remote in ${toString cfg.remotes}; do
+        remote_name=$(echo $remote | jq -r .name)
+        configured_remotes="$configured_remotes $remote_name"
+      done
+
+      ${lib.optionalString cfg.removeUnmanagedRemotes ''
+        # Remove remotes that are not in the config
+        for existing_remote in $(${flatpakCommand} remotes | cut -f1); do
+          if ! echo "$configured_remotes" | grep -q " $existing_remote "; then
+            echo "Removing unconfigured Flatpak remote: $existing_remote"
+            ${flatpakCommand} remote-delete --force "$existing_remote"
+          fi
+        done
+      ''}
+
+      # Add or update configured remotes
       for remote in ${toString cfg.remotes}; do
         remote_name=$(echo $remote | jq -r .name)
         remote_url=$(echo $remote | jq -r .url)
@@ -179,6 +202,8 @@ in
           ${flatpakCommand} remote-add --if-not-exists "$remote_name" "$remote_url"
         else
           echo "Flatpak remote already exists: $remote_name"
+          # Update the remote URL in case it changed
+          ${flatpakCommand} remote-modify --url "$remote_url" "$remote_name"
         fi
       done
 
