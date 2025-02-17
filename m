From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/4]_libsecret:_0.21.4_=E2=86=92_0.21.6?=
Date: Mon, 17 Feb 2025 08:26:27 +0000
Message-ID: <382775.patch.d200e09e30a7@nixpkgs.nixlore.dev>
In-Reply-To: <382775@nixpkgs.nixlore.dev>
References: <382775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382775/commits/d200e09e30a714bb2973248426ed1da75904cc77
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libsecret/-/compare/0.21.4...0.21.6
(cherry picked from commit c2df62d50e280933c9fbc88528a078e3baebfe7f)
---
 pkgs/by-name/li/libsecret/package.nix | 27 +++++++++++----------------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/li/libsecret/package.nix b/pkgs/by-name/li/libsecret/package.nix
index d0792d0b5b94..e9af2a5ed2ef 100644
--- a/pkgs/by-name/li/libsecret/package.nix
+++ b/pkgs/by-name/li/libsecret/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchurl,
-  fetchpatch2,
   glib,
   meson,
   ninja,
@@ -28,7 +27,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libsecret";
-  version = "0.21.4";
+  version = "0.21.6";
 
   outputs = [
     "out"
@@ -36,18 +35,10 @@ stdenv.mkDerivation rec {
   ] ++ lib.optional withIntrospection "devdoc";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-Fj0I14O+bUq5qXnOtaT+y8HZZg08NBaMWBMBzVORKyA=";
+    url = "mirror://gnome/sources/libsecret/${lib.versions.majorMinor version}/libsecret-${version}.tar.xz";
+    hash = "sha256-dHuMF1vhCMiA0637nDU36mblIOStLcz13OWAA67soJA=";
   };
 
-  patches = [
-    # https://gitlab.gnome.org/GNOME/libsecret/-/merge_requests/141
-    (fetchpatch2 {
-      url = "https://gitlab.gnome.org/GNOME/libsecret/-/commit/208989323211c756dff690115e5cbde5ef7491ce.patch";
-      hash = "sha256-DtRbqyyoMttEYf6B16m9O72Yjurv6rpbnqH7AlrAU4k=";
-    })
-  ];
-
   depsBuildBuild = [
     pkg-config
   ];
@@ -89,6 +80,7 @@ stdenv.mkDerivation rec {
   mesonFlags = [
     (lib.mesonBool "introspection" withIntrospection)
     (lib.mesonBool "gtk_doc" withIntrospection)
+    (lib.mesonOption "bashcompdir" "share/bash-completion/completions")
   ];
 
   doCheck = stdenv.hostPlatform.isLinux && withIntrospection;
@@ -96,6 +88,11 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs ./tool/test-*.sh
+
+    # dbus-run-session defaults to FHS path
+    substituteInPlace meson.build --replace-fail \
+      "exe_wrapper: dbus_run_session," \
+      "exe_wrapper: [dbus_run_session, '--config-file=${dbus}/share/dbus-1/session.conf'],"
   '';
 
   preCheck = ''
@@ -111,9 +108,7 @@ stdenv.mkDerivation rec {
   checkPhase = ''
     runHook preCheck
 
-    dbus-run-session \
-      --config-file=${dbus}/share/dbus-1/session.conf \
-      meson test --print-errorlogs --timeout-multiplier 0
+    meson test --print-errorlogs --timeout-multiplier 0
 
     runHook postCheck
   '';
@@ -130,7 +125,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "libsecret";
       # Does not seem to use the odd-unstable policy: https://gitlab.gnome.org/GNOME/libsecret/issues/30
       versionPolicy = "none";
     };
