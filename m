From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/93] gnome-sound-recorder: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:13:53 +0000
Message-ID: <333917.patch.30b3caaa5e61@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/30b3caaa5e6113d79f29c61f58a4e7c89dfe5c66
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gn/gnome-sound-recorder/package.nix       | 76 ++++++++++++++++++
 .../apps/gnome-sound-recorder/default.nix     | 79 -------------------
 pkgs/desktops/gnome/default.nix               |  3 +-
 3 files changed, 77 insertions(+), 81 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-sound-recorder/package.nix
 delete mode 100644 pkgs/desktops/gnome/apps/gnome-sound-recorder/default.nix

diff --git a/pkgs/by-name/gn/gnome-sound-recorder/package.nix b/pkgs/by-name/gn/gnome-sound-recorder/package.nix
new file mode 100644
index 000000000000..846624fe6280
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-sound-recorder/package.nix
@@ -0,0 +1,76 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  pkg-config,
+  gettext,
+  gobject-introspection,
+  wrapGAppsHook4,
+  gjs,
+  glib,
+  gtk4,
+  gdk-pixbuf,
+  gst_all_1,
+  gnome,
+  meson,
+  ninja,
+  python3,
+  desktop-file-utils,
+  libadwaita,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-sound-recorder";
+  version = "43.beta";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-sound-recorder/${lib.versions.major version}/gnome-sound-recorder-${version}.tar.xz";
+    sha256 = "bbbbmjsbUv0KtU+aW/Tymctx5SoTrF/fw+dOtGmFpOY=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    meson
+    ninja
+    gobject-introspection
+    wrapGAppsHook4
+    python3
+    desktop-file-utils
+  ];
+
+  buildInputs =
+    [
+      gjs
+      glib
+      gtk4
+      gdk-pixbuf
+      libadwaita
+    ]
+    ++ (with gst_all_1; [
+      gstreamer
+      gst-plugins-base
+      gst-plugins-good
+      gst-plugins-bad # for gstreamer-player-1.0
+    ]);
+
+  postPatch = ''
+    chmod +x build-aux/meson_post_install.py
+    substituteInPlace build-aux/meson_post_install.py \
+      --replace-fail 'gtk-update-icon-cache' 'gtk4-update-icon-cache'
+    patchShebangs build-aux/meson_post_install.py
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-sound-recorder"; };
+  };
+
+  meta = with lib; {
+    description = "Simple and modern sound recorder";
+    mainProgram = "gnome-sound-recorder";
+    homepage = "https://gitlab.gnome.org/World/vocalis";
+    license = licenses.gpl2Plus;
+    maintainers = teams.gnome.members;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome/apps/gnome-sound-recorder/default.nix b/pkgs/desktops/gnome/apps/gnome-sound-recorder/default.nix
deleted file mode 100644
index 31aeadec7968..000000000000
--- a/pkgs/desktops/gnome/apps/gnome-sound-recorder/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  pkg-config,
-  gettext,
-  gobject-introspection,
-  wrapGAppsHook4,
-  gjs,
-  glib,
-  gtk4,
-  gdk-pixbuf,
-  gst_all_1,
-  gnome,
-  meson,
-  ninja,
-  python3,
-  desktop-file-utils,
-  libadwaita,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-sound-recorder";
-  version = "43.beta";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-sound-recorder/${lib.versions.major version}/gnome-sound-recorder-${version}.tar.xz";
-    sha256 = "bbbbmjsbUv0KtU+aW/Tymctx5SoTrF/fw+dOtGmFpOY=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    meson
-    ninja
-    gobject-introspection
-    wrapGAppsHook4
-    python3
-    desktop-file-utils
-  ];
-
-  buildInputs =
-    [
-      gjs
-      glib
-      gtk4
-      gdk-pixbuf
-      libadwaita
-    ]
-    ++ (with gst_all_1; [
-      gstreamer
-      gst-plugins-base
-      gst-plugins-good
-      gst-plugins-bad # for gstreamer-player-1.0
-    ]);
-
-  postPatch = ''
-    chmod +x build-aux/meson_post_install.py
-    substituteInPlace build-aux/meson_post_install.py \
-      --replace-fail 'gtk-update-icon-cache' 'gtk4-update-icon-cache'
-    patchShebangs build-aux/meson_post_install.py
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-sound-recorder";
-      attrPath = "gnome.gnome-sound-recorder";
-    };
-  };
-
-  meta = with lib; {
-    description = "Simple and modern sound recorder";
-    mainProgram = "gnome-sound-recorder";
-    homepage = "https://gitlab.gnome.org/World/vocalis";
-    license = licenses.gpl2Plus;
-    maintainers = teams.gnome.members;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 1d34ff900e0a..d8271d979c8f 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -90,8 +90,6 @@ in
 
 #### Apps (http://ftp.acc.umu.se/pub/GNOME/apps/)
 
-  gnome-sound-recorder = callPackage ./apps/gnome-sound-recorder { };
-
   gnome-weather = callPackage ./apps/gnome-weather { };
 
   polari = callPackage ./apps/polari { };
@@ -192,6 +190,7 @@ in
   gnome-packagekit = lib.warn "The ‘gnome.gnome-packagekit’ was moved to top-level. Please use ‘pkgs.gnome-packagekit’ directly." pkgs.gnome-packagekit; # Added on 2024-06-22.
   gnome-power-manager = lib.warn "The ‘gnome.gnome-power-manager’ was moved to top-level. Please use ‘pkgs.gnome-power-manager’ directly." pkgs.gnome-power-manager; # Added on 2024-08-11.
   gnome-screenshot = lib.warn "The ‘gnome.gnome-screenshot’ was moved to top-level. Please use ‘pkgs.gnome-screenshot’ directly." pkgs.gnome-screenshot; # Added on 2024-06-22.
+  gnome-sound-recorder = lib.warn "The ‘gnome.gnome-sound-recorder’ was moved to top-level. Please use ‘pkgs.gnome-sound-recorder’ directly." pkgs.gnome-sound-recorder; # Added on 2024-08-11.
   gnome-system-monitor = lib.warn "The ‘gnome.gnome-system-monitor’ was moved to top-level. Please use ‘pkgs.gnome-system-monitor’ directly." pkgs.gnome-system-monitor; # Added on 2024-06-22.
   gnome-terminal = lib.warn "The ‘gnome.gnome-terminal’ was moved to top-level. Please use ‘pkgs.gnome-terminal’ directly." pkgs.gnome-terminal; # Added on 2024-06-13.
   gnome-themes-extra = lib.warn "The ‘gnome.gnome-themes-extra’ was moved to top-level. Please use ‘pkgs.gnome-themes-extra’ directly." pkgs.gnome-themes-extra; # Added on 2024-06-22.
