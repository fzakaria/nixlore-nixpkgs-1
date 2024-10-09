From: "Ate329" <justin.he814@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/flatpak: allow flatpaks to be managed declaratively
Date: Wed, 09 Oct 2024 21:58:08 +0000
Message-ID: <347605.patch.ea9ac7437dd3@nixpkgs.nixlore.dev>
In-Reply-To: <347605@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605/commits/ea9ac7437dd3d82fd16f2c0da4cb04a6bd8a25d3
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 nixos/modules/services/desktops/flatpak.md  |  60 ++++++++-
 nixos/modules/services/desktops/flatpak.nix | 142 +++++++++++++++++++-
 2 files changed, 195 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/desktops/flatpak.md b/nixos/modules/services/desktops/flatpak.md
index 5299b32a03c7..2a1f08a51b35 100644
--- a/nixos/modules/services/desktops/flatpak.md
+++ b/nixos/modules/services/desktops/flatpak.md
@@ -25,9 +25,59 @@ in other cases, you will need to add something like the following to your
 }
 ```
 
-Then, you will need to add a repository, for example,
+## NixOS-integrated Flatpak Package Management {#nixos-integrated-flatpak-package-management}
+NixOS now supports integrated management of Flatpak packages. You can specify
+Flatpak packages to be installed or removed through your {file}`configuration.nix`:
+```nix
+{
+  services.flatpak = {
+    enable = true;
+    packages = [ "org.blender.Blender" "net.ankiweb.Anki" ];
+    removeUnmanagedPackages = true;
+    update = {
+      auto = {
+        enable = true;
+        onCalendar = "weekly";
+      };
+      duringBuild = false;
+    };
+    remote = {
+      name = "flathub";
+      url = "https://flathub.org/repo/flathub.flatpakrepo";
+    };
+  };
+}
+```
+
+This example configuration will:
+- Enable Flatpak
+- Ensure the specified packages are installed (Blender and Anki in this example)
+- Remove any Flatpak packages not listed in the `packages` option (if `removeUnmanagedPackages` is true)
+- Enable automatic weekly updates of Flatpak packages
+- Disable package updates when building your system
+- Add the Flathub remote repository
+
+Important notes:
+- Package versions are managed by Flatpak's servers, not nixpkgs.
+- The `removeUnmanagedPackages` option defaults to `false`.
+- The `update.auto.enable` option defaults to `false`. When set to `true`, it allows automatic updates of installed Flatpak packages.
+- The `update.auto.onCalendar` option uses systemd calendar syntax. If not set, no timer will be created even if `update.auto.enable` is `true`.
+- The `update.duringBuild` option defaults to `false`. When set to `true`, it updates Flatpak packages during system rebuild.
+- The `remote` option is `null` by default. If set, it adds the specified Flatpak remote repository. If `null`, no remote will be added automatically.
+
+Be aware that while Flatpak packages are managed through NixOS, they operate in a somewhat separate environment. If you encounter issues with a Flatpak package:
+- First, check if the issue is related to NixOS configuration, such as missing portals or system dependencies.
+- If the problem seems to be with the Flatpak package itself, then it's best to check with the upstream project.
+
+Remember that the NixOS Flatpak integration might also have its own quirks, so consider if the problem could be related to how NixOS is managing Flatpak when troubleshooting.
+
+## Manual Package Management {#manual-package-management}
+If you prefer to manage Flatpak packages manually, you can still do so.
+
+First, you will need to add a repository, for example,
 [Flathub](https://github.com/flatpak/flatpak/wiki),
 either using the following commands:
+
 ```ShellSession
 $ flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
 $ flatpak update
