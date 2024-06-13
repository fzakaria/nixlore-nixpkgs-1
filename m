From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/47] gnome-system-monitor: Move from gnome scope to top-level
Date: Thu, 13 Jun 2024 21:48:41 +0000
Message-ID: <319659.patch.4f71ac51539f@nixpkgs.nixlore.dev>
In-Reply-To: <319659@nixpkgs.nixlore.dev>
References: <319659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319659/commits/4f71ac51539fdd43a12d34cb06c9f330383baa58
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 .../i3/bumblebee-status/plugins.nix           |  6 +-
 .../gn/gnome-system-monitor/fix-paths.patch   | 12 +++
 .../gn/gnome-system-monitor/package.nix       | 80 ++++++++++++++++++
 .../core/gnome-system-monitor/default.nix     | 81 -------------------
 .../core/gnome-system-monitor/fix-paths.patch | 12 ---
 pkgs/desktops/gnome/default.nix               |  3 +-
 7 files changed, 97 insertions(+), 99 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-system-monitor/fix-paths.patch
 create mode 100644 pkgs/by-name/gn/gnome-system-monitor/package.nix
 delete mode 100644 pkgs/desktops/gnome/core/gnome-system-monitor/default.nix
 delete mode 100644 pkgs/desktops/gnome/core/gnome-system-monitor/fix-paths.patch

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index e27f83c73f8e..ce962a21f2d2 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -412,7 +412,7 @@ in
             gnome-logs
             gnome-maps
             gnome-music
-            gnome-system-monitor
+            pkgs.gnome-system-monitor
             gnome-weather
             pkgs.loupe
             pkgs.nautilus
diff --git a/pkgs/applications/window-managers/i3/bumblebee-status/plugins.nix b/pkgs/applications/window-managers/i3/bumblebee-status/plugins.nix
index 6a1dda584207..5810070d2ff4 100644
--- a/pkgs/applications/window-managers/i3/bumblebee-status/plugins.nix
+++ b/pkgs/applications/window-managers/i3/bumblebee-status/plugins.nix
@@ -28,7 +28,7 @@ in
   brightness.propagatedBuildInputs = [ ];
   caffeine.propagatedBuildInputs = [ pkgs.xdg-utils pkgs.xdotool pkgs.xorg.xprop pkgs.libnotify ];
   cmus.propagatedBuildInputs = [ pkgs.cmus ];
-  cpu.propagatedBuildInputs = [ py.psutil pkgs.gnome.gnome-system-monitor ];
+  cpu.propagatedBuildInputs = [ py.psutil pkgs.gnome-system-monitor ];
   cpu2.propagatedBuildInputs = [ py.psutil pkgs.lm_sensors ];
   cpu3.propagatedBuildInputs = [ py.psutil pkgs.lm_sensors ];
   currency.propagatedBuildInputs = [ py.requests ];
@@ -85,8 +85,8 @@ in
   # NOTE: Yes, there is also a plugin named `layout-xkbswitch` with a dash.
   layout_xkbswitch.propagatedBuildInputs = [ pkgs.xkb-switch ];
   libvirtvms.propagatedBuildInputs = [ py.libvirt ];
-  load.propagatedBuildInputs = [ pkgs.gnome.gnome-system-monitor ];
-  memory.propagatedBuildInputs = [ pkgs.gnome.gnome-system-monitor ];
+  load.propagatedBuildInputs = [ pkgs.gnome-system-monitor ];
+  memory.propagatedBuildInputs = [ pkgs.gnome-system-monitor ];
   messagereceiver = { };
   mocp.propagatedBuildInputs = [ pkgs.moc ];
   mpd.propagatedBuildInputs = [ pkgs.mpc-cli ];
