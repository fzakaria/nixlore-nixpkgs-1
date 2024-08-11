From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 80/93] gnome-initial-setup: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:50 +0000
Message-ID: <333917.patch.db9ae25dca40@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/db9ae25dca40580497b79d6a638e62647e50ec53
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/gnome-initial-setup.nix    |   6 +-
 .../gnome-initial-setup/0001-fix-paths.patch  |  53 +++++++++
 .../gn/gnome-initial-setup/package.nix        | 105 +++++++++++++++++
 .../gn/gnome-initial-setup/vendor.conf        |   5 +
 .../gnome-initial-setup/0001-fix-paths.patch  |  53 ---------
 .../core/gnome-initial-setup/default.nix      | 108 ------------------
 .../core/gnome-initial-setup/vendor.conf      |   5 -
 pkgs/desktops/gnome/default.nix               |   3 +-
 8 files changed, 167 insertions(+), 171 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-initial-setup/0001-fix-paths.patch
 create mode 100644 pkgs/by-name/gn/gnome-initial-setup/package.nix
 create mode 100644 pkgs/by-name/gn/gnome-initial-setup/vendor.conf
 delete mode 100644 pkgs/desktops/gnome/core/gnome-initial-setup/0001-fix-paths.patch
 delete mode 100644 pkgs/desktops/gnome/core/gnome-initial-setup/default.nix
 delete mode 100644 pkgs/desktops/gnome/core/gnome-initial-setup/vendor.conf

diff --git a/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix b/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
index 8deb12ec18bf..4f1b23c8f36e 100644
--- a/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
@@ -64,13 +64,13 @@ in
   config = lib.mkIf config.services.gnome.gnome-initial-setup.enable {
 
     environment.systemPackages = [
-      pkgs.gnome.gnome-initial-setup
+      pkgs.gnome-initial-setup
     ]
     ++ lib.optional (lib.versionOlder config.system.stateVersion "20.03") createGisStampFilesAutostart
     ;
 
     systemd.packages = [
-      pkgs.gnome.gnome-initial-setup
+      pkgs.gnome-initial-setup
     ];
 
     systemd.user.targets."gnome-session".wants = [
@@ -84,7 +84,7 @@ in
     ];
 
     programs.dconf.profiles.gnome-initial-setup.databases = [
-      "${pkgs.gnome.gnome-initial-setup}/share/gnome-initial-setup/initial-setup-dconf-defaults"
+      "${pkgs.gnome-initial-setup}/share/gnome-initial-setup/initial-setup-dconf-defaults"
     ];
   };
 
