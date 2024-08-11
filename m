From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/93] four-in-a-row: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:18 +0000
Message-ID: <333917.patch.076fe09eebc8@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/076fe09eebc88d01901f2359281520abd7b1670f
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 pkgs/by-name/fo/four-in-a-row/package.nix     | 66 ++++++++++++++++++
 pkgs/desktops/gnome/default.nix               |  3 +-
 .../gnome/games/four-in-a-row/default.nix     | 69 -------------------
 4 files changed, 68 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/fo/four-in-a-row/package.nix
 delete mode 100644 pkgs/desktops/gnome/games/four-in-a-row/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 55c91dc4f7c2..775244cd6e9a 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -458,7 +458,7 @@ in
         pkgs.aisleriot
         pkgs.atomix
         pkgs.five-or-more
-        four-in-a-row
+        pkgs.four-in-a-row
         pkgs.gnome-2048
         gnome-chess
         gnome-klotski
diff --git a/pkgs/by-name/fo/four-in-a-row/package.nix b/pkgs/by-name/fo/four-in-a-row/package.nix
new file mode 100644
index 000000000000..f2b9b8335abe
--- /dev/null
+++ b/pkgs/by-name/fo/four-in-a-row/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gnome,
+  adwaita-icon-theme,
+  gtk3,
+  wrapGAppsHook3,
+  gettext,
+  meson,
+  gsound,
+  librsvg,
+  itstool,
+  vala,
+  python3,
+  ninja,
+  desktop-file-utils,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "four-in-a-row";
+  version = "3.38.1";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/four-in-a-row/${lib.versions.majorMinor version}/four-in-a-row-${version}.tar.xz";
+    sha256 = "10ji60bdfdzb6wk5dkwjc3yww7hqi3yjcx1k1z7x2521h2dpdli1";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook3
+    gettext
+    meson
+    itstool
+    vala
+    ninja
+    python3
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    gtk3
+    gsound
+    librsvg
+    adwaita-icon-theme
+  ];
+
+  postPatch = ''
+    chmod +x build-aux/meson_post_install.py
+    patchShebangs build-aux/meson_post_install.py
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "four-in-a-row"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/four-in-a-row";
+    description = "Make lines of the same color to win";
+    mainProgram = "four-in-a-row";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl2;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 51e8704d65fe..efe5c465a459 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -80,8 +80,6 @@ in
 
 #### Games
 
-  four-in-a-row = callPackage ./games/four-in-a-row { };
-
   gnome-chess = callPackage ./games/gnome-chess { };
 
   gnome-klotski = callPackage ./games/gnome-klotski { };
@@ -147,6 +145,7 @@ in
   evolution-data-server = lib.warn "The ‘gnome.evolution-data-server’ was moved to top-level. Please use ‘pkgs.evolution-data-server’ directly." pkgs.evolution-data-server; # Added on 2024-06-13.
   file-roller = lib.warn "The ‘gnome.file-roller’ was moved to top-level. Please use ‘pkgs.file-roller’ directly." pkgs.file-roller; # Added on 2024-06-13.
   five-or-more = lib.warn "The ‘gnome.five-or-more’ was moved to top-level. Please use ‘pkgs.five-or-more’ directly." pkgs.five-or-more; # Added on 2024-08-11.
+  four-in-a-row = lib.warn "The ‘gnome.four-in-a-row’ was moved to top-level. Please use ‘pkgs.four-in-a-row’ directly." pkgs.four-in-a-row; # Added on 2024-08-11.
   geary = lib.warn "The ‘gnome.geary’ was moved to top-level. Please use ‘pkgs.geary’ directly." pkgs.geary; # Added on 2024-06-22.
   ghex = lib.warn "The ‘gnome.ghex’ was moved to top-level. Please use ‘pkgs.ghex’ directly." pkgs.ghex; # Added on 2024-06-22.
   gitg = lib.warn "The ‘gnome.gitg’ was moved to top-level. Please use ‘pkgs.gitg’ directly." pkgs.gitg; # Added on 2024-06-22.
diff --git a/pkgs/desktops/gnome/games/four-in-a-row/default.nix b/pkgs/desktops/gnome/games/four-in-a-row/default.nix
deleted file mode 100644
index a64a6252fd05..000000000000
--- a/pkgs/desktops/gnome/games/four-in-a-row/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gnome,
-  adwaita-icon-theme,
-  gtk3,
-  wrapGAppsHook3,
-  gettext,
-  meson,
-  gsound,
-  librsvg,
-  itstool,
-  vala,
-  python3,
-  ninja,
-  desktop-file-utils,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "four-in-a-row";
-  version = "3.38.1";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/four-in-a-row/${lib.versions.majorMinor version}/four-in-a-row-${version}.tar.xz";
-    sha256 = "10ji60bdfdzb6wk5dkwjc3yww7hqi3yjcx1k1z7x2521h2dpdli1";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    wrapGAppsHook3
-    gettext
-    meson
-    itstool
-    vala
-    ninja
-    python3
-    desktop-file-utils
-  ];
-
-  buildInputs = [
-    gtk3
-    gsound
-    librsvg
-    adwaita-icon-theme
-  ];
-
-  postPatch = ''
-    chmod +x build-aux/meson_post_install.py
-    patchShebangs build-aux/meson_post_install.py
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "four-in-a-row";
-      attrPath = "gnome.four-in-a-row";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/four-in-a-row";
-    description = "Make lines of the same color to win";
-    mainProgram = "four-in-a-row";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl2;
-    platforms = platforms.unix;
-  };
-}
