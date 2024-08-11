From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/93] gnome-connections: Move to by-name
Date: Sun, 11 Aug 2024 14:13:34 +0000
Message-ID: <333917.patch.788630942d15@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/788630942d1592e575224eddc02b9dd8acc356cc
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-connections/package.nix | 66 +++++++++++++++++++
 .../gnome/apps/gnome-connections/default.nix  | 66 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 66 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-connections/package.nix
 delete mode 100644 pkgs/desktops/gnome/apps/gnome-connections/default.nix

diff --git a/pkgs/by-name/gn/gnome-connections/package.nix b/pkgs/by-name/gn/gnome-connections/package.nix
new file mode 100644
index 000000000000..0ae01fc27aee
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-connections/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  gettext,
+  itstool,
+  desktop-file-utils,
+  wrapGAppsHook3,
+  glib,
+  gtk3,
+  libhandy,
+  libsecret,
+  libxml2,
+  gtk-vnc,
+  gtk-frdp,
+  gnome,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-connections";
+  version = "46.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-connections/${lib.versions.major version}/gnome-connections-${version}.tar.xz";
+    hash = "sha256-+xzqaOeTC73B2yi3zQqaN80xDUtOeHL+gU9QoWqNJdM=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    vala
+    gettext
+    itstool
+    desktop-file-utils
+    glib # glib-compile-resources
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gtk-vnc
+    gtk3
+    libhandy
+    libsecret
+    libxml2
+    gtk-frdp
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-connections"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/connections";
+    description = "Remote desktop client for the GNOME desktop environment";
+    mainProgram = "gnome-connections";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome/apps/gnome-connections/default.nix b/pkgs/desktops/gnome/apps/gnome-connections/default.nix
deleted file mode 100644
index 0ae01fc27aee..000000000000
--- a/pkgs/desktops/gnome/apps/gnome-connections/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  vala,
-  gettext,
-  itstool,
-  desktop-file-utils,
-  wrapGAppsHook3,
-  glib,
-  gtk3,
-  libhandy,
-  libsecret,
-  libxml2,
-  gtk-vnc,
-  gtk-frdp,
-  gnome,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-connections";
-  version = "46.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-connections/${lib.versions.major version}/gnome-connections-${version}.tar.xz";
-    hash = "sha256-+xzqaOeTC73B2yi3zQqaN80xDUtOeHL+gU9QoWqNJdM=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    vala
-    gettext
-    itstool
-    desktop-file-utils
-    glib # glib-compile-resources
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    gtk-vnc
-    gtk3
-    libhandy
-    libsecret
-    libxml2
-    gtk-frdp
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript { packageName = "gnome-connections"; };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/connections";
-    description = "Remote desktop client for the GNOME desktop environment";
-    mainProgram = "gnome-connections";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f038510a9820..7f7fc0bbcb04 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36749,8 +36749,6 @@ with pkgs;
     gnome46Extensions
   ;
 
-  gnome-connections = callPackage ../desktops/gnome/apps/gnome-connections { };
-
   gnome-extensions-cli = python3Packages.callPackage ../desktops/gnome/misc/gnome-extensions-cli { };
 
   gnome-text-editor = callPackage ../desktops/gnome/apps/gnome-text-editor { };