diff --git a/pkgs/by-name/gn/gnome-initial-setup/0001-fix-paths.patch b/pkgs/by-name/gn/gnome-initial-setup/0001-fix-paths.patch
new file mode 100644
index 000000000000..f3cd9f6f0427
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-initial-setup/0001-fix-paths.patch
@@ -0,0 +1,53 @@
+From 1ae0eca39ba6af27f37e2fe81395b91a2761a408 Mon Sep 17 00:00:00 2001
+Message-Id: <1ae0eca39ba6af27f37e2fe81395b91a2761a408.1600627676.git-series.worldofpeace@protonmail.ch>
+From: WORLDofPEACE <worldofpeace@protonmail.ch>
+Date: Sun, 20 Sep 2020 14:46:59 -0400
+Subject: [PATCH] fix paths
+
+---
+ gnome-initial-setup/pages/keyboard/cc-input-chooser.c | 6 +++---
+ gnome-initial-setup/pages/timezone/tz.h               | 4 ++--
+ 3 files changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/gnome-initial-setup/pages/keyboard/cc-input-chooser.c b/gnome-initial-setup/pages/keyboard/cc-input-chooser.c
+index 196abf6..613d0e5 100644
+--- a/gnome-initial-setup/pages/keyboard/cc-input-chooser.c
++++ b/gnome-initial-setup/pages/keyboard/cc-input-chooser.c
+@@ -177,9 +177,9 @@ preview_cb (GtkLabel       *label,
+ 		return TRUE;
+ 
+ 	if (variant[0])
+-		commandline = g_strdup_printf ("tecla \"%s+%s\"", layout, variant);
++		commandline = g_strdup_printf ("@tecla@/bin/tecla \"%s+%s\"", layout, variant);
+ 	else
+-		commandline = g_strdup_printf ("tecla %s", layout);
++		commandline = g_strdup_printf ("@tecla@/bin/tecla %s", layout);
+ 	g_spawn_command_line_async (commandline, NULL);
+ 	g_free (commandline);
+ 
+@@ -831,7 +831,7 @@ cc_input_chooser_class_init (CcInputChooserClass *klass)
+                 g_param_spec_string ("showing-extra", "", "", "",
+                                      G_PARAM_READABLE | G_PARAM_STATIC_STRINGS);
+ 
+-	signals[CHANGED] = 
++	signals[CHANGED] =
+ 		g_signal_new ("changed",
+ 			      G_TYPE_FROM_CLASS (object_class),
+ 			      G_SIGNAL_RUN_FIRST,
+diff --git a/gnome-initial-setup/pages/timezone/tz.h b/gnome-initial-setup/pages/timezone/tz.h
+index a2376f8..5cb7bc9 100644
+--- a/gnome-initial-setup/pages/timezone/tz.h
++++ b/gnome-initial-setup/pages/timezone/tz.h
+@@ -28,7 +28,7 @@
+ G_BEGIN_DECLS
+ 
+ #ifndef __sun
+-#  define TZ_DATA_FILE "/usr/share/zoneinfo/zone.tab"
++#  define TZ_DATA_FILE "@tzdata@/share/zoneinfo/zone.tab"
+ #else
+ #  define TZ_DATA_FILE "/usr/share/lib/zoneinfo/tab/zone_sun.tab"
+ #endif
+
+base-commit: 5132e206a6bf81964450561d68473ac015760455
+-- 
+git-series 0.9.1
diff --git a/pkgs/by-name/gn/gnome-initial-setup/package.nix b/pkgs/by-name/gn/gnome-initial-setup/package.nix
new file mode 100644
index 000000000000..e2d3e9eefdcb
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-initial-setup/package.nix
@@ -0,0 +1,105 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  substituteAll,
+  dconf,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook4,
+  gnome,
+  accountsservice,
+  fontconfig,
+  gdm,
+  geoclue2,
+  geocode-glib_2,
+  glib,
+  gnome-desktop,
+  gtk4,
+  libgweather,
+  json-glib,
+  krb5,
+  libpwquality,
+  libsecret,
+  networkmanager,
+  pango,
+  polkit,
+  webkitgtk_6_0,
+  systemd,
+  libadwaita,
+  libnma-gtk4,
+  tzdata,
+  gnome-tecla,
+  gsettings-desktop-schemas,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnome-initial-setup";
+  version = "46.3";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-initial-setup/${lib.versions.major finalAttrs.version}/gnome-initial-setup-${finalAttrs.version}.tar.xz";
+    hash = "sha256-o/AQgp9NTI1J+Dqxz6uCG2GyeA6eC15Wicfv8/hE7T4=";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./0001-fix-paths.patch;
+      inherit tzdata;
+      tecla = gnome-tecla;
+    })
+  ];
+
+  nativeBuildInputs = [
+    dconf
+    gettext
+    meson
+    ninja
+    pkg-config
+    systemd
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    accountsservice
+    fontconfig
+    gdm
+    geoclue2
+    geocode-glib_2
+    glib
+    gnome-desktop
+    gsettings-desktop-schemas
+    gtk4
+    json-glib
+    krb5
+    libgweather
+    libadwaita
+    libnma-gtk4
+    libpwquality
+    libsecret
+    networkmanager
+    pango
+    polkit
+    webkitgtk_6_0
+  ];
+
+  mesonFlags = [
+    "-Dibus=disabled"
+    "-Dparental_controls=disabled"
+    "-Dvendor-conf-file=${./vendor.conf}"
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-initial-setup"; };
+  };
+
+  meta = with lib; {
+    description = "Simple, easy, and safe way to prepare a new system";
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-initial-setup";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = teams.gnome.members;
+  };
+})
diff --git a/pkgs/by-name/gn/gnome-initial-setup/vendor.conf b/pkgs/by-name/gn/gnome-initial-setup/vendor.conf
new file mode 100644
index 000000000000..a06b37e100ed
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-initial-setup/vendor.conf
@@ -0,0 +1,5 @@
+# Disable pages not right for NixOS
+# For example user accounts should be preconfigured
+# and we can't modify system time with systemd.
+[pages]
+skip=account;software;password;timezone;
diff --git a/pkgs/desktops/gnome/core/gnome-initial-setup/0001-fix-paths.patch b/pkgs/desktops/gnome/core/gnome-initial-setup/0001-fix-paths.patch
deleted file mode 100644
index f3cd9f6f0427..000000000000
--- a/pkgs/desktops/gnome/core/gnome-initial-setup/0001-fix-paths.patch
+++ /dev/null
@@ -1,53 +0,0 @@
-From 1ae0eca39ba6af27f37e2fe81395b91a2761a408 Mon Sep 17 00:00:00 2001
-Message-Id: <1ae0eca39ba6af27f37e2fe81395b91a2761a408.1600627676.git-series.worldofpeace@protonmail.ch>
-From: WORLDofPEACE <worldofpeace@protonmail.ch>
-Date: Sun, 20 Sep 2020 14:46:59 -0400
-Subject: [PATCH] fix paths
-
----
- gnome-initial-setup/pages/keyboard/cc-input-chooser.c | 6 +++---
- gnome-initial-setup/pages/timezone/tz.h               | 4 ++--
- 3 files changed, 5 insertions(+), 5 deletions(-)
-
-diff --git a/gnome-initial-setup/pages/keyboard/cc-input-chooser.c b/gnome-initial-setup/pages/keyboard/cc-input-chooser.c
-index 196abf6..613d0e5 100644
---- a/gnome-initial-setup/pages/keyboard/cc-input-chooser.c
-+++ b/gnome-initial-setup/pages/keyboard/cc-input-chooser.c
-@@ -177,9 +177,9 @@ preview_cb (GtkLabel       *label,
- 		return TRUE;
- 
- 	if (variant[0])
--		commandline = g_strdup_printf ("tecla \"%s+%s\"", layout, variant);
-+		commandline = g_strdup_printf ("@tecla@/bin/tecla \"%s+%s\"", layout, variant);
- 	else
--		commandline = g_strdup_printf ("tecla %s", layout);
-+		commandline = g_strdup_printf ("@tecla@/bin/tecla %s", layout);
- 	g_spawn_command_line_async (commandline, NULL);
- 	g_free (commandline);
- 
-@@ -831,7 +831,7 @@ cc_input_chooser_class_init (CcInputChooserClass *klass)
-                 g_param_spec_string ("showing-extra", "", "", "",
-                                      G_PARAM_READABLE | G_PARAM_STATIC_STRINGS);
- 
--	signals[CHANGED] = 
-+	signals[CHANGED] =
- 		g_signal_new ("changed",
- 			      G_TYPE_FROM_CLASS (object_class),
- 			      G_SIGNAL_RUN_FIRST,
-diff --git a/gnome-initial-setup/pages/timezone/tz.h b/gnome-initial-setup/pages/timezone/tz.h
-index a2376f8..5cb7bc9 100644
---- a/gnome-initial-setup/pages/timezone/tz.h
-+++ b/gnome-initial-setup/pages/timezone/tz.h
-@@ -28,7 +28,7 @@
- G_BEGIN_DECLS
- 
- #ifndef __sun
--#  define TZ_DATA_FILE "/usr/share/zoneinfo/zone.tab"
-+#  define TZ_DATA_FILE "@tzdata@/share/zoneinfo/zone.tab"
- #else
- #  define TZ_DATA_FILE "/usr/share/lib/zoneinfo/tab/zone_sun.tab"
- #endif
-
-base-commit: 5132e206a6bf81964450561d68473ac015760455
--- 
-git-series 0.9.1
diff --git a/pkgs/desktops/gnome/core/gnome-initial-setup/default.nix b/pkgs/desktops/gnome/core/gnome-initial-setup/default.nix
deleted file mode 100644
index 6286830a0b88..000000000000
--- a/pkgs/desktops/gnome/core/gnome-initial-setup/default.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  substituteAll,
-  dconf,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook4,
-  gnome,
-  accountsservice,
-  fontconfig,
-  gdm,
-  geoclue2,
-  geocode-glib_2,
-  glib,
-  gnome-desktop,
-  gtk4,
-  libgweather,
-  json-glib,
-  krb5,
-  libpwquality,
-  libsecret,
-  networkmanager,
-  pango,
-  polkit,
-  webkitgtk_6_0,
-  systemd,
-  libadwaita,
-  libnma-gtk4,
-  tzdata,
-  gnome-tecla,
-  gsettings-desktop-schemas,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnome-initial-setup";
-  version = "46.3";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-initial-setup/${lib.versions.major finalAttrs.version}/gnome-initial-setup-${finalAttrs.version}.tar.xz";
-    hash = "sha256-o/AQgp9NTI1J+Dqxz6uCG2GyeA6eC15Wicfv8/hE7T4=";
-  };
-
-  patches = [
-    (substituteAll {
-      src = ./0001-fix-paths.patch;
-      inherit tzdata;
-      tecla = gnome-tecla;
-    })
-  ];
-
-  nativeBuildInputs = [
-    dconf
-    gettext
-    meson
-    ninja
-    pkg-config
-    systemd
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    accountsservice
-    fontconfig
-    gdm
-    geoclue2
-    geocode-glib_2
-    glib
-    gnome-desktop
-    gsettings-desktop-schemas
-    gtk4
-    json-glib
-    krb5
-    libgweather
-    libadwaita
-    libnma-gtk4
-    libpwquality
-    libsecret
-    networkmanager
-    pango
-    polkit
-    webkitgtk_6_0
-  ];
-
-  mesonFlags = [
-    "-Dibus=disabled"
-    "-Dparental_controls=disabled"
-    "-Dvendor-conf-file=${./vendor.conf}"
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-initial-setup";
-      attrPath = "gnome.gnome-initial-setup";
-    };
-  };
-
-  meta = with lib; {
-    description = "Simple, easy, and safe way to prepare a new system";
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-initial-setup";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = teams.gnome.members;
-  };
-})
diff --git a/pkgs/desktops/gnome/core/gnome-initial-setup/vendor.conf b/pkgs/desktops/gnome/core/gnome-initial-setup/vendor.conf
deleted file mode 100644
index a06b37e100ed..000000000000
--- a/pkgs/desktops/gnome/core/gnome-initial-setup/vendor.conf
+++ /dev/null
@@ -1,5 +0,0 @@
-# Disable pages not right for NixOS
-# For example user accounts should be preconfigured
-# and we can't modify system time with systemd.
-[pages]
-skip=account;software;password;timezone;
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 7869b92ba506..8714314df445 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -30,8 +30,6 @@ in
 
   gnome-control-center = callPackage ./core/gnome-control-center { };
 
