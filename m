From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fwupd: cleanup
Date: Fri, 14 Feb 2025 13:36:14 +0000
Message-ID: <382047.patch.01848154d520@nixpkgs.nixlore.dev>
In-Reply-To: <382047@nixpkgs.nixlore.dev>
References: <382047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382047/commits/01848154d52032cfe2dd5e0c5b2610cfdc669c77
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fw/fwupd/package.nix | 157 +++++++++++++++++-------------
 1 file changed, 89 insertions(+), 68 deletions(-)

diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
index 280e1dfccc85..e32f777a56fb 100644
--- a/pkgs/by-name/fw/fwupd/package.nix
+++ b/pkgs/by-name/fw/fwupd/package.nix
@@ -1,59 +1,82 @@
 # Updating? Keep $out/etc synchronized with passthru keys
 
 {
-  pkgsBuildBuild,
-  stdenv,
   lib,
+  stdenv,
+
+  # runPythonCommand
+  runCommand,
+  python3,
+
+  # test-firmware
   fetchFromGitHub,
-  gi-docgen,
-  writableTmpDirAsHomeHook,
+  unstableGitUpdater,
+
+  # fwupd
   pkg-config,
-  gobject-introspection,
+  pkgsBuildBuild,
+
+  # propagatedBuildInputs
+  json-glib,
+
+  # nativeBuildInputs
+  ensureNewerSourcesForZipFilesHook,
   gettext,
-  libgudev,
-  libdrm,
-  polkit,
-  libxmlb,
-  gusb,
-  sqlite,
-  libarchive,
-  libredirect,
-  curl,
-  libjcat,
-  elfutils,
-  valgrind,
+  gi-docgen,
+  gobject-introspection,
   meson,
-  mesonEmulatorHook,
-  libuuid,
   ninja,
-  gnutls,
   protobufc,
-  python3,
-  wrapGAppsNoGuiHook,
-  ensureNewerSourcesForZipFilesHook,
-  json-glib,
-  bash-completion,
   shared-mime-info,
   vala,
-  makeFontsConf,
-  freefont_ttf,
+  wrapGAppsNoGuiHook,
+  writableTmpDirAsHomeHook,
+  mesonEmulatorHook,
+
+  # buildInputs
+  bash-completion,
+  curl,
+  elfutils,
+  fwupd-efi,
+  gnutls,
+  gusb,
+  libarchive,
+  libcbor,
+  libdrm,
+  libgudev,
+  libjcat,
+  libmbim,
+  libqmi,
+  libuuid,
+  libxmlb,
+  modemmanager,
   pango,
+  polkit,
+  sqlite,
   tpm2-tss,
+  valgrind,
+  xz, # for liblzma
+  flashrom,
+
+  # mesonFlags
+  hwdata,
+
+  # env
+  makeFontsConf,
+  freefont_ttf,
+
+  # preCheck
+  libredirect,
+
+  # preFixup
   bubblewrap,
   efibootmgr,
-  flashrom,
   tpm2-tools,
-  fwupd-efi,
+
+  # passthru
   nixosTests,
-  runCommand,
-  unstableGitUpdater,
-  modemmanager,
-  libqmi,
-  libmbim,
-  libcbor,
-  xz,
-  hwdata,
   nix-update-script,
+
   enableFlashrom ? false,
   enablePassim ? false,
 }:
@@ -159,6 +182,16 @@ stdenv.mkDerivation (finalAttrs: {
     ./efi-app-path.patch
   ];
 
+  postPatch = ''
+    patchShebangs \
+      contrib/generate-version-script.py \
+      contrib/generate-man.py \
+      po/test-deps
+
+    # in nixos test tries to chmod 0777 $out/share/installed-tests/fwupd/tests/redfish.conf
+    sed -i "s/get_option('tests')/false/" plugins/redfish/meson.build
+  '';
+
   strictDeps = true;
 
   depsBuildBuild = [
@@ -173,16 +206,16 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs =
     [
       ensureNewerSourcesForZipFilesHook # required for firmware zipping
+      gettext
+      gi-docgen
+      gobject-introspection
       meson
       ninja
       pkg-config
-      gettext
-      shared-mime-info
       protobufc # for protoc
-      wrapGAppsNoGuiHook
+      shared-mime-info
       vala
-      gobject-introspection
-      gi-docgen
+      wrapGAppsNoGuiHook
 
       # jcat-tool at buildtime requires a home directory
       writableTmpDirAsHomeHook
@@ -193,29 +226,29 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs =
     [
+      bash-completion
+      curl
+      elfutils
+      fwupd-efi
       gnutls
-      polkit
-      libxmlb
       gusb
-      sqlite
       libarchive
+      libcbor
       libdrm
-      curl
-      elfutils
       libgudev
       libjcat
+      libmbim
+      libqmi
       libuuid
-      bash-completion
+      libxmlb
+      modemmanager
       pango
-      tpm2-tss
-      fwupd-efi
+      polkit
       protobufc
-      modemmanager
-      libmbim
-      libcbor
-      libqmi
-      xz # for liblzma
+      sqlite
+      tpm2-tss
       valgrind
+      xz # for liblzma
     ]
     ++ lib.optionals haveFlashrom [
       flashrom
@@ -279,18 +312,6 @@ stdenv.mkDerivation (finalAttrs: {
     PKG_CONFIG_POLKIT_GOBJECT_1_ACTIONDIR = "/run/current-system/sw/share/polkit-1/actions";
   };
 
-  # Phase hooks
-
-  postPatch = ''
-    patchShebangs \
-      contrib/generate-version-script.py \
-      contrib/generate-man.py \
-      po/test-deps
-
-    # in nixos test tries to chmod 0777 $out/share/installed-tests/fwupd/tests/redfish.conf
-    sed -i "s/get_option('tests')/false/" plugins/redfish/meson.build
-  '';
-
   preCheck = ''
     addToSearchPath XDG_DATA_DIRS "${shared-mime-info}/share"
 
@@ -307,8 +328,8 @@ stdenv.mkDerivation (finalAttrs: {
   preFixup =
     let
       binPath = [
-        efibootmgr
         bubblewrap
+        efibootmgr
         tpm2-tools
       ];
     in
