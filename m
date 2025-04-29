From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installation-cd-graphical-calamares-cosmic: init
Date: Tue, 29 Apr 2025 05:49:21 +0000
Message-ID: <402741.patch.732cf8d4e870@nixpkgs.nixlore.dev>
In-Reply-To: <402741@nixpkgs.nixlore.dev>
References: <402741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402741/commits/732cf8d4e870c72f783082b8072e7e371f9d53bc
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...allation-cd-graphical-calamares-cosmic.nix | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-cosmic.nix

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-cosmic.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-cosmic.nix
new file mode 100644
index 000000000000..abe79381f113
--- /dev/null
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-cosmic.nix
@@ -0,0 +1,71 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+{
+  imports = [ ./installation-cd-graphical-calamares.nix ];
+
+  isoImage.edition = lib.mkDefault "cosmic";
+  isoImage.configurationName = "COSMIC (Linux LTS)";
+
+  environment.pathsToLink = [ "/share/calamares" ];
+
+  services = {
+    desktopManager.cosmic.enable = true;
+    displayManager = {
+      # Greeter needs to be enabled to handle an idle logout and login
+      cosmic-greeter.enable = true;
+
+      # No need to have a lockscreen on an installer ISO, enable autologin
+      autoLogin = {
+        enable = true;
+        user = "nixos";
+      };
+    };
+  };
+
+  systemd.tmpfiles.rules =
+    let
+      desktopDir = "/home/nixos/Desktop";
+      filesInHomePerms = "0644 nixos users -";
+      dirsInHomePerms = "0755 nixos users - -";
+      CosmicAppList_favorites = "${pkgs.writeText "favorites" ''
+        [
+            "calamares",
+            "firefox",
+            "gparted",
+            "com.system76.CosmicFiles",
+            "com.system76.CosmicEdit",
+            "com.system76.CosmicTerm",
+            "com.system76.CosmicSettings",
+        ]''}";
+    in
+    [
+      # Need to create ${desktopDir} first or we get an ownership issue because
+      # otherwise ${desktopDir} gets the ownership of `root:root`.
+      "d ${desktopDir} ${dirsInHomePerms}"
+      "L+ ${desktopDir}/calamares.desktop ${filesInHomePerms} ${pkgs.calamares-nixos}/share/applications/calamares.desktop"
+      "L+ ${desktopDir}/firefox.desktop ${filesInHomePerms} ${pkgs.firefox}/share/applications/firefox.desktop"
+      "L+ ${desktopDir}/gparted.desktop ${filesInHomePerms} ${pkgs.gparted}/share/applications/gparted.desktop"
+      "L+ ${desktopDir}/nixos-manual.desktop ${filesInHomePerms} /run/current-system/sw/share/applications/nixos-manual.desktop"
+
+      # Same as ${desktopDir}, need to create all directories in the hierarchy
+      "d /home/nixos/.config ${dirsInHomePerms}"
+      "d /home/nixos/.config/cosmic ${dirsInHomePerms}"
+      "d /home/nixos/.config/cosmic/com.system76.CosmicAppList ${dirsInHomePerms}"
+      "d /home/nixos/.config/cosmic/com.system76.CosmicAppList/v1 ${dirsInHomePerms}"
+      "L+ /home/nixos/.config/cosmic/com.system76.CosmicAppList/v1/favorites ${filesInHomePerms} ${CosmicAppList_favorites}"
+    ];
+
+  specialisation = {
+    cosmic_latest_kernel.configuration =
+      { config, ... }:
+      {
+        imports = [ ./latest-kernel.nix ];
+        isoImage.configurationName = lib.mkForce "COSMIC (Linux ${config.boot.kernelPackages.kernel.version})";
+      };
+  };
+}
