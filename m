From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] budgie-screensaver: move from budgie scope to top-level
Date: Mon, 15 Jul 2024 15:37:57 +0000
Message-ID: <327402.patch.228edade412a@nixpkgs.nixlore.dev>
In-Reply-To: <327402@nixpkgs.nixlore.dev>
References: <327402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327402/commits/228edade412a2856276b8c232791db859ceca8e3
X-GitHub-Login: Montmorency
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/budgie.nix  |  2 +-
 pkgs/by-name/bu/budgie-desktop/package.nix    |  3 +-
 .../by-name/bu/budgie-screensaver/package.nix | 62 +++++++++++++++++++
 .../budgie/budgie-screensaver/default.nix     | 62 -------------------
 pkgs/desktops/budgie/default.nix              |  1 -
 5 files changed, 65 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/bu/budgie-screensaver/package.nix
 delete mode 100644 pkgs/desktops/budgie/budgie-screensaver/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/budgie.nix b/nixos/modules/services/x11/desktop-managers/budgie.nix
index 38c4142bc8a1..a711c3ff1c57 100644
--- a/nixos/modules/services/x11/desktop-managers/budgie.nix
+++ b/nixos/modules/services/x11/desktop-managers/budgie.nix
@@ -125,7 +125,7 @@ in {
         budgie-control-center'
         (budgie-desktop-with-plugins.override { plugins = cfg.extraPlugins; })
         budgie-desktop-view
-        budgie.budgie-screensaver
+        budgie-screensaver
         budgie.budgie-session
 
         # Required by Budgie Menu.
diff --git a/pkgs/by-name/bu/budgie-desktop/package.nix b/pkgs/by-name/bu/budgie-desktop/package.nix
index 4970b6faa963..7b2116950b68 100644
--- a/pkgs/by-name/bu/budgie-desktop/package.nix
+++ b/pkgs/by-name/bu/budgie-desktop/package.nix
@@ -5,6 +5,7 @@
   accountsservice,
   alsa-lib,
   budgie,
+  budgie-screensaver,
   docbook-xsl-nons,
   glib,
   gnome,
@@ -74,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     accountsservice
     alsa-lib
-    budgie.budgie-screensaver
+    budgie-screensaver
     glib
     gnome-desktop
     gnome.gnome-settings-daemon
diff --git a/pkgs/by-name/bu/budgie-screensaver/package.nix b/pkgs/by-name/bu/budgie-screensaver/package.nix
new file mode 100644
index 000000000000..dc1ad85634c9
--- /dev/null
+++ b/pkgs/by-name/bu/budgie-screensaver/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  dbus-glib,
+  glib,
+  gnome-desktop,
+  gtk3,
+  intltool,
+  libgnomekbd,
+  libX11,
+  linux-pam,
+  meson,
+  ninja,
+  pkg-config,
+  systemd,
+  wrapGAppsHook3,
+  xorg,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "budgie-screensaver";
+  version = "5.1.0";
+
+  src = fetchFromGitHub {
+    owner = "BuddiesOfBudgie";
+    repo = "budgie-screensaver";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-N8x9hdbaMDisTbQPJedNO4UMLnCn+Q2hhm4udJZgQlc=";
+  };
+
+  nativeBuildInputs = [
+    intltool
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    dbus-glib
+    glib
+    gnome-desktop
+    gtk3
+    libgnomekbd
+    libX11
+    linux-pam
+    systemd
+    xorg.libXxf86vm
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-D_POSIX_C_SOURCE";
+
+  meta = {
+    description = "Fork of old GNOME Screensaver for purposes of providing an authentication prompt on wake";
+    homepage = "https://github.com/BuddiesOfBudgie/budgie-screensaver";
+    mainProgram = "budgie-screensaver";
+    platforms = lib.platforms.linux;
+    maintainers = lib.teams.budgie.members;
+    license = lib.licenses.gpl2Only;
+  };
+})
diff --git a/pkgs/desktops/budgie/budgie-screensaver/default.nix b/pkgs/desktops/budgie/budgie-screensaver/default.nix
deleted file mode 100644
index dc1ad85634c9..000000000000
--- a/pkgs/desktops/budgie/budgie-screensaver/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  dbus-glib,
-  glib,
-  gnome-desktop,
-  gtk3,
-  intltool,
-  libgnomekbd,
-  libX11,
-  linux-pam,
-  meson,
-  ninja,
-  pkg-config,
-  systemd,
-  wrapGAppsHook3,
-  xorg,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "budgie-screensaver";
-  version = "5.1.0";
-
-  src = fetchFromGitHub {
-    owner = "BuddiesOfBudgie";
-    repo = "budgie-screensaver";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-N8x9hdbaMDisTbQPJedNO4UMLnCn+Q2hhm4udJZgQlc=";
-  };
-
-  nativeBuildInputs = [
-    intltool
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    dbus-glib
-    glib
-    gnome-desktop
-    gtk3
-    libgnomekbd
-    libX11
-    linux-pam
-    systemd
-    xorg.libXxf86vm
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-D_POSIX_C_SOURCE";
-
-  meta = {
-    description = "Fork of old GNOME Screensaver for purposes of providing an authentication prompt on wake";
-    homepage = "https://github.com/BuddiesOfBudgie/budgie-screensaver";
-    mainProgram = "budgie-screensaver";
-    platforms = lib.platforms.linux;
-    maintainers = lib.teams.budgie.members;
-    license = lib.licenses.gpl2Only;
-  };
-})
diff --git a/pkgs/desktops/budgie/default.nix b/pkgs/desktops/budgie/default.nix
index 80def65811a9..d5a68d4e978e 100644
--- a/pkgs/desktops/budgie/default.nix
+++ b/pkgs/desktops/budgie/default.nix
@@ -6,7 +6,6 @@ lib.makeScope newScope (
     inherit (self) callPackage;
   in
   {
-    budgie-screensaver = callPackage ./budgie-screensaver { };
     budgie-session = callPackage ./budgie-session { };
     magpie = callPackage ./magpie { };
   }
