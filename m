From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gnome-firmware: move to by-name
Date: Wed, 06 Nov 2024 14:54:59 +0000
Message-ID: <354031.patch.e7e4f76aebab@nixpkgs.nixlore.dev>
In-Reply-To: <354031@nixpkgs.nixlore.dev>
References: <354031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354031/commits/e7e4f76aebab757d3088071c0aceac2df78a45bb
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/gnome-firmware/default.nix           | 70 -------------------
 pkgs/by-name/gn/gnome-firmware/package.nix    | 70 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 70 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/applications/misc/gnome-firmware/default.nix
 create mode 100644 pkgs/by-name/gn/gnome-firmware/package.nix

diff --git a/pkgs/applications/misc/gnome-firmware/default.nix b/pkgs/applications/misc/gnome-firmware/default.nix
deleted file mode 100644
index 665d08cae386..000000000000
--- a/pkgs/applications/misc/gnome-firmware/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gitUpdater,
-  appstream-glib,
-  desktop-file-utils,
-  fwupd,
-  gettext,
-  glib,
-  gtk4,
-  libadwaita,
-  libxmlb,
-  meson,
-  ninja,
-  pkg-config,
-  systemd,
-  help2man,
-  wrapGAppsHook4,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-firmware";
-  version = "46.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "World";
-    repo = "gnome-firmware";
-    rev = version;
-    sha256 = "sha256-tEMSlKsqqPMZA0Gr89+u3dmAmZ7ffQm/2i1AB93y05E=";
-  };
-
-  nativeBuildInputs = [
-    appstream-glib # for ITS rules
-    desktop-file-utils
-    gettext
-    help2man
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    fwupd
-    glib
-    gtk4
-    libadwaita
-    libxmlb
-    systemd
-  ];
-
-  mesonFlags = [
-    "-Dconsolekit=false"
-  ];
-
-  passthru.updateScript = gitUpdater {
-    ignoredVersions = "(alpha|beta|rc).*";
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/World/gnome-firmware";
-    description = "Tool for installing firmware on devices";
-    mainProgram = "gnome-firmware";
-    license = licenses.gpl2Plus;
-    maintainers = teams.gnome.members;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/gn/gnome-firmware/package.nix b/pkgs/by-name/gn/gnome-firmware/package.nix
new file mode 100644
index 000000000000..665d08cae386
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-firmware/package.nix
@@ -0,0 +1,70 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gitUpdater,
+  appstream-glib,
+  desktop-file-utils,
+  fwupd,
+  gettext,
+  glib,
+  gtk4,
+  libadwaita,
+  libxmlb,
+  meson,
+  ninja,
+  pkg-config,
+  systemd,
+  help2man,
+  wrapGAppsHook4,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-firmware";
+  version = "46.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "World";
+    repo = "gnome-firmware";
+    rev = version;
+    sha256 = "sha256-tEMSlKsqqPMZA0Gr89+u3dmAmZ7ffQm/2i1AB93y05E=";
+  };
+
+  nativeBuildInputs = [
+    appstream-glib # for ITS rules
+    desktop-file-utils
+    gettext
+    help2man
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    fwupd
+    glib
+    gtk4
+    libadwaita
+    libxmlb
+    systemd
+  ];
+
+  mesonFlags = [
+    "-Dconsolekit=false"
+  ];
+
+  passthru.updateScript = gitUpdater {
+    ignoredVersions = "(alpha|beta|rc).*";
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/World/gnome-firmware";
+    description = "Tool for installing firmware on devices";
+    mainProgram = "gnome-firmware";
+    license = licenses.gpl2Plus;
+    maintainers = teams.gnome.members;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cdf056feef01..e194cd92234f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17463,8 +17463,6 @@ with pkgs;
 
   gnome-desktop-testing = callPackage ../development/tools/gnome-desktop-testing { };
 
-  gnome-firmware = callPackage ../applications/misc/gnome-firmware { };
-
   gnome-tecla = callPackage ../applications/misc/gnome-tecla { };
 
   gnome-usage = callPackage ../applications/misc/gnome-usage { };
