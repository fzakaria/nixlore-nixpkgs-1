From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/93] gnome-contacts: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:01 +0000
Message-ID: <333917.patch.572d0e4403c3@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/572d0e4403c3b4c091d19cd4325cd2b15220857b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 pkgs/by-name/gn/gnome-contacts/package.nix    | 77 ++++++++++++++++++
 .../gnome/core/gnome-contacts/default.nix     | 80 -------------------
 pkgs/desktops/gnome/default.nix               |  3 +-
 4 files changed, 79 insertions(+), 83 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-contacts/package.nix
 delete mode 100644 pkgs/desktops/gnome/core/gnome-contacts/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index a41997b2fc5a..63d33d306009 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -406,7 +406,7 @@ in
             pkgs.gnome-characters
             pkgs.gnome-clocks
             pkgs.gnome-console
-            gnome-contacts
+            pkgs.gnome-contacts
             pkgs.gnome-font-viewer
             pkgs.gnome-logs
             pkgs.gnome-maps
diff --git a/pkgs/by-name/gn/gnome-contacts/package.nix b/pkgs/by-name/gn/gnome-contacts/package.nix
new file mode 100644
index 000000000000..8adb73248323
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-contacts/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  gettext,
+  fetchurl,
+  evolution-data-server-gtk4,
+  pkg-config,
+  libxslt,
+  docbook-xsl-nons,
+  docbook_xml_dtd_42,
+  desktop-file-utils,
+  gtk4,
+  glib,
+  libportal-gtk4,
+  gnome-online-accounts,
+  qrencode,
+  wrapGAppsHook4,
+  folks,
+  libxml2,
+  gnome,
+  vala,
+  meson,
+  ninja,
+  libadwaita,
+  gsettings-desktop-schemas,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-contacts";
+  version = "46.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-contacts/${lib.versions.major version}/gnome-contacts-${version}.tar.xz";
+    hash = "sha256-cK606DWhx3+bzH5XotzCN22TvbYXVxYYJXRF9WxjcN8=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    vala
+    gettext
+    libxslt
+    docbook-xsl-nons
+    docbook_xml_dtd_42
+    desktop-file-utils
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    glib
+    libportal-gtk4
+    evolution-data-server-gtk4
+    gsettings-desktop-schemas
+    folks
+    libadwaita
+    libxml2
+    gnome-online-accounts
+    qrencode
+  ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-contacts"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://apps.gnome.org/Contacts/";
+    description = "GNOME’s integrated address book";
+    mainProgram = "gnome-contacts";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome/core/gnome-contacts/default.nix b/pkgs/desktops/gnome/core/gnome-contacts/default.nix
deleted file mode 100644
index b06350742473..000000000000
--- a/pkgs/desktops/gnome/core/gnome-contacts/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  gettext,
-  fetchurl,
-  evolution-data-server-gtk4,
-  pkg-config,
-  libxslt,
-  docbook-xsl-nons,
-  docbook_xml_dtd_42,
-  desktop-file-utils,
-  gtk4,
-  glib,
-  libportal-gtk4,
-  gnome-online-accounts,
-  qrencode,
-  wrapGAppsHook4,
-  folks,
-  libxml2,
-  gnome,
-  vala,
-  meson,
-  ninja,
-  libadwaita,
-  gsettings-desktop-schemas,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-contacts";
-  version = "46.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-contacts/${lib.versions.major version}/gnome-contacts-${version}.tar.xz";
-    hash = "sha256-cK606DWhx3+bzH5XotzCN22TvbYXVxYYJXRF9WxjcN8=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    vala
-    gettext
-    libxslt
-    docbook-xsl-nons
-    docbook_xml_dtd_42
-    desktop-file-utils
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    gtk4
-    glib
-    libportal-gtk4
-    evolution-data-server-gtk4
-    gsettings-desktop-schemas
-    folks
-    libadwaita
-    libxml2
-    gnome-online-accounts
-    qrencode
-  ];
-
-  doCheck = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-contacts";
-      attrPath = "gnome.gnome-contacts";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://apps.gnome.org/Contacts/";
-    description = "GNOME’s integrated address book";
-    mainProgram = "gnome-contacts";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 22a20af9094c..57ef762df9ea 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -32,8 +32,6 @@ in
 
   gnome-color-manager = callPackage ./core/gnome-color-manager { };
 
-  gnome-contacts = callPackage ./core/gnome-contacts { };
-
   gnome-control-center = callPackage ./core/gnome-control-center { };
 
   gnome-initial-setup = callPackage ./core/gnome-initial-setup { };
@@ -170,6 +168,7 @@ in
   gnome-common = lib.warn "The ‘gnome.gnome-common’ was moved to top-level. Please use ‘pkgs.gnome-common’ directly." pkgs.gnome-common; # Added on 2024-06-22.
   gnome-calculator = lib.warn "The ‘gnome.gnome-calculator’ was moved to top-level. Please use ‘pkgs.gnome-calculator’ directly." pkgs.gnome-calculator; # Added on 2024-06-22.
   gnome-calendar = lib.warn "The ‘gnome.gnome-calendar’ was moved to top-level. Please use ‘pkgs.gnome-calendar’ directly." pkgs.gnome-calendar; # Added on 2024-06-22.
+  gnome-contacts = lib.warn "The ‘gnome.gnome-contacts’ was moved to top-level. Please use ‘pkgs.gnome-contacts’ directly." pkgs.gnome-contacts; # Added on 2024-08-11.
   gnome-dictionary = lib.warn "The ‘gnome.gnome-dictionary’ was moved to top-level. Please use ‘pkgs.gnome-dictionary’ directly." pkgs.gnome-dictionary; # Added on 2024-06-22.
   gnome-disk-utility = lib.warn "The ‘gnome.gnome-disk-utility’ was moved to top-level. Please use ‘pkgs.gnome-disk-utility’ directly." pkgs.gnome-disk-utility; # Added on 2024-06-22.
   gnome-font-viewer = lib.warn "The ‘gnome.gnome-font-viewer’ was moved to top-level. Please use ‘pkgs.gnome-font-viewer’ directly." pkgs.gnome-font-viewer; # Added on 2024-06-22.
