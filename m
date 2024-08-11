From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/93] gnome-boxes: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:13:36 +0000
Message-ID: <333917.patch.16b5886034c9@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/16b5886034c9ede11fe81bc00d17031a1b7a311d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |   2 +-
 .../gn/gnome-boxes/fix-gir-lib-path.patch     |  11 ++
 pkgs/by-name/gn/gnome-boxes/package.nix       | 142 +++++++++++++++++
 .../gnome/apps/gnome-boxes/default.nix        | 145 ------------------
 .../apps/gnome-boxes/fix-gir-lib-path.patch   |  11 --
 pkgs/desktops/gnome/default.nix               |   3 +-
 6 files changed, 155 insertions(+), 159 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-boxes/fix-gir-lib-path.patch
 create mode 100644 pkgs/by-name/gn/gnome-boxes/package.nix
 delete mode 100644 pkgs/desktops/gnome/apps/gnome-boxes/default.nix
 delete mode 100644 pkgs/desktops/gnome/apps/gnome-boxes/fix-gir-lib-path.patch

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 74a78d2fefdd..c4c02e8f181c 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -489,7 +489,7 @@ in
         # it doesn't function well enough to be included
         # in default configurations.
         # https://github.com/NixOS/nixpkgs/issues/60908
-        /* gnome-boxes */
+        /* pkgs.gnome-boxes */
       ] config.environment.gnome.excludePackages;
 
       services.sysprof.enable = notExcluded pkgs.sysprof;
