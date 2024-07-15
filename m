From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] budgie-gsettings-override: move from budgie scope to top-level
Date: Mon, 15 Jul 2024 15:37:56 +0000
Message-ID: <327402.patch.51bfa7985c4a@nixpkgs.nixlore.dev>
In-Reply-To: <327402@nixpkgs.nixlore.dev>
References: <327402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327402/commits/51bfa7985c4a2a5822e8e2e2887533c05cfc705f
X-GitHub-Login: Montmorency
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/budgie.nix  |  2 +-
 .../bu/budgie-gsettings-overrides/package.nix | 82 +++++++++++++++++++
 .../budgie-gsettings-overrides/default.nix    | 82 -------------------
 pkgs/desktops/budgie/default.nix              |  1 -
 4 files changed, 83 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/by-name/bu/budgie-gsettings-overrides/package.nix
 delete mode 100644 pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/budgie.nix b/nixos/modules/services/x11/desktop-managers/budgie.nix
index 64ef6e4f4b30..38c4142bc8a1 100644
--- a/nixos/modules/services/x11/desktop-managers/budgie.nix
+++ b/nixos/modules/services/x11/desktop-managers/budgie.nix
@@ -8,7 +8,7 @@ let
   nixos-background-light = pkgs.nixos-artwork.wallpapers.nineish;
   nixos-background-dark = pkgs.nixos-artwork.wallpapers.nineish-dark-gray;
 
