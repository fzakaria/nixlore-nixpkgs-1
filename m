From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] pantheon.granite{,7}: Move into pkgs/desktops/pantheon/libraries
Date: Fri, 13 Dec 2024 15:30:14 +0000
Message-ID: <364951.patch.6fb80f95668b@nixpkgs.nixlore.dev>
In-Reply-To: <364951@nixpkgs.nixlore.dev>
References: <364951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364951/commits/6fb80f95668ba4ce5df844ed88661dae2a7b289f
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, we have another library to package.
---
 pkgs/desktops/pantheon/default.nix            |  4 +-
 pkgs/desktops/pantheon/granite/7/default.nix  | 70 -------------------
 pkgs/desktops/pantheon/granite/default.nix    | 70 -------------------
 .../pantheon/libraries/granite/7/default.nix  | 70 +++++++++++++++++++
 .../pantheon/libraries/granite/default.nix    | 70 +++++++++++++++++++
 5 files changed, 142 insertions(+), 142 deletions(-)
 delete mode 100644 pkgs/desktops/pantheon/granite/7/default.nix
 delete mode 100644 pkgs/desktops/pantheon/granite/default.nix
 create mode 100644 pkgs/desktops/pantheon/libraries/granite/7/default.nix
 create mode 100644 pkgs/desktops/pantheon/libraries/granite/default.nix

