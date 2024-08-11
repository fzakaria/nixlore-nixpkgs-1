From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/93] gnome-power-manager: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:13:51 +0000
Message-ID: <333917.patch.5331a0c15cf3@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/5331a0c15cf3deed2967da388fd897bb83bb6b21
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gn/gnome-power-manager/package.nix        | 58 ++++++++++++++++++
 .../apps/gnome-power-manager/default.nix      | 61 -------------------
 pkgs/desktops/gnome/default.nix               |  3 +-
 pkgs/desktops/pantheon/default.nix            |  4 +-
 4 files changed, 60 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-power-manager/package.nix
 delete mode 100644 pkgs/desktops/gnome/apps/gnome-power-manager/default.nix

diff --git a/pkgs/by-name/gn/gnome-power-manager/package.nix b/pkgs/by-name/gn/gnome-power-manager/package.nix
new file mode 100644
index 000000000000..607c5f084139
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-power-manager/package.nix
@@ -0,0 +1,58 @@
+{
+  stdenv,
+  lib,
+  gettext,
+  fetchurl,
+  pkg-config,
+  gtk3,
+  glib,
+  meson,
+  ninja,
+  upower,
+  python3,
+  desktop-file-utils,
+  wrapGAppsHook3,
+  gnome,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-power-manager";
+  version = "43.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-power-manager/${lib.versions.major version}/gnome-power-manager-${version}.tar.xz";
+    sha256 = "faq0i73bMOnfKrplDLYNBeZnyfiFrOagoeeVDgy90y8=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+    gettext
+
+    # needed by meson_post_install.sh
+    python3
+    glib
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    gtk3
+    glib
+    upower
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-power-manager"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-power-manager";
+    description = "View battery and power statistics provided by UPower";
+    mainProgram = "gnome-power-statistics";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome/apps/gnome-power-manager/default.nix b/pkgs/desktops/gnome/apps/gnome-power-manager/default.nix
deleted file mode 100644
index 88e8f2d0dc26..000000000000
--- a/pkgs/desktops/gnome/apps/gnome-power-manager/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  stdenv,
-  lib,
-  gettext,
-  fetchurl,
-  pkg-config,
-  gtk3,
-  glib,
-  meson,
-  ninja,
-  upower,
-  python3,
-  desktop-file-utils,
-  wrapGAppsHook3,
-  gnome,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-power-manager";
-  version = "43.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-power-manager/${lib.versions.major version}/gnome-power-manager-${version}.tar.xz";
-    sha256 = "faq0i73bMOnfKrplDLYNBeZnyfiFrOagoeeVDgy90y8=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook3
-    gettext
-
-    # needed by meson_post_install.sh
-    python3
-    glib
-    desktop-file-utils
-  ];
-
-  buildInputs = [
-    gtk3
-    glib
-    upower
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-power-manager";
-      attrPath = "gnome.gnome-power-manager";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-power-manager";
-    description = "View battery and power statistics provided by UPower";
-    mainProgram = "gnome-power-statistics";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 3064a8fd1663..1d34ff900e0a 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -90,8 +90,6 @@ in
 
 #### Apps (http://ftp.acc.umu.se/pub/GNOME/apps/)
 
-  gnome-power-manager = callPackage ./apps/gnome-power-manager { };
-
   gnome-sound-recorder = callPackage ./apps/gnome-sound-recorder { };
 
   gnome-weather = callPackage ./apps/gnome-weather { };
@@ -192,6 +190,7 @@ in
   gnome-nettool = lib.warn "The ‘gnome.gnome-nettool’ was moved to top-level. Please use ‘pkgs.gnome-nettool’ directly." pkgs.gnome-nettool; # Added on 2024-08-11.
   gnome-notes = lib.warn "The ‘gnome.gnome-notes’ was moved to top-level. Please use ‘pkgs.gnome-notes’ directly." pkgs.gnome-notes; # Added on 2024-08-11.
   gnome-packagekit = lib.warn "The ‘gnome.gnome-packagekit’ was moved to top-level. Please use ‘pkgs.gnome-packagekit’ directly." pkgs.gnome-packagekit; # Added on 2024-06-22.
+  gnome-power-manager = lib.warn "The ‘gnome.gnome-power-manager’ was moved to top-level. Please use ‘pkgs.gnome-power-manager’ directly." pkgs.gnome-power-manager; # Added on 2024-08-11.
   gnome-screenshot = lib.warn "The ‘gnome.gnome-screenshot’ was moved to top-level. Please use ‘pkgs.gnome-screenshot’ directly." pkgs.gnome-screenshot; # Added on 2024-06-22.
   gnome-system-monitor = lib.warn "The ‘gnome.gnome-system-monitor’ was moved to top-level. Please use ‘pkgs.gnome-system-monitor’ directly." pkgs.gnome-system-monitor; # Added on 2024-06-22.
   gnome-terminal = lib.warn "The ‘gnome.gnome-terminal’ was moved to top-level. Please use ‘pkgs.gnome-terminal’ directly." pkgs.gnome-terminal; # Added on 2024-06-13.
diff --git a/pkgs/desktops/pantheon/default.nix b/pkgs/desktops/pantheon/default.nix
index e0f08e6e2031..ac952130f482 100644
--- a/pkgs/desktops/pantheon/default.nix
+++ b/pkgs/desktops/pantheon/default.nix
@@ -155,9 +155,7 @@ lib.makeScope pkgs.newScope (self: with self; {
 
   wingpanel-indicator-notifications = callPackage ./desktop/wingpanel-indicators/notifications { };
 
-  wingpanel-indicator-power = callPackage ./desktop/wingpanel-indicators/power {
-    inherit (gnome) gnome-power-manager;
-  };
+  wingpanel-indicator-power = callPackage ./desktop/wingpanel-indicators/power { };
 
   wingpanel-indicator-session = callPackage ./desktop/wingpanel-indicators/session { };
 
