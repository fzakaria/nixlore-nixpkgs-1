From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/93] gnome-backgrounds: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:03 +0000
Message-ID: <333917.patch.6e8760f7f712@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/6e8760f7f7121128e2037db44915a4a5450b6e67
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 pkgs/by-name/gn/gnome-backgrounds/package.nix | 42 +++++++++++++++++
 .../gn/gnome-backgrounds/stable-dir.patch     |  9 ++++
 .../gnome/core/gnome-backgrounds/default.nix  | 45 -------------------
 .../core/gnome-backgrounds/stable-dir.patch   |  9 ----
 pkgs/desktops/gnome/default.nix               |  3 +-
 6 files changed, 53 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-backgrounds/package.nix
 create mode 100644 pkgs/by-name/gn/gnome-backgrounds/stable-dir.patch
 delete mode 100644 pkgs/desktops/gnome/core/gnome-backgrounds/default.nix
 delete mode 100644 pkgs/desktops/gnome/core/gnome-backgrounds/stable-dir.patch

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 63d33d306009..2f11e37b87e7 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -374,7 +374,7 @@ in
           optionalPackages = with pkgs.gnome; [
             pkgs.adwaita-icon-theme
             nixos-background-info
-            gnome-backgrounds
+            pkgs.gnome-backgrounds
             gnome-bluetooth
             gnome-color-manager
             gnome-control-center
diff --git a/pkgs/by-name/gn/gnome-backgrounds/package.nix b/pkgs/by-name/gn/gnome-backgrounds/package.nix
new file mode 100644
index 000000000000..f9bf5ecf4ab5
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-backgrounds/package.nix
@@ -0,0 +1,42 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  meson,
+  ninja,
+  gnome,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-backgrounds";
+  version = "46.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-backgrounds/${lib.versions.major version}/gnome-backgrounds-${version}.tar.xz";
+    hash = "sha256-Td06xDmkoGeHaAWSG7dfTTyLhaIY1Hwnbd3eiShEPC4=";
+  };
+
+  patches = [
+    # Makes the database point to stable paths in /run/current-system/sw/share, which don't decay whenever this package's hash changes.
+    # This assumes a nixos + gnome system, where this package is installed in environment.systemPackages,
+    # and /share outputs are included in environment.pathsToLink.
+    ./stable-dir.patch
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-backgrounds"; };
+  };
+
+  meta = with lib; {
+    description = "Default wallpaper set for GNOME";
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-backgrounds";
+    license = licenses.cc-by-sa-30;
+    platforms = platforms.unix;
+    maintainers = teams.gnome.members;
+  };
+}
diff --git a/pkgs/by-name/gn/gnome-backgrounds/stable-dir.patch b/pkgs/by-name/gn/gnome-backgrounds/stable-dir.patch
new file mode 100644
index 000000000000..cbc55e8a5c01
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-backgrounds/stable-dir.patch
@@ -0,0 +1,9 @@
+diff --git a/backgrounds/meson.build b/backgrounds/meson.build
+index 2175a16..cf521df 100644
+--- a/backgrounds/meson.build
++++ b/backgrounds/meson.build
+@@ -1,5 +1,5 @@
+ dataconf = configuration_data()
+-dataconf.set('BACKGROUNDDIR', backgrounddir)
++dataconf.set('BACKGROUNDDIR', '/run/current-system/sw/share/backgrounds/gnome')
+ dataconf.set('datadir', datadir)
diff --git a/pkgs/desktops/gnome/core/gnome-backgrounds/default.nix b/pkgs/desktops/gnome/core/gnome-backgrounds/default.nix
deleted file mode 100644
index 1b1f1a241173..000000000000
--- a/pkgs/desktops/gnome/core/gnome-backgrounds/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  meson,
-  ninja,
-  gnome,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-backgrounds";
-  version = "46.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-backgrounds/${lib.versions.major version}/gnome-backgrounds-${version}.tar.xz";
-    hash = "sha256-Td06xDmkoGeHaAWSG7dfTTyLhaIY1Hwnbd3eiShEPC4=";
-  };
-
-  patches = [
-    # Makes the database point to stable paths in /run/current-system/sw/share, which don't decay whenever this package's hash changes.
-    # This assumes a nixos + gnome system, where this package is installed in environment.systemPackages,
-    # and /share outputs are included in environment.pathsToLink.
-    ./stable-dir.patch
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-backgrounds";
-      attrPath = "gnome.gnome-backgrounds";
-    };
-  };
-
-  meta = with lib; {
-    description = "Default wallpaper set for GNOME";
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-backgrounds";
-    license = licenses.cc-by-sa-30;
-    platforms = platforms.unix;
-    maintainers = teams.gnome.members;
-  };
-}
diff --git a/pkgs/desktops/gnome/core/gnome-backgrounds/stable-dir.patch b/pkgs/desktops/gnome/core/gnome-backgrounds/stable-dir.patch
deleted file mode 100644
index cbc55e8a5c01..000000000000
--- a/pkgs/desktops/gnome/core/gnome-backgrounds/stable-dir.patch
+++ /dev/null
@@ -1,9 +0,0 @@
-diff --git a/backgrounds/meson.build b/backgrounds/meson.build
-index 2175a16..cf521df 100644
---- a/backgrounds/meson.build
-+++ b/backgrounds/meson.build
-@@ -1,5 +1,5 @@
- dataconf = configuration_data()
--dataconf.set('BACKGROUNDDIR', backgrounddir)
-+dataconf.set('BACKGROUNDDIR', '/run/current-system/sw/share/backgrounds/gnome')
- dataconf.set('datadir', datadir)
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 57ef762df9ea..ae530b3e6c04 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -24,8 +24,6 @@ in
 
   gdm = callPackage ./core/gdm { };
 
-  gnome-backgrounds = callPackage ./core/gnome-backgrounds { };
-
   gnome-bluetooth = callPackage ./core/gnome-bluetooth { };
 
   gnome-bluetooth_1_0 = callPackage ./core/gnome-bluetooth/1.0 { };
@@ -162,6 +160,7 @@ in
   ghex = lib.warn "The ‘gnome.ghex’ was moved to top-level. Please use ‘pkgs.ghex’ directly." pkgs.ghex; # Added on 2024-06-22.
   gitg = lib.warn "The ‘gnome.gitg’ was moved to top-level. Please use ‘pkgs.gitg’ directly." pkgs.gitg; # Added on 2024-06-22.
   gnome-autoar = lib.warn "The ‘gnome.gnome-autoar’ was moved to top-level. Please use ‘pkgs.gnome-autoar’ directly." pkgs.gnome-autoar; # Added on 2024-06-13.
+  gnome-backgrounds = lib.warn "The ‘gnome.gnome-backgrounds’ was moved to top-level. Please use ‘pkgs.gnome-backgrounds’ directly." pkgs.gnome-backgrounds; # Added on 2024-08-11.
   gnome-boxes = lib.warn "The ‘gnome.gnome-boxes’ was moved to top-level. Please use ‘pkgs.gnome-boxes’ directly." pkgs.gnome-boxes; # Added on 2024-08-11.
   gnome-characters = lib.warn "The ‘gnome.gnome-characters’ was moved to top-level. Please use ‘pkgs.gnome-characters’ directly." pkgs.gnome-characters; # Added on 2024-08-11.
   gnome-clocks = lib.warn "The ‘gnome.gnome-clocks’ was moved to top-level. Please use ‘pkgs.gnome-clocks’ directly." pkgs.gnome-clocks; # Added on 2024-08-11.