diff --git a/pkgs/desktops/pantheon/default.nix b/pkgs/desktops/pantheon/default.nix
index cde3255eb46f..9438e26ad1de 100644
--- a/pkgs/desktops/pantheon/default.nix
+++ b/pkgs/desktops/pantheon/default.nix
@@ -111,9 +111,9 @@ lib.makeScope pkgs.newScope (self: with self; {
 
   #### LIBRARIES
 
-  granite = callPackage ./granite { };
+  granite = callPackage ./libraries/granite { };
 
-  granite7 = callPackage ./granite/7 { };
+  granite7 = callPackage ./libraries/granite/7 { };
 
   #### SERVICES
 
diff --git a/pkgs/desktops/pantheon/granite/7/default.nix b/pkgs/desktops/pantheon/granite/7/default.nix
deleted file mode 100644
index 7e64ff2f1810..000000000000
--- a/pkgs/desktops/pantheon/granite/7/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  nix-update-script,
-  meson,
-  ninja,
-  sassc,
-  vala,
-  pkg-config,
-  libgee,
-  gtk4,
-  glib,
-  gettext,
-  gsettings-desktop-schemas,
-  gobject-introspection,
-  wrapGAppsHook4,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "granite";
-  version = "7.6.0";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "elementary";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-bv2rOq16xg9lCWfcLzAFN4LjBTJBxPhXvEJzutkdYzs=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    gobject-introspection
-    meson
-    ninja
-    pkg-config
-    sassc
-    vala
-    wrapGAppsHook4
-  ];
-
-  propagatedBuildInputs = [
-    glib
-    gsettings-desktop-schemas # is_clock_format_12h uses "org.gnome.desktop.interface clock-format"
-    gtk4
-    libgee
-  ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    description = "Extension to GTK used by elementary OS";
-    longDescription = ''
-      Granite is a companion library for GTK and GLib. Among other things, it provides complex widgets and convenience functions
-      designed for use in apps built for elementary OS.
-    '';
-    homepage = "https://github.com/elementary/granite";
-    license = licenses.lgpl3Plus;
-    platforms = platforms.linux;
-    maintainers = teams.pantheon.members;
-    mainProgram = "granite-7-demo";
-  };
-}
diff --git a/pkgs/desktops/pantheon/granite/default.nix b/pkgs/desktops/pantheon/granite/default.nix
deleted file mode 100644
index ffbbca7b44c4..000000000000
--- a/pkgs/desktops/pantheon/granite/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  python3,
-  meson,
-  ninja,
-  vala,
-  pkg-config,
-  libgee,
-  gtk3,
-  glib,
-  gettext,
-  gsettings-desktop-schemas,
-  gobject-introspection,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "granite";
-  version = "6.2.0"; # nixpkgs-update: no auto update
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "elementary";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-WM0Wo9giVP5pkMFaPCHsMfnAP6xD71zg6QLCYV6lmkY=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    gobject-introspection
-    meson
-    ninja
-    pkg-config
-    python3
-    vala
-    wrapGAppsHook3
-  ];
-
-  propagatedBuildInputs = [
-    glib
-    gsettings-desktop-schemas # is_clock_format_12h uses "org.gnome.desktop.interface clock-format"
-    gtk3
-    libgee
-  ];
-
-  postPatch = ''
-    chmod +x meson/post_install.py
-    patchShebangs meson/post_install.py
-  '';
-
-  meta = with lib; {
-    description = "Extension to GTK used by elementary OS";
-    longDescription = ''
-      Granite is a companion library for GTK and GLib. Among other things, it provides complex widgets and convenience functions
-      designed for use in apps built for elementary OS.
-    '';
-    homepage = "https://github.com/elementary/granite";
-    license = licenses.lgpl3Plus;
-    platforms = platforms.linux;
-    maintainers = teams.pantheon.members;
-    mainProgram = "granite-demo";
-  };
-}
diff --git a/pkgs/desktops/pantheon/libraries/granite/7/default.nix b/pkgs/desktops/pantheon/libraries/granite/7/default.nix
new file mode 100644
index 000000000000..7e64ff2f1810
--- /dev/null
+++ b/pkgs/desktops/pantheon/libraries/granite/7/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  meson,
+  ninja,
+  sassc,
+  vala,
+  pkg-config,
+  libgee,
+  gtk4,
+  glib,
+  gettext,
+  gsettings-desktop-schemas,
+  gobject-introspection,
+  wrapGAppsHook4,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "granite";
+  version = "7.6.0";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "elementary";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-bv2rOq16xg9lCWfcLzAFN4LjBTJBxPhXvEJzutkdYzs=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    sassc
+    vala
+    wrapGAppsHook4
+  ];
+
+  propagatedBuildInputs = [
+    glib
+    gsettings-desktop-schemas # is_clock_format_12h uses "org.gnome.desktop.interface clock-format"
+    gtk4
+    libgee
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    description = "Extension to GTK used by elementary OS";
+    longDescription = ''
+      Granite is a companion library for GTK and GLib. Among other things, it provides complex widgets and convenience functions
+      designed for use in apps built for elementary OS.
+    '';
+    homepage = "https://github.com/elementary/granite";
+    license = licenses.lgpl3Plus;
+    platforms = platforms.linux;
+    maintainers = teams.pantheon.members;
+    mainProgram = "granite-7-demo";
+  };
+}
diff --git a/pkgs/desktops/pantheon/libraries/granite/default.nix b/pkgs/desktops/pantheon/libraries/granite/default.nix
new file mode 100644
index 000000000000..ffbbca7b44c4
--- /dev/null
+++ b/pkgs/desktops/pantheon/libraries/granite/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3,
+  meson,
+  ninja,
+  vala,
+  pkg-config,
+  libgee,
+  gtk3,
+  glib,
+  gettext,
+  gsettings-desktop-schemas,
+  gobject-introspection,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "granite";
+  version = "6.2.0"; # nixpkgs-update: no auto update
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "elementary";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-WM0Wo9giVP5pkMFaPCHsMfnAP6xD71zg6QLCYV6lmkY=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    python3
+    vala
+    wrapGAppsHook3
+  ];
+
+  propagatedBuildInputs = [
+    glib
+    gsettings-desktop-schemas # is_clock_format_12h uses "org.gnome.desktop.interface clock-format"
+    gtk3
+    libgee
+  ];
+
+  postPatch = ''
+    chmod +x meson/post_install.py
+    patchShebangs meson/post_install.py
+  '';
+
+  meta = with lib; {
+    description = "Extension to GTK used by elementary OS";
+    longDescription = ''
+      Granite is a companion library for GTK and GLib. Among other things, it provides complex widgets and convenience functions
+      designed for use in apps built for elementary OS.
+    '';
+    homepage = "https://github.com/elementary/granite";
+    license = licenses.lgpl3Plus;
+    platforms = platforms.linux;
+    maintainers = teams.pantheon.members;
+    mainProgram = "granite-demo";
+  };
+}
