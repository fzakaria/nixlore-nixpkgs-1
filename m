From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/93] gnome-logs: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:13:41 +0000
Message-ID: <333917.patch.2d62b2f94048@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/2d62b2f940486e5d1f3eaeb95522a9d8b738b94a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 pkgs/by-name/gn/gnome-logs/package.nix        | 73 ++++++++++++++++++
 .../gnome/apps/gnome-logs/default.nix         | 76 -------------------
 pkgs/desktops/gnome/default.nix               |  3 +-
 4 files changed, 75 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-logs/package.nix
 delete mode 100644 pkgs/desktops/gnome/apps/gnome-logs/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index e43adf9d8ab8..2bea020d6c95 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -408,7 +408,7 @@ in
             pkgs.gnome-console
             gnome-contacts
             pkgs.gnome-font-viewer
-            gnome-logs
+            pkgs.gnome-logs
             gnome-maps
             gnome-music
             pkgs.gnome-system-monitor
diff --git a/pkgs/by-name/gn/gnome-logs/package.nix b/pkgs/by-name/gn/gnome-logs/package.nix
new file mode 100644
index 000000000000..3b2723e7fb06
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-logs/package.nix
@@ -0,0 +1,73 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  gnome,
+  glib,
+  gtk4,
+  desktop-file-utils,
+  wrapGAppsHook4,
+  gettext,
+  itstool,
+  libadwaita,
+  libxml2,
+  libxslt,
+  docbook-xsl-nons,
+  docbook_xml_dtd_43,
+  systemd,
+  gsettings-desktop-schemas,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-logs";
+  version = "45.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-logs/${lib.versions.major version}/gnome-logs-${version}.tar.xz";
+    hash = "sha256-sooG6lyYvRfyhztQfwhbDKDemBATZhH08u6wmGFOzlI=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+    gettext
+    itstool
+    libxml2
+    libxslt
+    docbook-xsl-nons
+    docbook_xml_dtd_43
+    glib
+    gtk4
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+    systemd
+    gsettings-desktop-schemas
+  ];
+
+  mesonFlags = [ "-Dman=true" ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-logs"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://apps.gnome.org/Logs/";
+    description = "Log viewer for the systemd journal";
+    mainProgram = "gnome-logs";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome/apps/gnome-logs/default.nix b/pkgs/desktops/gnome/apps/gnome-logs/default.nix
deleted file mode 100644
index b7c897f5b267..000000000000
--- a/pkgs/desktops/gnome/apps/gnome-logs/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  gnome,
-  glib,
-  gtk4,
-  desktop-file-utils,
-  wrapGAppsHook4,
-  gettext,
-  itstool,
-  libadwaita,
-  libxml2,
-  libxslt,
-  docbook-xsl-nons,
-  docbook_xml_dtd_43,
-  systemd,
-  gsettings-desktop-schemas,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-logs";
-  version = "45.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-logs/${lib.versions.major version}/gnome-logs-${version}.tar.xz";
-    hash = "sha256-sooG6lyYvRfyhztQfwhbDKDemBATZhH08u6wmGFOzlI=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-    gettext
-    itstool
-    libxml2
-    libxslt
-    docbook-xsl-nons
-    docbook_xml_dtd_43
-    glib
-    gtk4
-    desktop-file-utils
-  ];
-
-  buildInputs = [
-    glib
-    gtk4
-    libadwaita
-    systemd
-    gsettings-desktop-schemas
-  ];
-
-  mesonFlags = [ "-Dman=true" ];
-
-  doCheck = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-logs";
-      attrPath = "gnome.gnome-logs";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://apps.gnome.org/Logs/";
-    description = "Log viewer for the systemd journal";
-    mainProgram = "gnome-logs";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index f1f12a9f9183..cfbe02144593 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -90,8 +90,6 @@ in
 
 #### Apps (http://ftp.acc.umu.se/pub/GNOME/apps/)
 
-  gnome-logs = callPackage ./apps/gnome-logs { };
-
   gnome-maps = callPackage ./apps/gnome-maps { };
 
   gnome-music = callPackage ./apps/gnome-music { };
@@ -196,6 +194,7 @@ in
   gnome-disk-utility = lib.warn "The ‘gnome.gnome-disk-utility’ was moved to top-level. Please use ‘pkgs.gnome-disk-utility’ directly." pkgs.gnome-disk-utility; # Added on 2024-06-22.
   gnome-font-viewer = lib.warn "The ‘gnome.gnome-font-viewer’ was moved to top-level. Please use ‘pkgs.gnome-font-viewer’ directly." pkgs.gnome-font-viewer; # Added on 2024-06-22.
   gnome-keyring = lib.warn "The ‘gnome.gnome-keyring’ was moved to top-level. Please use ‘pkgs.gnome-keyring’ directly." pkgs.gnome-keyring; # Added on 2024-06-22.
+  gnome-logs = lib.warn "The ‘gnome.gnome-logs’ was moved to top-level. Please use ‘pkgs.gnome-logs’ directly." pkgs.gnome-logs; # Added on 2024-08-11.
   gnome-packagekit = lib.warn "The ‘gnome.gnome-packagekit’ was moved to top-level. Please use ‘pkgs.gnome-packagekit’ directly." pkgs.gnome-packagekit; # Added on 2024-06-22.
   gnome-screenshot = lib.warn "The ‘gnome.gnome-screenshot’ was moved to top-level. Please use ‘pkgs.gnome-screenshot’ directly." pkgs.gnome-screenshot; # Added on 2024-06-22.
   gnome-system-monitor = lib.warn "The ‘gnome.gnome-system-monitor’ was moved to top-level. Please use ‘pkgs.gnome-system-monitor’ directly." pkgs.gnome-system-monitor; # Added on 2024-06-22.
