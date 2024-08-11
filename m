From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/93] gnome-remote-desktop: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:10 +0000
Message-ID: <333917.patch.18859a6bad65@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/18859a6bad65a309ef7bdd844da020e7cd572aa7
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/gnome-remote-desktop.nix   |  8 +-
 .../bu/budgie-control-center/package.nix      |  3 +-
 .../gn/gnome-remote-desktop/package.nix       | 94 ++++++++++++++++++
 .../core/gnome-remote-desktop/default.nix     | 97 -------------------
 pkgs/desktops/gnome/default.nix               |  3 +-
 5 files changed, 101 insertions(+), 104 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-remote-desktop/package.nix
 delete mode 100644 pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix

diff --git a/nixos/modules/services/desktops/gnome/gnome-remote-desktop.nix b/nixos/modules/services/desktops/gnome/gnome-remote-desktop.nix
index d81a9edfa126..8ffb4a201e36 100644
--- a/nixos/modules/services/desktops/gnome/gnome-remote-desktop.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-remote-desktop.nix
@@ -16,12 +16,12 @@
   ###### implementation
   config = lib.mkIf config.services.gnome.gnome-remote-desktop.enable {
     services.pipewire.enable = true;
-    services.dbus.packages = [ pkgs.gnome.gnome-remote-desktop ];
+    services.dbus.packages = [ pkgs.gnome-remote-desktop ];
 
-    environment.systemPackages = [ pkgs.gnome.gnome-remote-desktop ];
+    environment.systemPackages = [ pkgs.gnome-remote-desktop ];
 
-    systemd.packages = [ pkgs.gnome.gnome-remote-desktop ];
-    systemd.tmpfiles.packages = [ pkgs.gnome.gnome-remote-desktop ];
+    systemd.packages = [ pkgs.gnome-remote-desktop ];
+    systemd.tmpfiles.packages = [ pkgs.gnome-remote-desktop ];
 
     # TODO: if possible, switch to using provided g-r-d sysusers.d
     users = {
diff --git a/pkgs/by-name/bu/budgie-control-center/package.nix b/pkgs/by-name/bu/budgie-control-center/package.nix
index 418a4d5493f1..3efe7787db6f 100644
--- a/pkgs/by-name/bu/budgie-control-center/package.nix
+++ b/pkgs/by-name/bu/budgie-control-center/package.nix
@@ -23,6 +23,7 @@
   gnome,
   gnome-color-manager,
   gnome-desktop,
+  gnome-remote-desktop,
   gnome-user-share,
   gsettings-desktop-schemas,
   gsound,
@@ -116,7 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
     adwaita-icon-theme
     cheese
     gnome.gnome-bluetooth_1_0
-    gnome.gnome-remote-desktop
+    gnome-remote-desktop
     gnome.gnome-settings-daemon
     gnome-user-share
     gnome.mutter
diff --git a/pkgs/by-name/gn/gnome-remote-desktop/package.nix b/pkgs/by-name/gn/gnome-remote-desktop/package.nix
new file mode 100644
index 000000000000..31896fef41b0
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-remote-desktop/package.nix
@@ -0,0 +1,94 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  cairo,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  asciidoc,
+  wrapGAppsHook3,
+  glib,
+  libei,
+  libepoxy,
+  libdrm,
+  nv-codec-headers-11,
+  pipewire,
+  systemd,
+  libsecret,
+  libnotify,
+  libopus,
+  libxkbcommon,
+  gdk-pixbuf,
+  freerdp3,
+  fdk_aac,
+  tpm2-tss,
+  fuse3,
+  gnome,
+  polkit,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-remote-desktop";
+  version = "46.4";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-remote-desktop/${lib.versions.major version}/gnome-remote-desktop-${version}.tar.xz";
+    hash = "sha256-KLwH6W2qFJy45NCldN8KLObsbOZHutyGFUzmEoIsxR4=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    python3
+    asciidoc
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    cairo
+    freerdp3
+    fdk_aac
+    tpm2-tss
+    fuse3
+    gdk-pixbuf # For libnotify
+    glib
+    libei
+    libepoxy
+    libdrm
+    nv-codec-headers-11
+    libnotify
+    libopus
+    libsecret
+    libxkbcommon
+    pipewire
+    systemd
+    polkit # For polkit-gobject
+  ];
+
+  mesonFlags = [
+    "-Dconf_dir=/etc/gnome-remote-desktop"
+    "-Dsystemd_user_unit_dir=${placeholder "out"}/lib/systemd/user"
+    "-Dsystemd_system_unit_dir=${placeholder "out"}/lib/systemd/system"
+    "-Dsystemd_sysusers_dir=${placeholder "out"}/lib/sysusers.d"
+    "-Dsystemd_tmpfiles_dir=${placeholder "out"}/lib/tmpfiles.d"
+    "-Dtests=false" # Too deep of a rabbit hole.
+    # TODO: investigate who should be fixed here.
+    "-Dc_args=-I${freerdp3}/include/winpr3"
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-remote-desktop"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-remote-desktop";
+    description = "GNOME Remote Desktop server";
+    mainProgram = "grdctl";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix b/pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix
deleted file mode 100644
index 2d80375c167f..000000000000
--- a/pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  cairo,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  asciidoc,
-  wrapGAppsHook3,
-  glib,
-  libei,
-  libepoxy,
-  libdrm,
-  nv-codec-headers-11,
-  pipewire,
-  systemd,
-  libsecret,
-  libnotify,
-  libopus,
-  libxkbcommon,
-  gdk-pixbuf,
-  freerdp3,
-  fdk_aac,
-  tpm2-tss,
-  fuse3,
-  gnome,
-  polkit,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-remote-desktop";
-  version = "46.4";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-remote-desktop/${lib.versions.major version}/gnome-remote-desktop-${version}.tar.xz";
-    hash = "sha256-KLwH6W2qFJy45NCldN8KLObsbOZHutyGFUzmEoIsxR4=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    python3
-    asciidoc
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    cairo
-    freerdp3
-    fdk_aac
-    tpm2-tss
-    fuse3
-    gdk-pixbuf # For libnotify
-    glib
-    libei
-    libepoxy
-    libdrm
-    nv-codec-headers-11
-    libnotify
-    libopus
-    libsecret
-    libxkbcommon
-    pipewire
-    systemd
-    polkit # For polkit-gobject
-  ];
-
-  mesonFlags = [
-    "-Dconf_dir=/etc/gnome-remote-desktop"
-    "-Dsystemd_user_unit_dir=${placeholder "out"}/lib/systemd/user"
-    "-Dsystemd_system_unit_dir=${placeholder "out"}/lib/systemd/system"
-    "-Dsystemd_sysusers_dir=${placeholder "out"}/lib/sysusers.d"
-    "-Dsystemd_tmpfiles_dir=${placeholder "out"}/lib/tmpfiles.d"
-    "-Dtests=false" # Too deep of a rabbit hole.
-    # TODO: investigate who should be fixed here.
-    "-Dc_args=-I${freerdp3}/include/winpr3"
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-remote-desktop";
-      attrPath = "gnome.gnome-remote-desktop";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-remote-desktop";
-    description = "GNOME Remote Desktop server";
-    mainProgram = "grdctl";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index fdbd7b8e796f..5f31400cd219 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -32,8 +32,6 @@ in
 
   gnome-initial-setup = callPackage ./core/gnome-initial-setup { };
 
-  gnome-remote-desktop = callPackage ./core/gnome-remote-desktop { };
-
   gnome-session = callPackage ./core/gnome-session { };
 
   gnome-session-ctl = callPackage ./core/gnome-session/ctl.nix { };
@@ -176,6 +174,7 @@ in
   gnome-notes = lib.warn "The ‘gnome.gnome-notes’ was moved to top-level. Please use ‘pkgs.gnome-notes’ directly." pkgs.gnome-notes; # Added on 2024-08-11.
   gnome-packagekit = lib.warn "The ‘gnome.gnome-packagekit’ was moved to top-level. Please use ‘pkgs.gnome-packagekit’ directly." pkgs.gnome-packagekit; # Added on 2024-06-22.
   gnome-power-manager = lib.warn "The ‘gnome.gnome-power-manager’ was moved to top-level. Please use ‘pkgs.gnome-power-manager’ directly." pkgs.gnome-power-manager; # Added on 2024-08-11.
+  gnome-remote-desktop = lib.warn "The ‘gnome.gnome-remote-desktop’ was moved to top-level. Please use ‘pkgs.gnome-remote-desktop’ directly." pkgs.gnome-remote-desktop; # Added on 2024-08-11.
   gnome-screenshot = lib.warn "The ‘gnome.gnome-screenshot’ was moved to top-level. Please use ‘pkgs.gnome-screenshot’ directly." pkgs.gnome-screenshot; # Added on 2024-06-22.
   gnome-software = lib.warn "The ‘gnome.gnome-software’ was moved to top-level. Please use ‘pkgs.gnome-software’ directly." pkgs.gnome-software; # Added on 2024-08-11.
   gnome-sound-recorder = lib.warn "The ‘gnome.gnome-sound-recorder’ was moved to top-level. Please use ‘pkgs.gnome-sound-recorder’ directly." pkgs.gnome-sound-recorder; # Added on 2024-08-11.
