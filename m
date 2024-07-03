From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnome.gnome-remote-desktop: re-enable tests
Date: Wed, 03 Jul 2024 15:09:36 +0000
Message-ID: <324361.patch.e1e46e8439e4@nixpkgs.nixlore.dev>
In-Reply-To: <324361@nixpkgs.nixlore.dev>
References: <324361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324361/commits/e1e46e8439e4d8fb3dfded6a5d5257c2f0428f32
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This partially reverts commits
efb08d9060b804c4d8525c42be2b960a53354a0a/1de0e97b3721f5361c738d13308123e02f563515.

Co-Authored-By: Jan Tojnar <jtojnar@gmail.com>
---
 .../gn/gnome-remote-desktop/package.nix       | 31 +++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-remote-desktop/package.nix b/pkgs/by-name/gn/gnome-remote-desktop/package.nix
index ce35f48917fa..fe6a984d6b92 100644
--- a/pkgs/by-name/gn/gnome-remote-desktop/package.nix
+++ b/pkgs/by-name/gn/gnome-remote-desktop/package.nix
@@ -1,6 +1,7 @@
 {
   asciidoc,
   cairo,
+  dbus,
   fdk_aac,
   fetchurl,
   freerdp3,
@@ -12,13 +13,17 @@
   libdrm,
   libei,
   libepoxy,
+  libgudev,
   libnotify,
   libopus,
   libsecret,
   libxkbcommon,
+  mesa,
   meson,
+  mutter,
   ninja,
   nv-codec-headers-11,
+  openssl,
   pipewire,
   pkg-config,
   polkit,
@@ -26,6 +31,7 @@
   stdenv,
   systemd,
   tpm2-tss,
+  wireplumber,
   wrapGAppsHook3,
 }:
 
@@ -38,6 +44,17 @@ stdenv.mkDerivation rec {
     hash = "sha256-iqVXdXV7KZ3r5Bfhaebij+y/GM5hHtF2+g1lCrU0R3Y=";
   };
 
+  postPatch = ''
+    patchShebangs \
+      tests/prepare-test-environment.sh \
+      tests/run-vnc-tests.py
+
+    substituteInPlace tests/prepare-test-environment.sh \
+      --replace-fail \
+        dbus_run_session=\$\{DBUS_RUN_SESSION_BIN:-dbus-run-session\} \
+        'dbus_run_session="dbus-run-session --config-file=${dbus}/share/dbus-1/session.conf"'
+  '';
+
   nativeBuildInputs = [
     asciidoc
     meson
@@ -66,7 +83,7 @@ stdenv.mkDerivation rec {
     polkit # For polkit-gobject
     systemd
     tpm2-tss
-  ];
+  ] ++ lib.optional doCheck checkInputs;
 
   mesonFlags = [
     "-Dconf_dir=/etc/gnome-remote-desktop"
@@ -74,11 +91,21 @@ stdenv.mkDerivation rec {
     "-Dsystemd_system_unit_dir=${placeholder "out"}/lib/systemd/system"
     "-Dsystemd_sysusers_dir=${placeholder "out"}/lib/sysusers.d"
     "-Dsystemd_tmpfiles_dir=${placeholder "out"}/lib/tmpfiles.d"
-    "-Dtests=false" # Too deep of a rabbit hole.
     # TODO: investigate who should be fixed here.
     "-Dc_args=-I${freerdp3}/include/winpr3"
   ];
 
+  doCheck = true;
+
+  checkInputs = [
+    dbus # for dbus-run-session
+    libgudev
+    mesa # for gbm
+    mutter
+    openssl
+    wireplumber
+  ];
+
   passthru = {
     updateScript = gnome.updateScript { packageName = "gnome-remote-desktop"; };
   };
