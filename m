From: "Grraahaam" <72856427+Grraahaam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: add declarative gnome extensions management using dconf
Date: Sun, 15 Dec 2024 19:45:27 +0000
Message-ID: <365427.patch.d585c845c21b@nixpkgs.nixlore.dev>
In-Reply-To: <365427@nixpkgs.nixlore.dev>
References: <365427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365427/commits/d585c845c21be6a635965d905184ca5f7c381159
X-GitHub-Login: Grraahaam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.md    | 79 +++++++++++++++++--
 1 file changed, 72 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.md b/nixos/modules/services/x11/desktop-managers/gnome.md
index f959c0912652..e513ad4cc73b 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.md
+++ b/nixos/modules/services/x11/desktop-managers/gnome.md
@@ -120,17 +120,82 @@ You can install them like any other package:
 
 ```nix
 {
-  environment.systemPackages = [
-    gnomeExtensions.dash-to-dock
-    gnomeExtensions.gsconnect
-    gnomeExtensions.mpris-indicator-button
+  environment.systemPackages = with pkgs.gnomeExtensions; [
+    dash-to-dock
+    gsconnect
+    mpris-indicator-button
   ];
 }
 ```
 
-Unfortunately, we lack a way for these to be managed in a completely declarative way.
-So you have to enable them manually with an Extensions application.
-It is possible to use a [GSettings override](#sec-gnome-gsettings-overrides) for this on `org.gnome.shell.enabled-extensions`, but that will only influence the default value.
+Enable them with the `dconf` module:
+
+```nix
+programs.dconf = {
+  enable = true;
+  profiles.user.databases = [{
+    settings = with lib.gvariant; {
+      "org/gnome/shell" = {
+        enabled-extensions = [
+          pkgs.gnomeExtensions.dash-to-dock.extensionUuid
+          pkgs.gnomeExtensions.gsconnect.extensionUuid
+          pkgs.gnomeExtensions.mpris-indicator-button.extensionUuid
+        ];
+      };
+    };
+  }];
+}
+```
+
+Here's an example to install and enable all your Gnome extensions dynamically:
+
+```nix
+{ pkgs, lib, ... }:
+
+let
+  # all gnome extensions to install and enable 
+  extensions = with pkgs.gnomeExtensions; [
+    dask-to-dock
+    blur-my-shell
+  ];
+in
+{
+  environment.systemPackages = extensions;
+  
+  programs.dconf = {
+    enable = true;
+    profiles.user.databases = [{
+      settings = with lib.gvariant; {
+        "org/gnome/shell" = {
+          enabled-extensions =
+            builtins.map
+              (x: x.extensionUuid)
+              (lib.filter (p: p ? extensionUuid) extensions);
+        };
+      };
+    }];
+  };
+}
+```
+
+Editing your extensions' settings can be done through `dconf`:
+```nix
+programs.dconf = {
+  enable = true;
+  profiles.user.databases = [{
+    settings = with lib.gvariant; {
+      "org/gnome/shell/extensions/system-monitor" = {
+          disk-display = true;
+          disk-graph-width = graphWidth;
+      };
+    };
+  }];
+}
+``` 
+
+::: {.tip}
+If your extensions aren't enabled after a `nixos-rebuild switch`, run `dconf reset /org/gnome/shell/disabled-extensions` and `dconf reset /org/gnome/shell/enabled-extensions`, to make sure `dconf` follows what's in your config.
+:::
 
 ## GSettings Overrides {#sec-gnome-gsettings-overrides}
 