@@ -35,10 +85,14 @@ $ flatpak update
 or by opening the
 [repository file](https://flathub.org/repo/flathub.flatpakrepo) in GNOME Software.
 
-Finally, you can search and install programs:
+Then, you can search and install programs:
+
 ```ShellSession
 $ flatpak search bustle
 $ flatpak install flathub org.freedesktop.Bustle
 $ flatpak run org.freedesktop.Bustle
 ```
-Again, GNOME Software offers graphical interface for these tasks.
+
+GNOME Software and KDE Discover offer a graphical interface for these tasks.
+
+Note: When using NixOS-integrated package management, manually installed packages may be removed if `removeUnmanagedPackages` is set to `true` and the package is not listed in the `packages` option. If automatic updates are disabled, you will need to manually update your Flatpak packages using the `flatpak update` command.
diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
index 5756738c9fda..55e6c050cc0e 100644
--- a/nixos/modules/services/desktops/flatpak.nix
+++ b/nixos/modules/services/desktops/flatpak.nix
@@ -1,4 +1,3 @@
-# flatpak service.
 {
   config,
   lib,
@@ -8,8 +7,49 @@
 
 let
   cfg = config.services.flatpak;
-in
 
+  flatpakCommand = "${cfg.package}/bin/flatpak";
+
+  manageFlatpaks = pkgs.writeShellScript "manage-flatpaks" ''
+    set -eou pipefail
+
+    ${lib.optionalString (cfg.remote != null) ''
+      if ! ${flatpakCommand} remotes | grep -q "^${cfg.remote.name}"; then
+        echo "Adding Flatpak remote: ${cfg.remote.name}"
+        ${flatpakCommand} remote-add --if-not-exists "${cfg.remote.name}" "${cfg.remote.url}"
+      else
+        echo "Flatpak remote already exists: ${cfg.remote.name}"
+      fi
+    ''}
+
+    echo "Installing specified Flatpak packages..."
+    for pkg in ${toString cfg.packages}; do
+      if ! ${flatpakCommand} info "$pkg" &>/dev/null; then
+        echo "Installing Flatpak package: $pkg"
+        ${flatpakCommand} install --assumeyes "$pkg"
+      else
+        echo "Flatpak package already installed: $pkg"
+      fi
+    done
+
+    ${lib.optionalString cfg.removeUnmanagedPackages ''
+      echo "Removing unmanaged Flatpak packages..."
+      installed_pkgs=$(${flatpakCommand} list --app --columns=application)
+      for pkg in $installed_pkgs; do
+        if ! echo "${toString cfg.packages}" | grep -q "$pkg"; then
+          echo "Removing Flatpak package: $pkg"
+          ${flatpakCommand} uninstall --assumeyes "$pkg"
+        fi
+      done
+    ''}
+
+    ${lib.optionalString cfg.update.duringBuild ''
+      echo "Updating all Flatpak packages..."
+      ${flatpakCommand} update --assumeyes
+    ''}
+  '';
+
+in
 {
   meta = {
     doc = ./flatpak.md;
@@ -22,12 +62,73 @@ in
       enable = lib.mkEnableOption "flatpak";
 
       package = lib.mkPackageOption pkgs "flatpak" { };
+
+      packages = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [ ];
+        example = [
+          "org.blender.Blender"
+          "net.ankiweb.Anki"
+        ];
+        description = "List of Flatpak packages to install or update.";
+      };
+
+      removeUnmanagedPackages = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Whether to remove Flatpak packages not listed in 'packages'.";
+      };
+
+      update = {
+        auto = {
+          enable = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+            description = "Whether to automatically update Flatpak packages.";
+          };
+          onCalendar = lib.mkOption {
+            type = lib.types.nullOr lib.types.str;
+            default = null;
+            example = "weekly";
+            description = ''
+              When to perform automatic updates. Uses systemd calendar format. If null, no timer will be created.
+              See systemd.time for more information on the calendar event syntax.
+            '';
+          };
+        };
+        duringBuild = lib.mkOption {
+          type = lib.types.bool;
+          default = false;
+          description = "Whether to update Flatpak packages during system rebuild.";
+        };
+      };
+
+      remote = lib.mkOption {
+        type = lib.types.nullOr (
+          lib.types.submodule {
+            options = {
+              name = lib.mkOption {
+                type = lib.types.str;
+                description = "Name of the Flatpak remote.";
+              };
+              url = lib.mkOption {
+                type = lib.types.str;
+                description = "URL of the Flatpak remote.";
+              };
+            };
+          }
+        );
+        default = null;
+        example = {
+          name = "flathub";
+          url = "https://flathub.org/repo/flathub.flatpakrepo";
+        };
+        description = "Flatpak remote to add. If null, no remote will be added automatically.";
+      };
     };
   };
 
-  ###### implementation
   config = lib.mkIf cfg.enable {
-
     assertions = [
       {
         assertion = (config.xdg.portal.enable == true);
@@ -54,6 +155,39 @@ in
       "/var/lib/flatpak/exports"
     ];
 
+    # Activation script for installation and optionally updating during build
+    system.activationScripts.flatpak-setup = ''
+      echo "Managing Flatpak packages..."
+      ${manageFlatpaks}
+    '';
+
+    # Systemd service for automatic updates
+    systemd.services.flatpak-update = lib.mkIf cfg.update.auto.enable {
+      description = "Flatpak package updates";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      path = [ cfg.package ];
+      script = ''
+        ${flatpakCommand} update --assumeyes
+      '';
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+      };
+    };
+
+    systemd.timers.flatpak-update =
+      lib.mkIf (cfg.update.auto.enable && cfg.update.auto.onCalendar != null)
+        {
+          wantedBy = [ "timers.target" ];
+          timerConfig = {
+            OnCalendar = cfg.update.auto.onCalendar;
+            Persistent = true;
+            Unit = "flatpak-update.service";
+          };
+        };
+
     # It has been possible since https://github.com/flatpak/flatpak/releases/tag/1.3.2
     # to build a SELinux policy module.
 