-  nixos-gsettings-overrides = pkgs.budgie.budgie-gsettings-overrides.override {
+  nixos-gsettings-overrides = pkgs.budgie-gsettings-overrides.override {
     inherit (cfg) extraGSettingsOverrides extraGSettingsOverridePackages;
     inherit nixos-background-dark nixos-background-light;
   };
diff --git a/pkgs/by-name/bu/budgie-gsettings-overrides/package.nix b/pkgs/by-name/bu/budgie-gsettings-overrides/package.nix
new file mode 100644
index 000000000000..f45a033a8732
--- /dev/null
+++ b/pkgs/by-name/bu/budgie-gsettings-overrides/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  runCommand,
+  budgie-desktop,
+  budgie-desktop-view,
+  glib,
+  gsettings-desktop-schemas,
+  gnome,
+  nixos-artwork,
+  nixos-background-light ? nixos-artwork.wallpapers.nineish,
+  nixos-background-dark ? nixos-artwork.wallpapers.nineish-dark-gray,
+  extraGSettingsOverrides ? "",
+  extraGSettingsOverridePackages ? [ ],
+}:
+
+let
+  inherit (lib) concatMapStringsSep;
+
+  gsettingsOverrides = ''
+    [org.gnome.desktop.background:Budgie]
+    picture-uri="file://${nixos-background-light.gnomeFilePath}"
+    picture-uri-dark="file://${nixos-background-dark.gnomeFilePath}"
+
+    [org.gnome.desktop.screensaver:Budgie]
+    picture-uri="file://${nixos-background-dark.gnomeFilePath}"
+
+    [org.gnome.desktop.interface:Budgie]
+    gtk-theme="Qogir"
+    icon-theme="Qogir"
+    cursor-theme="Qogir"
+    font-name="Noto Sans 10"
+    document-font-name="Noto Sans 10"
+    monospace-font-name="Hack 10"
+
+    [org.gnome.desktop.wm.preferences:Budgie]
+    titlebar-font="Noto Sans Bold 10"
+
+    [org.gnome.mutter:Budgie]
+    edge-tiling=true
+
+    [com.solus-project.budgie-menu:Budgie]
+    use-default-menu-icon=true
+
+    [com.solus-project.budgie-panel:Budgie]
+    dark-theme=false
+    builtin-theme=false
+
+    [com.solus-project.icon-tasklist:Budgie]
+    pinned-launchers=["nemo.desktop", "firefox.desktop", "vlc.desktop"]
+
+    [org.buddiesofbudgie.budgie-desktop-view:Budgie]
+    show=true
+    show-active-mounts=true
+
+    ${extraGSettingsOverrides}
+  '';
+
+  gsettingsOverridePackages = [
+    budgie-desktop
+    budgie-desktop-view
+    gsettings-desktop-schemas
+    gnome.mutter
+  ] ++ extraGSettingsOverridePackages;
+
+in
+runCommand "budgie-gsettings-overrides" { preferLocalBuild = true; } ''
+  data_dir="$out/share/gsettings-schemas/nixos-gsettings-overrides"
+  schema_dir="$data_dir/glib-2.0/schemas"
+  mkdir -p "$schema_dir"
+
+  ${concatMapStringsSep "\n" (
+    pkg:
+    "cp -rf \"${glib.getSchemaPath pkg}\"/*.xml \"${glib.getSchemaPath pkg}\"/*.gschema.override \"$schema_dir\""
+  ) gsettingsOverridePackages}
+
+  chmod -R a+w "$data_dir"
+  cat - > "$schema_dir/zz-nixos-defaults.gschema.override" <<- EOF
+  ${gsettingsOverrides}
+  EOF
+
+  ${glib.dev}/bin/glib-compile-schemas --strict "$schema_dir"
+''
diff --git a/pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix b/pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix
deleted file mode 100644
index f45a033a8732..000000000000
--- a/pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  runCommand,
-  budgie-desktop,
-  budgie-desktop-view,
-  glib,
-  gsettings-desktop-schemas,
-  gnome,
-  nixos-artwork,
-  nixos-background-light ? nixos-artwork.wallpapers.nineish,
-  nixos-background-dark ? nixos-artwork.wallpapers.nineish-dark-gray,
-  extraGSettingsOverrides ? "",
-  extraGSettingsOverridePackages ? [ ],
-}:
-
-let
-  inherit (lib) concatMapStringsSep;
-
-  gsettingsOverrides = ''
-    [org.gnome.desktop.background:Budgie]
-    picture-uri="file://${nixos-background-light.gnomeFilePath}"
-    picture-uri-dark="file://${nixos-background-dark.gnomeFilePath}"
-
-    [org.gnome.desktop.screensaver:Budgie]
-    picture-uri="file://${nixos-background-dark.gnomeFilePath}"
-
-    [org.gnome.desktop.interface:Budgie]
-    gtk-theme="Qogir"
-    icon-theme="Qogir"
-    cursor-theme="Qogir"
-    font-name="Noto Sans 10"
-    document-font-name="Noto Sans 10"
-    monospace-font-name="Hack 10"
-
-    [org.gnome.desktop.wm.preferences:Budgie]
-    titlebar-font="Noto Sans Bold 10"
-
-    [org.gnome.mutter:Budgie]
-    edge-tiling=true
-
-    [com.solus-project.budgie-menu:Budgie]
-    use-default-menu-icon=true
-
-    [com.solus-project.budgie-panel:Budgie]
-    dark-theme=false
-    builtin-theme=false
-
-    [com.solus-project.icon-tasklist:Budgie]
-    pinned-launchers=["nemo.desktop", "firefox.desktop", "vlc.desktop"]
-
-    [org.buddiesofbudgie.budgie-desktop-view:Budgie]
-    show=true
-    show-active-mounts=true
-
-    ${extraGSettingsOverrides}
-  '';
-
-  gsettingsOverridePackages = [
-    budgie-desktop
-    budgie-desktop-view
-    gsettings-desktop-schemas
-    gnome.mutter
-  ] ++ extraGSettingsOverridePackages;
-
-in
-runCommand "budgie-gsettings-overrides" { preferLocalBuild = true; } ''
-  data_dir="$out/share/gsettings-schemas/nixos-gsettings-overrides"
-  schema_dir="$data_dir/glib-2.0/schemas"
-  mkdir -p "$schema_dir"
-
-  ${concatMapStringsSep "\n" (
-    pkg:
-    "cp -rf \"${glib.getSchemaPath pkg}\"/*.xml \"${glib.getSchemaPath pkg}\"/*.gschema.override \"$schema_dir\""
-  ) gsettingsOverridePackages}
-
-  chmod -R a+w "$data_dir"
-  cat - > "$schema_dir/zz-nixos-defaults.gschema.override" <<- EOF
-  ${gsettingsOverrides}
-  EOF
-
-  ${glib.dev}/bin/glib-compile-schemas --strict "$schema_dir"
-''
diff --git a/pkgs/desktops/budgie/default.nix b/pkgs/desktops/budgie/default.nix
index 3561dce0b61e..80def65811a9 100644
--- a/pkgs/desktops/budgie/default.nix
+++ b/pkgs/desktops/budgie/default.nix
@@ -6,7 +6,6 @@ lib.makeScope newScope (
     inherit (self) callPackage;
   in
   {
-    budgie-gsettings-overrides = callPackage ./budgie-gsettings-overrides { };
     budgie-screensaver = callPackage ./budgie-screensaver { };
     budgie-session = callPackage ./budgie-session { };
     magpie = callPackage ./magpie { };
