From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openiscsi: enable strictDeps, structuredAttrs, modernize
Date: Wed, 09 Dec 2026 23:47:04 +0000
Message-ID: <600100.patch.6d3b589613df@nixpkgs.nixlore.dev>
In-Reply-To: <600100@nixpkgs.nixlore.dev>
References: <600100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600100/commits/6d3b589613dff16c140e4a193bab949f968c339d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Substitution is no longer needed:
https://github.com/open-iscsi/open-iscsi/commit/f71c5cff9a96f709b67704f1f09177265174bff1

The package is probably still not 100% reproducible because of InitiatorName.
---
 pkgs/by-name/op/openiscsi/package.nix | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/op/openiscsi/package.nix b/pkgs/by-name/op/openiscsi/package.nix
index 96aefed07884..fc30b13964aa 100644
--- a/pkgs/by-name/op/openiscsi/package.nix
+++ b/pkgs/by-name/op/openiscsi/package.nix
@@ -10,9 +10,11 @@
   open-isns,
   openssl,
   kmod,
+  bashNonInteractive,
   systemd,
   runtimeShell,
   udevCheckHook,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "open-iscsi";
     repo = "open-iscsi";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-omQ1cWVqAoIwKJRUUmGBLDyJy80Pwk3OnHWOrfzdvj8=";
   };
 
@@ -34,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     udevCheckHook
   ];
   buildInputs = [
+    bashNonInteractive
     kmod
     open-isns
     openssl
@@ -41,25 +44,31 @@ stdenv.mkDerivation (finalAttrs: {
     util-linux
   ];
 
+  strictDeps = true;
+
   preConfigure = ''
+    # Build date gets embedded in the manual
+    export KBUILD_BUILD_TIMESTAMP="$(date -u -d @$SOURCE_DATE_EPOCH)"
     patchShebangs .
   '';
 
   prePatch = ''
-    substituteInPlace etc/systemd/iscsi-init.service.template \
-      --replace /usr/bin/sh ${runtimeShell}
     sed -i '/install_dir: db_root/d' meson.build
   '';
 
   mesonFlags = [
-    "-Discsi_sbindir=${placeholder "out"}/sbin"
-    "-Drulesdir=${placeholder "out"}/etc/udev/rules.d"
-    "-Dsystemddir=${placeholder "out"}/lib/systemd"
-    "-Ddbroot=/etc/iscsi"
+    (lib.mesonOption "iscsi_sbindir" "${placeholder "out"}/sbin")
+    (lib.mesonOption "rulesdir" "${placeholder "out"}/etc/udev/rules.d")
+    (lib.mesonOption "systemddir" "${placeholder "out"}/lib/systemd")
+    (lib.mesonOption "dbroot" "/etc/iscsi")
   ];
 
   doInstallCheck = true;
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     description = "High performance, transport independent, multi-platform implementation of RFC3720";
     license = lib.licenses.gpl2Plus;
@@ -69,5 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
       cleverca22
       zaninime
     ];
+    pkgConfigModules = [ "libopeniscsiusr" ];
   };
 })
