From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/93] five-or-more: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:16 +0000
Message-ID: <333917.patch.31b95b8251e7@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/31b95b8251e7b3ed8723f39ec3b35eb1701b9746
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 pkgs/by-name/fi/five-or-more/package.nix      | 64 ++++++++++++++++++
 pkgs/desktops/gnome/default.nix               |  3 +-
 .../gnome/games/five-or-more/default.nix      | 67 -------------------
 4 files changed, 66 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/fi/five-or-more/package.nix
 delete mode 100644 pkgs/desktops/gnome/games/five-or-more/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index a9f9ca8f09e0..55c91dc4f7c2 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -457,7 +457,7 @@ in
       environment.systemPackages = with pkgs.gnome; utils.removePackagesByName [
         pkgs.aisleriot
         pkgs.atomix
-        five-or-more
+        pkgs.five-or-more
         four-in-a-row
         pkgs.gnome-2048
         gnome-chess
diff --git a/pkgs/by-name/fi/five-or-more/package.nix b/pkgs/by-name/fi/five-or-more/package.nix
new file mode 100644
index 000000000000..7c66f4da4a61
--- /dev/null
+++ b/pkgs/by-name/fi/five-or-more/package.nix
@@ -0,0 +1,64 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  gnome,
+  gtk3,
+  wrapGAppsHook3,
+  librsvg,
+  libgnome-games-support,
+  gettext,
+  itstool,
+  libxml2,
+  python3,
+  vala,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "five-or-more";
+  version = "3.32.3";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/five-or-more/${lib.versions.majorMinor version}/five-or-more-${version}.tar.xz";
+    sha256 = "LRDXLu/esyS0R9YyrwwySW4l/BWjwB230vAMm1HQnvQ=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gettext
+    itstool
+    libxml2
+    python3
+    wrapGAppsHook3
+    vala
+  ];
+
+  buildInputs = [
+    gtk3
+    librsvg
+    libgnome-games-support
+  ];
+
+  postPatch = ''
+    chmod +x meson_post_install.py # patchShebangs requires executable file
+    patchShebangs meson_post_install.py
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "five-or-more"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/five-or-more";
+    description = "Remove colored balls from the board by forming lines";
+    mainProgram = "five-or-more";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl2;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index b11f5ce2a00f..51e8704d65fe 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -80,8 +80,6 @@ in
 
 #### Games
 
-  five-or-more = callPackage ./games/five-or-more { };
-
   four-in-a-row = callPackage ./games/four-in-a-row { };
 
   gnome-chess = callPackage ./games/gnome-chess { };
@@ -148,6 +146,7 @@ in
   evince = lib.warn "The ‘gnome.evince’ was moved to top-level. Please use ‘pkgs.evince’ directly." pkgs.evince; # Added on 2024-06-13.
   evolution-data-server = lib.warn "The ‘gnome.evolution-data-server’ was moved to top-level. Please use ‘pkgs.evolution-data-server’ directly." pkgs.evolution-data-server; # Added on 2024-06-13.
   file-roller = lib.warn "The ‘gnome.file-roller’ was moved to top-level. Please use ‘pkgs.file-roller’ directly." pkgs.file-roller; # Added on 2024-06-13.
+  five-or-more = lib.warn "The ‘gnome.five-or-more’ was moved to top-level. Please use ‘pkgs.five-or-more’ directly." pkgs.five-or-more; # Added on 2024-08-11.
   geary = lib.warn "The ‘gnome.geary’ was moved to top-level. Please use ‘pkgs.geary’ directly." pkgs.geary; # Added on 2024-06-22.
   ghex = lib.warn "The ‘gnome.ghex’ was moved to top-level. Please use ‘pkgs.ghex’ directly." pkgs.ghex; # Added on 2024-06-22.
   gitg = lib.warn "The ‘gnome.gitg’ was moved to top-level. Please use ‘pkgs.gitg’ directly." pkgs.gitg; # Added on 2024-06-22.
diff --git a/pkgs/desktops/gnome/games/five-or-more/default.nix b/pkgs/desktops/gnome/games/five-or-more/default.nix
deleted file mode 100644
index 870f1318716f..000000000000
--- a/pkgs/desktops/gnome/games/five-or-more/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  gnome,
-  gtk3,
-  wrapGAppsHook3,
-  librsvg,
-  libgnome-games-support,
-  gettext,
-  itstool,
-  libxml2,
-  python3,
-  vala,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "five-or-more";
-  version = "3.32.3";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/five-or-more/${lib.versions.majorMinor version}/five-or-more-${version}.tar.xz";
-    sha256 = "LRDXLu/esyS0R9YyrwwySW4l/BWjwB230vAMm1HQnvQ=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gettext
-    itstool
-    libxml2
-    python3
-    wrapGAppsHook3
-    vala
-  ];
-
-  buildInputs = [
-    gtk3
-    librsvg
-    libgnome-games-support
-  ];
-
-  postPatch = ''
-    chmod +x meson_post_install.py # patchShebangs requires executable file
-    patchShebangs meson_post_install.py
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "five-or-more";
-      attrPath = "gnome.five-or-more";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/five-or-more";
-    description = "Remove colored balls from the board by forming lines";
-    mainProgram = "five-or-more";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl2;
-    platforms = platforms.unix;
-  };
-}