diff --git a/pkgs/by-name/gn/gnome-system-monitor/fix-paths.patch b/pkgs/by-name/gn/gnome-system-monitor/fix-paths.patch
new file mode 100644
index 000000000000..967ef5e15542
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-system-monitor/fix-paths.patch
@@ -0,0 +1,12 @@
+diff --git a/src/gsm_pkexec.cpp b/src/gsm_pkexec.cpp
+index 5e1edf2f..717d7bf1 100644
+--- a/src/gsm_pkexec.cpp
++++ b/src/gsm_pkexec.cpp
+@@ -36,5 +36,6 @@ gsm_pkexec_create_root_password_dialog (const char *command)
+ gboolean
+ procman_has_pkexec (void)
+ {
+-  return g_file_test ("/usr/bin/pkexec", G_FILE_TEST_EXISTS);
++  return g_file_test ("/run/wrappers/bin/pkexec", G_FILE_TEST_EXISTS)
++      || g_file_test ("/usr/bin/pkexec", G_FILE_TEST_EXISTS);
+ }
diff --git a/pkgs/by-name/gn/gnome-system-monitor/package.nix b/pkgs/by-name/gn/gnome-system-monitor/package.nix
new file mode 100644
index 000000000000..27c4576e0170
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-system-monitor/package.nix
@@ -0,0 +1,80 @@
+{ lib
+, stdenv
+, gettext
+, fetchurl
+, pkg-config
+, gtkmm4
+, libxml2
+, bash
+, gtk4
+, libadwaita
+, glib
+, wrapGAppsHook4
+, meson
+, ninja
+, gsettings-desktop-schemas
+, itstool
+, gnome
+, adwaita-icon-theme
+, librsvg
+, gdk-pixbuf
+, libgtop
+, systemd
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-system-monitor";
+  version = "46.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-system-monitor/${lib.versions.major version}/${pname}-${version}.tar.xz";
+    hash = "sha256-U3YkgVjGhsMIJVRy6MKp5MFyVWQsFJ/HGYxtA05UdZk=";
+  };
+
+  patches = [
+    # Fix pkexec detection on NixOS.
+    ./fix-paths.patch
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    itstool
+    wrapGAppsHook4
+    meson
+    ninja
+    glib
+  ];
+
+  buildInputs = [
+    bash
+    gtk4
+    libadwaita
+    glib
+    libxml2
+    gtkmm4
+    libgtop
+    gdk-pixbuf
+    adwaita-icon-theme
+    librsvg
+    gsettings-desktop-schemas
+    systemd
+  ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "gnome-system-monitor";
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://apps.gnome.org/SystemMonitor/";
+    description = "System Monitor shows you what programs are running and how much processor time, memory, and disk space are being used";
+    mainProgram = "gnome-system-monitor";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome/core/gnome-system-monitor/default.nix b/pkgs/desktops/gnome/core/gnome-system-monitor/default.nix
deleted file mode 100644
index bb822d0e1b6f..000000000000
--- a/pkgs/desktops/gnome/core/gnome-system-monitor/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{ lib
-, stdenv
-, gettext
-, fetchurl
-, pkg-config
-, gtkmm4
-, libxml2
-, bash
-, gtk4
-, libadwaita
-, glib
-, wrapGAppsHook4
-, meson
-, ninja
-, gsettings-desktop-schemas
-, itstool
-, gnome
-, adwaita-icon-theme
-, librsvg
-, gdk-pixbuf
-, libgtop
-, systemd
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-system-monitor";
-  version = "46.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-system-monitor/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    hash = "sha256-U3YkgVjGhsMIJVRy6MKp5MFyVWQsFJ/HGYxtA05UdZk=";
-  };
-
-  patches = [
-    # Fix pkexec detection on NixOS.
-    ./fix-paths.patch
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    itstool
-    wrapGAppsHook4
-    meson
-    ninja
-    glib
-  ];
-
-  buildInputs = [
-    bash
-    gtk4
-    libadwaita
-    glib
-    libxml2
-    gtkmm4
-    libgtop
-    gdk-pixbuf
-    adwaita-icon-theme
-    librsvg
-    gsettings-desktop-schemas
-    systemd
-  ];
-
-  doCheck = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-system-monitor";
-      attrPath = "gnome.gnome-system-monitor";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://apps.gnome.org/SystemMonitor/";
-    description = "System Monitor shows you what programs are running and how much processor time, memory, and disk space are being used";
-    mainProgram = "gnome-system-monitor";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl2;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/desktops/gnome/core/gnome-system-monitor/fix-paths.patch b/pkgs/desktops/gnome/core/gnome-system-monitor/fix-paths.patch
deleted file mode 100644
index 967ef5e15542..000000000000
--- a/pkgs/desktops/gnome/core/gnome-system-monitor/fix-paths.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/gsm_pkexec.cpp b/src/gsm_pkexec.cpp
-index 5e1edf2f..717d7bf1 100644
---- a/src/gsm_pkexec.cpp
-+++ b/src/gsm_pkexec.cpp
-@@ -36,5 +36,6 @@ gsm_pkexec_create_root_password_dialog (const char *command)
- gboolean
- procman_has_pkexec (void)
- {
--  return g_file_test ("/usr/bin/pkexec", G_FILE_TEST_EXISTS);
-+  return g_file_test ("/run/wrappers/bin/pkexec", G_FILE_TEST_EXISTS)
-+      || g_file_test ("/usr/bin/pkexec", G_FILE_TEST_EXISTS);
- }
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 6b4b4ad20fe9..7d5e72565bbf 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -65,8 +65,6 @@ in
 
   gnome-software = callPackage ./core/gnome-software { };
 
-  gnome-system-monitor = callPackage ./core/gnome-system-monitor { };
-
   gnome-themes-extra = callPackage ./core/gnome-themes-extra { };
 
   gvfs = pkgs.gvfs.override { gnomeSupport = true; };
@@ -223,6 +221,7 @@ in
   gnome-calculator = lib.warn "The ‘gnome.gnome-calculator’ was moved to top-level. Please use ‘pkgs.gnome-calculator’ directly." pkgs.gnome-calculator; # Added on 2024-06-22.
   gnome-calendar = lib.warn "The ‘gnome.gnome-calendar’ was moved to top-level. Please use ‘pkgs.gnome-calendar’ directly." pkgs.gnome-calendar; # Added on 2024-06-22.
   gnome-screenshot = lib.warn "The ‘gnome.gnome-screenshot’ was moved to top-level. Please use ‘pkgs.gnome-screenshot’ directly." pkgs.gnome-screenshot; # Added on 2024-06-22.
+  gnome-system-monitor = lib.warn "The ‘gnome.gnome-system-monitor’ was moved to top-level. Please use ‘pkgs.gnome-system-monitor’ directly." pkgs.gnome-system-monitor; # Added on 2024-06-22.
   gnome-terminal = lib.warn "The ‘gnome.gnome-terminal’ was moved to top-level. Please use ‘pkgs.gnome-terminal’ directly." pkgs.gnome-terminal; # Added on 2024-06-13.
   gnome-user-share = lib.warn "The ‘gnome.gnome-user-share’ was moved to top-level. Please use ‘pkgs.gnome-user-share’ directly." pkgs.gnome-user-share; # Added on 2024-06-13.
   gpaste = lib.warn "The ‘gnome.gpaste’ was moved to top-level. Please use ‘pkgs.gpaste’ directly." pkgs.gpaste; # Added on 2024-06-22.
