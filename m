From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] cinnamon-gsettings-overrides: Move from cinnamon scope to top-level
Date: Mon, 22 Jul 2024 16:46:03 +0000
Message-ID: <329199.patch.22b54a6e7fe1@nixpkgs.nixlore.dev>
In-Reply-To: <329199@nixpkgs.nixlore.dev>
References: <329199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329199/commits/22b54a6e7fe1c96069c0f73faa78d70be73ca6ef
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/desktop-managers/cinnamon.nix         |  2 +-
 .../cinnamon-gsettings-overrides/package.nix  | 73 +++++++++++++++++++
 .../cinnamon-gsettings-overrides/default.nix  | 73 -------------------
 pkgs/desktops/cinnamon/default.nix            |  5 +-
 4 files changed, 76 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix
 delete mode 100644 pkgs/desktops/cinnamon/cinnamon-gsettings-overrides/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index 67a7d64080d5..b83580e741eb 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -7,7 +7,7 @@ let
   cfg = config.services.xserver.desktopManager.cinnamon;
   serviceCfg = config.services.cinnamon;
 
-  nixos-gsettings-overrides = pkgs.cinnamon.cinnamon-gsettings-overrides.override {
+  nixos-gsettings-overrides = pkgs.cinnamon-gsettings-overrides.override {
     extraGSettingsOverridePackages = cfg.extraGSettingsOverridePackages;
     extraGSettingsOverrides = cfg.extraGSettingsOverrides;
   };
diff --git a/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix b/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix
new file mode 100644
index 000000000000..7234d00d9c06
--- /dev/null
+++ b/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix
@@ -0,0 +1,73 @@
+{ lib
+, runCommand
+, nixos-artwork
+, glib
+, gnome-terminal
+, gtk3
+, gsettings-desktop-schemas
+, extraGSettingsOverrides ? ""
+, extraGSettingsOverridePackages ? [ ]
+, mint-artwork
+
+, muffin
+, nemo
+, xapp
+, cinnamon-desktop
+, cinnamon-session
+, cinnamon-settings-daemon
+, cinnamon-common
+, bulky
+}:
+
+let
+
+  inherit (lib) concatMapStringsSep;
+
+  gsettingsOverridePackages = [
+    # from
+    mint-artwork
+
+    # on
+    bulky
+    muffin
+    nemo
+    xapp
+    cinnamon-desktop
+    cinnamon-session
+    cinnamon-settings-daemon
+    cinnamon-common
+    gnome-terminal
+    gsettings-desktop-schemas
+    gtk3
+  ] ++ extraGSettingsOverridePackages;
+
+  gsettingsOverrides = ''
+    # Use Fedora's default to make text readable and
+    # restore ununified menu.
+    # https://github.com/NixOS/nixpkgs/issues/200017
+    [org.gnome.Terminal.Legacy.Settings]
+    theme-variant='dark'
+    unified-menu=false
+
+    ${extraGSettingsOverrides}
+  '';
+in
+
+# TODO: Having https://github.com/NixOS/nixpkgs/issues/54150 would supersede this
+runCommand "cinnamon-gsettings-overrides" { preferLocalBuild = true; }
+  ''
+    data_dir="$out/share/gsettings-schemas/nixos-gsettings-overrides"
+    schema_dir="$data_dir/glib-2.0/schemas"
+
+    mkdir -p "$schema_dir"
+
+    ${concatMapStringsSep "\n" (pkg: "cp -rf \"${glib.getSchemaPath pkg}\"/*.xml \"${glib.getSchemaPath pkg}\"/*.gschema.override \"$schema_dir\"") gsettingsOverridePackages}
+
+    chmod -R a+w "$data_dir"
+
+    cat - > "$schema_dir/nixos-defaults.gschema.override" <<- EOF
+    ${gsettingsOverrides}
+    EOF
+
+    ${glib.dev}/bin/glib-compile-schemas --strict "$schema_dir"
+  ''
diff --git a/pkgs/desktops/cinnamon/cinnamon-gsettings-overrides/default.nix b/pkgs/desktops/cinnamon/cinnamon-gsettings-overrides/default.nix
deleted file mode 100644
index 7234d00d9c06..000000000000
--- a/pkgs/desktops/cinnamon/cinnamon-gsettings-overrides/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{ lib
-, runCommand
-, nixos-artwork
-, glib
-, gnome-terminal
-, gtk3
-, gsettings-desktop-schemas
-, extraGSettingsOverrides ? ""
-, extraGSettingsOverridePackages ? [ ]
-, mint-artwork
-
-, muffin
-, nemo
-, xapp
-, cinnamon-desktop
-, cinnamon-session
-, cinnamon-settings-daemon
-, cinnamon-common
-, bulky
-}:
-
-let
-
-  inherit (lib) concatMapStringsSep;
-
-  gsettingsOverridePackages = [
-    # from
-    mint-artwork
-
-    # on
-    bulky
-    muffin
-    nemo
-    xapp
-    cinnamon-desktop
-    cinnamon-session
-    cinnamon-settings-daemon
-    cinnamon-common
-    gnome-terminal
-    gsettings-desktop-schemas
-    gtk3
-  ] ++ extraGSettingsOverridePackages;
-
-  gsettingsOverrides = ''
-    # Use Fedora's default to make text readable and
-    # restore ununified menu.
-    # https://github.com/NixOS/nixpkgs/issues/200017
-    [org.gnome.Terminal.Legacy.Settings]
-    theme-variant='dark'
-    unified-menu=false
-
-    ${extraGSettingsOverrides}
-  '';
-in
-
-# TODO: Having https://github.com/NixOS/nixpkgs/issues/54150 would supersede this
-runCommand "cinnamon-gsettings-overrides" { preferLocalBuild = true; }
-  ''
-    data_dir="$out/share/gsettings-schemas/nixos-gsettings-overrides"
-    schema_dir="$data_dir/glib-2.0/schemas"
-
-    mkdir -p "$schema_dir"
-
-    ${concatMapStringsSep "\n" (pkg: "cp -rf \"${glib.getSchemaPath pkg}\"/*.xml \"${glib.getSchemaPath pkg}\"/*.gschema.override \"$schema_dir\"") gsettingsOverridePackages}
-
-    chmod -R a+w "$data_dir"
-
-    cat - > "$schema_dir/nixos-defaults.gschema.override" <<- EOF
-    ${gsettingsOverrides}
-    EOF
-
-    ${glib.dev}/bin/glib-compile-schemas --strict "$schema_dir"
-  ''
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index 3a40e31b1387..8209f83d43df 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -1,13 +1,12 @@
 { config, pkgs, lib }:
 
-lib.makeScope pkgs.newScope (self: with self; {
-  cinnamon-gsettings-overrides = callPackage ./cinnamon-gsettings-overrides { };
-}) // lib.optionalAttrs config.allowAliases {
+lib.makeScope pkgs.newScope (self: { }) // lib.optionalAttrs config.allowAliases {
   # Aliases need to be outside the scope or they will shadow the attributes from parent scope.
   bulky = lib.warn "cinnamon.bulky was moved to top-level. Please use pkgs.bulky directly." pkgs.bulky; # Added on 2024-07-14
   cinnamon-common = lib.warn "cinnamon.cinnamon-common was moved to top-level. Please use pkgs.cinnamon-common directly." pkgs.cinnamon-common; # Added on 2024-07-22
   cinnamon-control-center = lib.warn "cinnamon.cinnamon-control-center was moved to top-level. Please use pkgs.cinnamon-control-center directly." pkgs.cinnamon-control-center; # Added on 2024-07-22
   cinnamon-desktop = lib.warn "cinnamon.cinnamon-desktop was moved to top-level. Please use pkgs.cinnamon-desktop directly." pkgs.cinnamon-desktop; # Added on 2024-07-22
+  cinnamon-gsettings-overrides = lib.warn "cinnamon.cinnamon-gsettings-overrides was moved to top-level. Please use pkgs.cinnamon-gsettings-overrides directly." pkgs.cinnamon-gsettings-overrides; # Added on 2024-07-22
   cinnamon-menus = lib.warn "cinnamon.cinnamon-menus was moved to top-level. Please use pkgs.cinnamon-menus directly." pkgs.cinnamon-menus; # Added on 2024-07-22
   cinnamon-screensaver = lib.warn "cinnamon.cinnamon-screensaver was moved to top-level. Please use pkgs.cinnamon-screensaver directly." pkgs.cinnamon-screensaver; # Added on 2024-07-22
   cinnamon-session = lib.warn "cinnamon.cinnamon-session was moved to top-level. Please use pkgs.cinnamon-session directly." pkgs.cinnamon-session; # Added on 2024-07-22