-  gnome-initial-setup = callPackage ./core/gnome-initial-setup { };
-
   gnome-session = callPackage ./core/gnome-session { };
 
   gnome-session-ctl = callPackage ./core/gnome-session/ctl.nix { };
@@ -131,6 +129,7 @@ in
   gnome-dictionary = lib.warn "The ‘gnome.gnome-dictionary’ was moved to top-level. Please use ‘pkgs.gnome-dictionary’ directly." pkgs.gnome-dictionary; # Added on 2024-06-22.
   gnome-disk-utility = lib.warn "The ‘gnome.gnome-disk-utility’ was moved to top-level. Please use ‘pkgs.gnome-disk-utility’ directly." pkgs.gnome-disk-utility; # Added on 2024-06-22.
   gnome-font-viewer = lib.warn "The ‘gnome.gnome-font-viewer’ was moved to top-level. Please use ‘pkgs.gnome-font-viewer’ directly." pkgs.gnome-font-viewer; # Added on 2024-06-22.
+  gnome-initial-setup = lib.warn "The ‘gnome.gnome-initial-setup’ was moved to top-level. Please use ‘pkgs.gnome-initial-setup’ directly." pkgs.gnome-initial-setup; # Added on 2024-08-11.
   gnome-keyring = lib.warn "The ‘gnome.gnome-keyring’ was moved to top-level. Please use ‘pkgs.gnome-keyring’ directly." pkgs.gnome-keyring; # Added on 2024-06-22.
   gnome-klotski = lib.warn "The ‘gnome.gnome-klotski’ was moved to top-level. Please use ‘pkgs.gnome-klotski’ directly." pkgs.gnome-klotski; # Added on 2024-08-11.
   gnome-logs = lib.warn "The ‘gnome.gnome-logs’ was moved to top-level. Please use ‘pkgs.gnome-logs’ directly." pkgs.gnome-logs; # Added on 2024-08-11.
