From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/93] gnome-characters: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:13:38 +0000
Message-ID: <333917.patch.c9550b704d53@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/c9550b704d5308f6e6262da362c69f0a6b785f3e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 pkgs/by-name/gn/gnome-characters/package.nix  | 75 ++++++++++++++++++
 .../gnome/apps/gnome-characters/default.nix   | 78 -------------------
 pkgs/desktops/gnome/default.nix               |  3 +-
 4 files changed, 77 insertions(+), 81 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-characters/package.nix
 delete mode 100644 pkgs/desktops/gnome/apps/gnome-characters/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index c4c02e8f181c..3dddb260263a 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -403,7 +403,7 @@ in
             pkgs.gnome-text-editor
             pkgs.gnome-calculator
             pkgs.gnome-calendar
-            gnome-characters
+            pkgs.gnome-characters
             gnome-clocks
             pkgs.gnome-console
             gnome-contacts
diff --git a/pkgs/by-name/gn/gnome-characters/package.nix b/pkgs/by-name/gn/gnome-characters/package.nix
new file mode 100644
index 000000000000..04a5dac98cd4
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-characters/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  gettext,
+  gnome,
+  glib,
+  gtk4,
+  pango,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  gobject-introspection,
+  gjs,
+  libunistring,
+  libadwaita,
+  gsettings-desktop-schemas,
+  gnome-desktop,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-characters";
+  version = "46.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-characters/${lib.versions.major version}/gnome-characters-${version}.tar.xz";
+    hash = "sha256-pOjixRC/SCBLmZSk581TeEQkbnTIqYb52+BOIj9dgnw=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    desktop-file-utils
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gjs
+    glib
+    gnome-desktop # for typelib
+    gsettings-desktop-schemas
+    gtk4
+    libunistring
+    libadwaita
+    pango
+  ];
+
+  dontWrapGApps = true;
+
+  postFixup = ''
+    # Fixes https://github.com/NixOS/nixpkgs/issues/31168
+    file="$out/share/org.gnome.Characters/org.gnome.Characters"
+    sed -e $"2iimports.package._findEffectiveEntryPointName = () => \'$(basename $file)\' " \
+      -i $file
+    wrapGApp "$file"
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-characters"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://apps.gnome.org/Characters/";
+    description = "Simple utility application to find and insert unusual characters";
+    mainProgram = "gnome-characters";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome/apps/gnome-characters/default.nix b/pkgs/desktops/gnome/apps/gnome-characters/default.nix
deleted file mode 100644
index 3a0edd4050cf..000000000000
--- a/pkgs/desktops/gnome/apps/gnome-characters/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  gettext,
-  gnome,
-  glib,
-  gtk4,
-  pango,
-  wrapGAppsHook4,
-  desktop-file-utils,
-  gobject-introspection,
-  gjs,
-  libunistring,
-  libadwaita,
-  gsettings-desktop-schemas,
-  gnome-desktop,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-characters";
-  version = "46.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-characters/${lib.versions.major version}/gnome-characters-${version}.tar.xz";
-    hash = "sha256-pOjixRC/SCBLmZSk581TeEQkbnTIqYb52+BOIj9dgnw=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    gobject-introspection
-    meson
-    ninja
-    pkg-config
-    desktop-file-utils
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    gjs
-    glib
-    gnome-desktop # for typelib
-    gsettings-desktop-schemas
-    gtk4
-    libunistring
-    libadwaita
-    pango
-  ];
-
-  dontWrapGApps = true;
-
-  postFixup = ''
-    # Fixes https://github.com/NixOS/nixpkgs/issues/31168
-    file="$out/share/org.gnome.Characters/org.gnome.Characters"
-    sed -e $"2iimports.package._findEffectiveEntryPointName = () => \'$(basename $file)\' " \
-      -i $file
-    wrapGApp "$file"
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-characters";
-      attrPath = "gnome.gnome-characters";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://apps.gnome.org/Characters/";
-    description = "Simple utility application to find and insert unusual characters";
-    mainProgram = "gnome-characters";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 918f36dd2470..a645a44f373b 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -90,8 +90,6 @@ in
 
 #### Apps (http://ftp.acc.umu.se/pub/GNOME/apps/)
 
-  gnome-characters = callPackage ./apps/gnome-characters { };
-
   gnome-clocks = callPackage ./apps/gnome-clocks { };
 
   gnome-logs = callPackage ./apps/gnome-logs { };
@@ -191,6 +189,7 @@ in
   gitg = lib.warn "The ‘gnome.gitg’ was moved to top-level. Please use ‘pkgs.gitg’ directly." pkgs.gitg; # Added on 2024-06-22.
   gnome-autoar = lib.warn "The ‘gnome.gnome-autoar’ was moved to top-level. Please use ‘pkgs.gnome-autoar’ directly." pkgs.gnome-autoar; # Added on 2024-06-13.
   gnome-boxes = lib.warn "The ‘gnome.gnome-boxes’ was moved to top-level. Please use ‘pkgs.gnome-boxes’ directly." pkgs.gnome-boxes; # Added on 2024-08-11.
+  gnome-characters = lib.warn "The ‘gnome.gnome-characters’ was moved to top-level. Please use ‘pkgs.gnome-characters’ directly." pkgs.gnome-characters; # Added on 2024-08-11.
   gnome-common = lib.warn "The ‘gnome.gnome-common’ was moved to top-level. Please use ‘pkgs.gnome-common’ directly." pkgs.gnome-common; # Added on 2024-06-22.
   gnome-calculator = lib.warn "The ‘gnome.gnome-calculator’ was moved to top-level. Please use ‘pkgs.gnome-calculator’ directly." pkgs.gnome-calculator; # Added on 2024-06-22.
   gnome-calendar = lib.warn "The ‘gnome.gnome-calendar’ was moved to top-level. Please use ‘pkgs.gnome-calendar’ directly." pkgs.gnome-calendar; # Added on 2024-06-22.
