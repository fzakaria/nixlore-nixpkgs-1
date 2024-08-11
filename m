From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/93] gnome-klotski: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:22 +0000
Message-ID: <333917.patch.b4e480f91977@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/b4e480f919774e078422b6cd6cf3ed4d23011e5c
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 pkgs/by-name/gn/gnome-klotski/package.nix     | 74 ++++++++++++++++++
 pkgs/desktops/gnome/default.nix               |  3 +-
 .../gnome/games/gnome-klotski/default.nix     | 77 -------------------
 4 files changed, 76 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-klotski/package.nix
 delete mode 100644 pkgs/desktops/gnome/games/gnome-klotski/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index e30ee1257148..1c56a2515abe 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -461,7 +461,7 @@ in
         pkgs.four-in-a-row
         pkgs.gnome-2048
         pkgs.gnome-chess
-        gnome-klotski
+        pkgs.gnome-klotski
         gnome-mahjongg
         gnome-mines
         gnome-nibbles
diff --git a/pkgs/by-name/gn/gnome-klotski/package.nix b/pkgs/by-name/gn/gnome-klotski/package.nix
new file mode 100644
index 000000000000..11680d5466b2
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-klotski/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  vala,
+  gnome,
+  adwaita-icon-theme,
+  gtk3,
+  wrapGAppsHook3,
+  appstream-glib,
+  desktop-file-utils,
+  glib,
+  librsvg,
+  libxml2,
+  gettext,
+  itstool,
+  libgee,
+  libgnome-games-support,
+  meson,
+  ninja,
+  python3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-klotski";
+  version = "3.38.2";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-klotski/${lib.versions.majorMinor version}/gnome-klotski-${version}.tar.xz";
+    sha256 = "1qm01hdd5yp8chig62bj10912vclbdvywwczs84sfg4zci2phqwi";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    vala
+    meson
+    ninja
+    python3
+    wrapGAppsHook3
+    gettext
+    itstool
+    libxml2
+    appstream-glib
+    desktop-file-utils
+    adwaita-icon-theme
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    librsvg
+    libgee
+    libgnome-games-support
+  ];
+
+  postPatch = ''
+    chmod +x build-aux/meson_post_install.py
+    patchShebangs build-aux/meson_post_install.py
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-klotski"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-klotski";
+    description = "Slide blocks to solve the puzzle";
+    mainProgram = "gnome-klotski";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl2;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index a53b64279b97..b0179b1a4a1b 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -80,8 +80,6 @@ in
 
 #### Games
 
-  gnome-klotski = callPackage ./games/gnome-klotski { };
-
   gnome-mahjongg = callPackage ./games/gnome-mahjongg { };
 
   gnome-mines = callPackage ./games/gnome-mines { };
@@ -162,6 +160,7 @@ in
   gnome-disk-utility = lib.warn "The ‘gnome.gnome-disk-utility’ was moved to top-level. Please use ‘pkgs.gnome-disk-utility’ directly." pkgs.gnome-disk-utility; # Added on 2024-06-22.
   gnome-font-viewer = lib.warn "The ‘gnome.gnome-font-viewer’ was moved to top-level. Please use ‘pkgs.gnome-font-viewer’ directly." pkgs.gnome-font-viewer; # Added on 2024-06-22.
   gnome-keyring = lib.warn "The ‘gnome.gnome-keyring’ was moved to top-level. Please use ‘pkgs.gnome-keyring’ directly." pkgs.gnome-keyring; # Added on 2024-06-22.
+  gnome-klotski = lib.warn "The ‘gnome.gnome-klotski’ was moved to top-level. Please use ‘pkgs.gnome-klotski’ directly." pkgs.gnome-klotski; # Added on 2024-08-11.
   gnome-logs = lib.warn "The ‘gnome.gnome-logs’ was moved to top-level. Please use ‘pkgs.gnome-logs’ directly." pkgs.gnome-logs; # Added on 2024-08-11.
   gnome-maps = lib.warn "The ‘gnome.gnome-maps’ was moved to top-level. Please use ‘pkgs.gnome-maps’ directly." pkgs.gnome-maps; # Added on 2024-08-11.
   gnome-music = lib.warn "The ‘gnome.gnome-music’ was moved to top-level. Please use ‘pkgs.gnome-music’ directly." pkgs.gnome-music; # Added on 2024-08-11.
diff --git a/pkgs/desktops/gnome/games/gnome-klotski/default.nix b/pkgs/desktops/gnome/games/gnome-klotski/default.nix
deleted file mode 100644
index 80b5fdc1b224..000000000000
--- a/pkgs/desktops/gnome/games/gnome-klotski/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  vala,
-  gnome,
-  adwaita-icon-theme,
-  gtk3,
-  wrapGAppsHook3,
-  appstream-glib,
-  desktop-file-utils,
-  glib,
-  librsvg,
-  libxml2,
-  gettext,
-  itstool,
-  libgee,
-  libgnome-games-support,
-  meson,
-  ninja,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-klotski";
-  version = "3.38.2";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-klotski/${lib.versions.majorMinor version}/gnome-klotski-${version}.tar.xz";
-    sha256 = "1qm01hdd5yp8chig62bj10912vclbdvywwczs84sfg4zci2phqwi";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    vala
-    meson
-    ninja
-    python3
-    wrapGAppsHook3
-    gettext
-    itstool
-    libxml2
-    appstream-glib
-    desktop-file-utils
-    adwaita-icon-theme
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    librsvg
-    libgee
-    libgnome-games-support
-  ];
-
-  postPatch = ''
-    chmod +x build-aux/meson_post_install.py
-    patchShebangs build-aux/meson_post_install.py
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-klotski";
-      attrPath = "gnome.gnome-klotski";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-klotski";
-    description = "Slide blocks to solve the puzzle";
-    mainProgram = "gnome-klotski";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl2;
-    platforms = platforms.unix;
-  };
-}
