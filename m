From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/47] yelp: Move from gnome scope to top-level
Date: Thu, 13 Jun 2024 21:48:37 +0000
Message-ID: <319659.patch.24f2cf4b4f1d@nixpkgs.nixlore.dev>
In-Reply-To: <319659@nixpkgs.nixlore.dev>
References: <319659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319659/commits/24f2cf4b4f1d975c23b9f9cdc967216b90fedb33
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 pkgs/by-name/ye/yelp/package.nix              | 63 +++++++++++++++++++
 pkgs/desktops/gnome/core/yelp/default.nix     | 63 -------------------
 pkgs/desktops/gnome/default.nix               |  3 +-
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 65 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/ye/yelp/package.nix
 delete mode 100644 pkgs/desktops/gnome/core/yelp/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 1ff6ebb1a755..5e9f1114137f 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -420,7 +420,7 @@ in
             pkgs.simple-scan
             pkgs.snapshot
             totem
-            yelp
+            pkgs.yelp
           ] ++ lib.optionals config.services.flatpak.enable [
             # Since PackageKit Nix support is not there yet,
             # only install gnome-software if flatpak is enabled.
diff --git a/pkgs/by-name/ye/yelp/package.nix b/pkgs/by-name/ye/yelp/package.nix
new file mode 100644
index 000000000000..2088e3214efa
--- /dev/null
+++ b/pkgs/by-name/ye/yelp/package.nix
@@ -0,0 +1,63 @@
+{ lib
+, stdenv
+, gettext
+, fetchurl
+, webkitgtk_4_1
+, pkg-config
+, gtk3
+, libhandy
+, glib
+, gnome
+, adwaita-icon-theme
+, sqlite
+, itstool
+, libxml2
+, libxslt
+, gst_all_1
+, wrapGAppsHook3
+}:
+
+stdenv.mkDerivation rec {
+  pname = "yelp";
+  version = "42.2";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/yelp/${lib.versions.major version}/${pname}-${version}.tar.xz";
+    sha256 = "sha256-osX9B4epCJxyLMZr0Phc33CI2HDntsyFeZ+OW/+erEs=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    itstool
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    libhandy
+    glib
+    webkitgtk_4_1
+    sqlite
+    libxml2
+    libxslt
+    gnome.yelp-xsl
+    adwaita-icon-theme
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "yelp";
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://apps.gnome.org/Yelp/";
+    description = "Help viewer in Gnome";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome/core/yelp/default.nix b/pkgs/desktops/gnome/core/yelp/default.nix
deleted file mode 100644
index 2088e3214efa..000000000000
--- a/pkgs/desktops/gnome/core/yelp/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{ lib
-, stdenv
-, gettext
-, fetchurl
-, webkitgtk_4_1
-, pkg-config
-, gtk3
-, libhandy
-, glib
-, gnome
-, adwaita-icon-theme
-, sqlite
-, itstool
-, libxml2
-, libxslt
-, gst_all_1
-, wrapGAppsHook3
-}:
-
-stdenv.mkDerivation rec {
-  pname = "yelp";
-  version = "42.2";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/yelp/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-osX9B4epCJxyLMZr0Phc33CI2HDntsyFeZ+OW/+erEs=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    itstool
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    libhandy
-    glib
-    webkitgtk_4_1
-    sqlite
-    libxml2
-    libxslt
-    gnome.yelp-xsl
-    adwaita-icon-theme
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "yelp";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://apps.gnome.org/Yelp/";
-    description = "Help viewer in Gnome";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl2;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 2ad252161f65..bdf4cae1d193 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -108,8 +108,6 @@ in
 
   totem = callPackage ./core/totem { };
 
-  yelp = callPackage ./core/yelp { };
-
   yelp-xsl = callPackage ./core/yelp-xsl { };
 
 #### Apps (http://ftp.acc.umu.se/pub/GNOME/apps/)
@@ -239,6 +237,7 @@ in
   rygel = lib.warn "The ‘gnome.rygel’ was moved to top-level. Please use ‘pkgs.rygel’ directly." pkgs.rygel; # Added on 2024-06-22.
   seahorse = lib.warn "The ‘gnome.seahorse’ was moved to top-level. Please use ‘pkgs.seahorse’ directly." pkgs.seahorse; # Added on 2024-06-22.
   simple-scan = lib.warn "The ‘gnome.simple-scan’ was moved to top-level. Please use ‘pkgs.simple-scan’ directly." pkgs.simple-scan; # Added on 2024-06-22.
+  yelp = lib.warn "The ‘gnome.yelp’ was moved to top-level. Please use ‘pkgs.yelp’ directly." pkgs.yelp; # Added on 2024-06-22.
   zenity = lib.warn "The ‘gnome.zenity’ was moved to top-level. Please use ‘pkgs.zenity’ directly." pkgs.zenity; # Added on 2024-06-22.
 
 #### Removals
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b1f41c5e9c5..f6129c0e2df5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35557,8 +35557,6 @@ with pkgs;
 
   yeetgif = callPackage ../applications/graphics/yeetgif { };
 
-  inherit (gnome) yelp;
-
   yelp-tools = callPackage ../development/misc/yelp-tools { };
 
   yewtube = callPackage ../applications/misc/yewtube { };