diff --git a/pkgs/by-name/gn/gnome-boxes/fix-gir-lib-path.patch b/pkgs/by-name/gn/gnome-boxes/fix-gir-lib-path.patch
new file mode 100644
index 000000000000..ec2a4285cc0f
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-boxes/fix-gir-lib-path.patch
@@ -0,0 +1,11 @@
+--- a/subprojects/libovf-glib/govf/meson.build
++++ b/subprojects/libovf-glib/govf/meson.build
+@@ -39,7 +39,7 @@ govf_lib = shared_library('govf-' + api_version,
+   govf_sources,
+   dependencies: govf_deps,
+   install: true,
+-  install_dir: libdir
++  install_dir: get_option ('prefix') / libdir
+ )
+ 
+ govf_dep = declare_dependency(
diff --git a/pkgs/by-name/gn/gnome-boxes/package.nix b/pkgs/by-name/gn/gnome-boxes/package.nix
new file mode 100644
index 000000000000..2333fc247eb1
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-boxes/package.nix
@@ -0,0 +1,142 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  meson,
+  ninja,
+  wrapGAppsHook3,
+  pkg-config,
+  gettext,
+  itstool,
+  libvirt-glib,
+  glib,
+  gobject-introspection,
+  libxml2,
+  gtk3,
+  libvirt,
+  spice-gtk,
+  spice-protocol,
+  libhandy,
+  libsoup_3,
+  libosinfo,
+  systemd,
+  vala,
+  libcap,
+  yajl,
+  gmp,
+  gdbm,
+  cyrus_sasl,
+  gnome,
+  adwaita-icon-theme,
+  librsvg,
+  desktop-file-utils,
+  mtools,
+  cdrkit,
+  libcdio,
+  libusb1,
+  libarchive,
+  acl,
+  libgudev,
+  libcap_ng,
+  numactl,
+  libapparmor,
+  json-glib,
+  webkitgtk_4_1,
+  vte,
+  glib-networking,
+  qemu-utils,
+  libportal-gtk3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-boxes";
+  version = "46.1";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-boxes/${lib.versions.major version}/gnome-boxes-${version}.tar.xz";
+    hash = "sha256-kAwXf2diZANwpmNM+efTzYIH5Jg2eopmemtzGwQRYDY=";
+  };
+
+  patches = [
+    # Fix path to libgovf-0.1.so in the gir file. We patch gobject-introspection to hardcode absolute paths but
+    # our Meson patch will only pass the info when install_dir is absolute as well.
+    ./fix-gir-lib-path.patch
+  ];
+
+  doCheck = true;
+
+  nativeBuildInputs = [
+    gettext
+    gobject-introspection
+    itstool
+    meson
+    ninja
+    pkg-config
+    vala
+    wrapGAppsHook3
+    # For post install script
+    glib
+    gtk3
+    desktop-file-utils
+  ];
+
+  # Required for USB redirection PolicyKit rules file
+  propagatedUserEnvPkgs = [ spice-gtk ];
+
+  buildInputs = [
+    acl
+    cyrus_sasl
+    gdbm
+    glib
+    glib-networking
+    gmp
+    adwaita-icon-theme
+    gtk3
+    json-glib
+    libapparmor
+    libarchive
+    libcap
+    libcap_ng
+    libgudev
+    libhandy
+    libosinfo
+    librsvg
+    libsoup_3
+    libusb1
+    libvirt
+    libvirt-glib
+    libxml2
+    numactl
+    spice-gtk
+    spice-protocol
+    systemd
+    vte
+    webkitgtk_4_1
+    yajl
+    libportal-gtk3
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix PATH : "${
+      lib.makeBinPath [
+        mtools
+        cdrkit
+        libcdio
+        qemu-utils
+      ]
+    }")
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-boxes"; };
+  };
+
+  meta = with lib; {
+    description = "Simple GNOME 3 application to access remote or virtual systems";
+    mainProgram = "gnome-boxes";
+    homepage = "https://apps.gnome.org/Boxes/";
+    license = licenses.lgpl2Plus;
+    platforms = platforms.linux;
+    maintainers = teams.gnome.members;
+  };
+}
diff --git a/pkgs/desktops/gnome/apps/gnome-boxes/default.nix b/pkgs/desktops/gnome/apps/gnome-boxes/default.nix
deleted file mode 100644
index 580a761bed7b..000000000000
--- a/pkgs/desktops/gnome/apps/gnome-boxes/default.nix
+++ /dev/null
@@ -1,145 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  meson,
-  ninja,
-  wrapGAppsHook3,
-  pkg-config,
-  gettext,
-  itstool,
-  libvirt-glib,
-  glib,
-  gobject-introspection,
-  libxml2,
-  gtk3,
-  libvirt,
-  spice-gtk,
-  spice-protocol,
-  libhandy,
-  libsoup_3,
-  libosinfo,
-  systemd,
-  vala,
-  libcap,
-  yajl,
-  gmp,
-  gdbm,
-  cyrus_sasl,
-  gnome,
-  adwaita-icon-theme,
-  librsvg,
-  desktop-file-utils,
-  mtools,
-  cdrkit,
-  libcdio,
-  libusb1,
-  libarchive,
-  acl,
-  libgudev,
-  libcap_ng,
-  numactl,
-  libapparmor,
-  json-glib,
-  webkitgtk_4_1,
-  vte,
-  glib-networking,
-  qemu-utils,
-  libportal-gtk3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-boxes";
-  version = "46.1";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-boxes/${lib.versions.major version}/gnome-boxes-${version}.tar.xz";
-    hash = "sha256-kAwXf2diZANwpmNM+efTzYIH5Jg2eopmemtzGwQRYDY=";
-  };
-
-  patches = [
-    # Fix path to libgovf-0.1.so in the gir file. We patch gobject-introspection to hardcode absolute paths but
-    # our Meson patch will only pass the info when install_dir is absolute as well.
-    ./fix-gir-lib-path.patch
-  ];
-
-  doCheck = true;
-
-  nativeBuildInputs = [
-    gettext
-    gobject-introspection
-    itstool
-    meson
-    ninja
-    pkg-config
-    vala
-    wrapGAppsHook3
-    # For post install script
-    glib
-    gtk3
-    desktop-file-utils
-  ];
-
-  # Required for USB redirection PolicyKit rules file
-  propagatedUserEnvPkgs = [ spice-gtk ];
-
-  buildInputs = [
-    acl
-    cyrus_sasl
-    gdbm
-    glib
-    glib-networking
-    gmp
-    adwaita-icon-theme
-    gtk3
-    json-glib
-    libapparmor
-    libarchive
-    libcap
-    libcap_ng
-    libgudev
-    libhandy
-    libosinfo
-    librsvg
-    libsoup_3
-    libusb1
-    libvirt
-    libvirt-glib
-    libxml2
-    numactl
-    spice-gtk
-    spice-protocol
-    systemd
-    vte
-    webkitgtk_4_1
-    yajl
-    libportal-gtk3
-  ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(--prefix PATH : "${
-      lib.makeBinPath [
-        mtools
-        cdrkit
-        libcdio
-        qemu-utils
-      ]
-    }")
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-boxes";
-      attrPath = "gnome.gnome-boxes";
-    };
-  };
-
-  meta = with lib; {
-    description = "Simple GNOME 3 application to access remote or virtual systems";
-    mainProgram = "gnome-boxes";
-    homepage = "https://apps.gnome.org/Boxes/";
-    license = licenses.lgpl2Plus;
-    platforms = platforms.linux;
-    maintainers = teams.gnome.members;
-  };
-}
diff --git a/pkgs/desktops/gnome/apps/gnome-boxes/fix-gir-lib-path.patch b/pkgs/desktops/gnome/apps/gnome-boxes/fix-gir-lib-path.patch
deleted file mode 100644
index ec2a4285cc0f..000000000000
--- a/pkgs/desktops/gnome/apps/gnome-boxes/fix-gir-lib-path.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/subprojects/libovf-glib/govf/meson.build
-+++ b/subprojects/libovf-glib/govf/meson.build
-@@ -39,7 +39,7 @@ govf_lib = shared_library('govf-' + api_version,
-   govf_sources,
-   dependencies: govf_deps,
-   install: true,
--  install_dir: libdir
-+  install_dir: get_option ('prefix') / libdir
- )
- 
- govf_dep = declare_dependency(
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 420e97015fd5..918f36dd2470 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -90,8 +90,6 @@ in
 
 #### Apps (http://ftp.acc.umu.se/pub/GNOME/apps/)
 
-  gnome-boxes = callPackage ./apps/gnome-boxes { };
-
   gnome-characters = callPackage ./apps/gnome-characters { };
 
   gnome-clocks = callPackage ./apps/gnome-clocks { };
@@ -192,6 +190,7 @@ in
   ghex = lib.warn "The ‘gnome.ghex’ was moved to top-level. Please use ‘pkgs.ghex’ directly." pkgs.ghex; # Added on 2024-06-22.
   gitg = lib.warn "The ‘gnome.gitg’ was moved to top-level. Please use ‘pkgs.gitg’ directly." pkgs.gitg; # Added on 2024-06-22.
   gnome-autoar = lib.warn "The ‘gnome.gnome-autoar’ was moved to top-level. Please use ‘pkgs.gnome-autoar’ directly." pkgs.gnome-autoar; # Added on 2024-06-13.
+  gnome-boxes = lib.warn "The ‘gnome.gnome-boxes’ was moved to top-level. Please use ‘pkgs.gnome-boxes’ directly." pkgs.gnome-boxes; # Added on 2024-08-11.
   gnome-common = lib.warn "The ‘gnome.gnome-common’ was moved to top-level. Please use ‘pkgs.gnome-common’ directly." pkgs.gnome-common; # Added on 2024-06-22.
   gnome-calculator = lib.warn "The ‘gnome.gnome-calculator’ was moved to top-level. Please use ‘pkgs.gnome-calculator’ directly." pkgs.gnome-calculator; # Added on 2024-06-22.
   gnome-calendar = lib.warn "The ‘gnome.gnome-calendar’ was moved to top-level. Please use ‘pkgs.gnome-calendar’ directly." pkgs.gnome-calendar; # Added on 2024-06-22.
