From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/93] quadrapassel: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:48 +0000
Message-ID: <333917.patch.d364738c7622@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/d364738c7622c8f1286023ac9112e814c29a36e3
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  4 +-
 pkgs/by-name/qu/quadrapassel/package.nix      | 72 ++++++++++++++++++
 pkgs/desktops/gnome/default.nix               |  5 +-
 .../gnome/games/quadrapassel/default.nix      | 75 -------------------
 4 files changed, 75 insertions(+), 81 deletions(-)
 create mode 100644 pkgs/by-name/qu/quadrapassel/package.nix
 delete mode 100644 pkgs/desktops/gnome/games/quadrapassel/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index e2729d98fdd0..043c7e1fdfbc 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -454,7 +454,7 @@ in
     })
 
     (lib.mkIf serviceCfg.games.enable {
-      environment.systemPackages = with pkgs.gnome; utils.removePackagesByName [
+      environment.systemPackages = utils.removePackagesByName [
         pkgs.aisleriot
         pkgs.atomix
         pkgs.five-or-more
@@ -472,7 +472,7 @@ in
         pkgs.hitori
         pkgs.iagno
         pkgs.lightsoff
-        quadrapassel
+        pkgs.quadrapassel
         pkgs.swell-foop
         pkgs.tali
       ] config.environment.gnome.excludePackages;
diff --git a/pkgs/by-name/qu/quadrapassel/package.nix b/pkgs/by-name/qu/quadrapassel/package.nix
new file mode 100644
index 000000000000..38578e8eb504
--- /dev/null
+++ b/pkgs/by-name/qu/quadrapassel/package.nix
@@ -0,0 +1,72 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  pkg-config,
+  gtk3,
+  gnome,
+  adwaita-icon-theme,
+  gdk-pixbuf,
+  librsvg,
+  gsound,
+  libmanette,
+  gettext,
+  itstool,
+  libxml2,
+  clutter,
+  clutter-gtk,
+  wrapGAppsHook3,
+  meson,
+  ninja,
+  python3,
+  vala,
+  desktop-file-utils,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "quadrapassel";
+  version = "40.2";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/quadrapassel/${lib.versions.major version}/quadrapassel-${version}.tar.xz";
+    sha256 = "C9giQUIHxzEj7WpJ9yPaWsjdTfXTXtwJn/6i4TmcwAo=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    python3
+    vala
+    desktop-file-utils
+    pkg-config
+    adwaita-icon-theme
+    libxml2
+    itstool
+    gettext
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    gdk-pixbuf
+    librsvg
+    libmanette
+    gsound
+    clutter
+    libxml2
+    clutter-gtk
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "quadrapassel"; };
+  };
+
+  meta = with lib; {
+    description = "Classic falling-block game, Tetris";
+    mainProgram = "quadrapassel";
+    homepage = "https://gitlab.gnome.org/GNOME/quadrapassel";
+    license = licenses.gpl2Plus;
+    maintainers = teams.gnome.members;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 9838e37a7d72..7869b92ba506 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -78,10 +78,6 @@ in
 
   nixos-gsettings-overrides = callPackage ./nixos/gsettings-overrides { };
 
-#### Games
-
-  quadrapassel = callPackage ./games/quadrapassel { };
-
 #### Misc -- other packages on http://ftp.gnome.org/pub/GNOME/sources/
 
   gnome-applets = callPackage ./misc/gnome-applets { };
@@ -170,6 +166,7 @@ in
   nautilus-python = lib.warn "The ‘gnome.nautilus-python’ was moved to top-level. Please use ‘pkgs.nautilus-python’ directly." pkgs.nautilus-python; # Added on 2024-06-13.
   polari = lib.warn "The ‘gnome.polari’ was moved to top-level. Please use ‘pkgs.polari’ directly." pkgs.polari; # Added on 2024-08-11.
   pomodoro = lib.warn "The ‘gnome.pomodoro’ was moved to top-level. Please use ‘pkgs.gnome-pomodoro’ directly." pkgs.gnome-pomodoro; # Added on 2024-06-22.
+  quadrapassel = lib.warn "The ‘gnome.quadrapassel’ was moved to top-level. Please use ‘pkgs.quadrapassel’ directly." pkgs.quadrapassel; # Added on 2024-08-11.
   rygel = lib.warn "The ‘gnome.rygel’ was moved to top-level. Please use ‘pkgs.rygel’ directly." pkgs.rygel; # Added on 2024-06-22.
   seahorse = lib.warn "The ‘gnome.seahorse’ was moved to top-level. Please use ‘pkgs.seahorse’ directly." pkgs.seahorse; # Added on 2024-06-22.
   simple-scan = lib.warn "The ‘gnome.simple-scan’ was moved to top-level. Please use ‘pkgs.simple-scan’ directly." pkgs.simple-scan; # Added on 2024-06-22.
diff --git a/pkgs/desktops/gnome/games/quadrapassel/default.nix b/pkgs/desktops/gnome/games/quadrapassel/default.nix
deleted file mode 100644
index 3359dfdecc26..000000000000
--- a/pkgs/desktops/gnome/games/quadrapassel/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  pkg-config,
-  gtk3,
-  gnome,
-  adwaita-icon-theme,
-  gdk-pixbuf,
-  librsvg,
-  gsound,
-  libmanette,
-  gettext,
-  itstool,
-  libxml2,
-  clutter,
-  clutter-gtk,
-  wrapGAppsHook3,
-  meson,
-  ninja,
-  python3,
-  vala,
-  desktop-file-utils,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "quadrapassel";
-  version = "40.2";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/quadrapassel/${lib.versions.major version}/quadrapassel-${version}.tar.xz";
-    sha256 = "C9giQUIHxzEj7WpJ9yPaWsjdTfXTXtwJn/6i4TmcwAo=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    python3
-    vala
-    desktop-file-utils
-    pkg-config
-    adwaita-icon-theme
-    libxml2
-    itstool
-    gettext
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    gdk-pixbuf
-    librsvg
-    libmanette
-    gsound
-    clutter
-    libxml2
-    clutter-gtk
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "quadrapassel";
-      attrPath = "gnome.quadrapassel";
-    };
-  };
-
-  meta = with lib; {
-    description = "Classic falling-block game, Tetris";
-    mainProgram = "quadrapassel";
-    homepage = "https://gitlab.gnome.org/GNOME/quadrapassel";
-    license = licenses.gpl2Plus;
-    maintainers = teams.gnome.members;
-    platforms = platforms.linux;
-  };
-}
