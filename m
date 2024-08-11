From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/93] gnome-mahjongg: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:24 +0000
Message-ID: <333917.patch.828635c72508@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/828635c72508386c5a73de11046708bd6ea37631
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 pkgs/by-name/gn/gnome-mahjongg/package.nix    | 62 ++++++++++++++++++
 pkgs/desktops/gnome/default.nix               |  3 +-
 .../gnome/games/gnome-mahjongg/default.nix    | 65 -------------------
 4 files changed, 64 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-mahjongg/package.nix
 delete mode 100644 pkgs/desktops/gnome/games/gnome-mahjongg/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 1c56a2515abe..43d990068c73 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -462,7 +462,7 @@ in
         pkgs.gnome-2048
         pkgs.gnome-chess
         pkgs.gnome-klotski
-        gnome-mahjongg
+        pkgs.gnome-mahjongg
         gnome-mines
         gnome-nibbles
         gnome-robots
diff --git a/pkgs/by-name/gn/gnome-mahjongg/package.nix b/pkgs/by-name/gn/gnome-mahjongg/package.nix
new file mode 100644
index 000000000000..85b4e5b93307
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-mahjongg/package.nix
@@ -0,0 +1,62 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  pkg-config,
+  gnome,
+  gtk4,
+  wrapGAppsHook4,
+  libadwaita,
+  librsvg,
+  gettext,
+  itstool,
+  libxml2,
+  meson,
+  ninja,
+  glib,
+  vala,
+  desktop-file-utils,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-mahjongg";
+  version = "3.40.1";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-mahjongg/${lib.versions.majorMinor version}/gnome-mahjongg-${version}.tar.xz";
+    hash = "sha256-jtVO7K3jawgzaQb9jmyQKg1ve7u7Z2U8I5Vqa2MSI/Y=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    vala
+    desktop-file-utils
+    pkg-config
+    libxml2
+    itstool
+    gettext
+    wrapGAppsHook4
+    glib # for glib-compile-schemas
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+    librsvg
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-mahjongg"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-mahjongg";
+    description = "Disassemble a pile of tiles by removing matching pairs";
+    mainProgram = "gnome-mahjongg";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index b0179b1a4a1b..76bee393d770 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -80,8 +80,6 @@ in
 
 #### Games
 
-  gnome-mahjongg = callPackage ./games/gnome-mahjongg { };
-
   gnome-mines = callPackage ./games/gnome-mines { };
 
   gnome-nibbles = callPackage ./games/gnome-nibbles { };
@@ -162,6 +160,7 @@ in
   gnome-keyring = lib.warn "The ‘gnome.gnome-keyring’ was moved to top-level. Please use ‘pkgs.gnome-keyring’ directly." pkgs.gnome-keyring; # Added on 2024-06-22.
   gnome-klotski = lib.warn "The ‘gnome.gnome-klotski’ was moved to top-level. Please use ‘pkgs.gnome-klotski’ directly." pkgs.gnome-klotski; # Added on 2024-08-11.
   gnome-logs = lib.warn "The ‘gnome.gnome-logs’ was moved to top-level. Please use ‘pkgs.gnome-logs’ directly." pkgs.gnome-logs; # Added on 2024-08-11.
+  gnome-mahjongg = lib.warn "The ‘gnome.gnome-mahjongg’ was moved to top-level. Please use ‘pkgs.gnome-mahjongg’ directly." pkgs.gnome-mahjongg; # Added on 2024-08-11.
   gnome-maps = lib.warn "The ‘gnome.gnome-maps’ was moved to top-level. Please use ‘pkgs.gnome-maps’ directly." pkgs.gnome-maps; # Added on 2024-08-11.
   gnome-music = lib.warn "The ‘gnome.gnome-music’ was moved to top-level. Please use ‘pkgs.gnome-music’ directly." pkgs.gnome-music; # Added on 2024-08-11.
   gnome-nettool = lib.warn "The ‘gnome.gnome-nettool’ was moved to top-level. Please use ‘pkgs.gnome-nettool’ directly." pkgs.gnome-nettool; # Added on 2024-08-11.
diff --git a/pkgs/desktops/gnome/games/gnome-mahjongg/default.nix b/pkgs/desktops/gnome/games/gnome-mahjongg/default.nix
deleted file mode 100644
index ce3a2402b9de..000000000000
--- a/pkgs/desktops/gnome/games/gnome-mahjongg/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  pkg-config,
-  gnome,
-  gtk4,
-  wrapGAppsHook4,
-  libadwaita,
-  librsvg,
-  gettext,
-  itstool,
-  libxml2,
-  meson,
-  ninja,
-  glib,
-  vala,
-  desktop-file-utils,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-mahjongg";
-  version = "3.40.1";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-mahjongg/${lib.versions.majorMinor version}/gnome-mahjongg-${version}.tar.xz";
-    hash = "sha256-jtVO7K3jawgzaQb9jmyQKg1ve7u7Z2U8I5Vqa2MSI/Y=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    vala
-    desktop-file-utils
-    pkg-config
-    libxml2
-    itstool
-    gettext
-    wrapGAppsHook4
-    glib # for glib-compile-schemas
-  ];
-
-  buildInputs = [
-    glib
-    gtk4
-    libadwaita
-    librsvg
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-mahjongg";
-      attrPath = "gnome.gnome-mahjongg";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-mahjongg";
-    description = "Disassemble a pile of tiles by removing matching pairs";
-    mainProgram = "gnome-mahjongg";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-  };
-}
