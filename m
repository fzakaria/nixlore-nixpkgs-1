From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ofono: 2.3 -> 2.14
Date: Wed, 12 Feb 2025 21:34:59 +0000
Message-ID: <381553.patch.e7832b851e76@nixpkgs.nixlore.dev>
In-Reply-To: <381553@nixpkgs.nixlore.dev>
References: <381553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381553/commits/e7832b851e76cef8b8cef4857d9c8d72b9f64658
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e6d5deb88ae200cfa2f36a5d4d3ec07fc8515ff)
---
 pkgs/by-name/of/ofono/package.nix | 59 ++++++++++++++++++++++++-------
 1 file changed, 46 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/of/ofono/package.nix b/pkgs/by-name/of/ofono/package.nix
index 52dc76dafc4f..29b8dc83cb71 100644
--- a/pkgs/by-name/of/ofono/package.nix
+++ b/pkgs/by-name/of/ofono/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   fetchzip,
+  fetchpatch,
+  testers,
   autoreconfHook,
   pkg-config,
   glib,
@@ -10,11 +12,12 @@
   systemd,
   bluez,
   mobile-broadband-provider-info,
+  python3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ofono";
-  version = "2.3";
+  version = "2.14";
 
   outputs = [
     "out"
@@ -22,17 +25,42 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchzip {
-    url = "https://git.kernel.org/pub/scm/network/ofono/ofono.git/snapshot/ofono-${version}.tar.gz";
-    sha256 = "sha256-rX3ngXoW7YISyytpRPLX/lGmQa5LPtFxeA2XdtU1gV0=";
+    url = "https://git.kernel.org/pub/scm/network/ofono/ofono.git/snapshot/ofono-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-7hYGSU8mEu9MfKAA0vR1tm/l46hHQmpZSYfMNkces5c=";
   };
 
   patches = [
+    (fetchpatch {
+      name = "0001-ofono-CVE-2024-7539.patch";
+      url = "https://git.kernel.org/pub/scm/network/ofono/ofono.git/patch/?id=389e2344f86319265fb72ae590b470716e038fdc";
+      hash = "sha256-jaZswtkWa8A9WlmjUxcwWtU2uUX5+g8m2Y/60Lb9C5Q=";
+    })
+
+    (fetchpatch {
+      name = "0002-ofono-CVE-2024-7540-through-7542.patch";
+      url = "https://git.kernel.org/pub/scm/network/ofono/ofono.git/patch/?id=29ff6334b492504ace101be748b256e6953d2c2f";
+      hash = "sha256-3iKG+5AQUVO4alZd3stTpyanwI2IfKbVTzatflMsurY=";
+    })
+
+    (fetchpatch {
+      name = "0003-ofono-Ensure-decode_hex_own_buf-valid-buffer.patch";
+      url = "https://git.kernel.org/pub/scm/network/ofono/ofono.git/patch/?id=1e2a768445aecfa0a0e9c788651a9205cfd3744f";
+      hash = "sha256-MD+LMnVK1JcVU47jQ+X0AHe8c/WqjsFycDroONE9ZLM=";
+    })
+
     ./0001-Search-connectors-in-OFONO_PLUGIN_PATH.patch
   ];
 
+  postPatch = ''
+    patchShebangs tools/provisiontool
+  '';
+
+  strictDeps = true;
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    python3
   ];
 
   buildInputs = [
@@ -45,9 +73,9 @@ stdenv.mkDerivation rec {
   ];
 
   configureFlags = [
-    "--with-dbusconfdir=${placeholder "out"}/share"
-    "--with-systemdunitdir=${placeholder "out"}/lib/systemd/system"
-    "--enable-external-ell"
+    (lib.strings.withFeatureAs true "dbusconfdir" "${placeholder "out"}/share")
+    (lib.strings.withFeatureAs true "systemdunitdir" "${placeholder "out"}/lib/systemd/system")
+    (lib.strings.enableFeature true "external-ell")
     "--sysconfdir=/etc"
   ];
 
@@ -58,15 +86,20 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
   enableParallelChecking = false;
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
-  meta = with lib; {
+  meta = {
     description = "Infrastructure for building mobile telephony (GSM/UMTS) applications";
     homepage = "https://git.kernel.org/pub/scm/network/ofono/ofono.git";
-    changelog = "https://git.kernel.org/pub/scm/network/ofono/ofono.git/plain/ChangeLog?h=${version}";
-    license = licenses.gpl2Only;
+    changelog = "https://git.kernel.org/pub/scm/network/ofono/ofono.git/plain/ChangeLog?h=${finalAttrs.version}";
+    license = lib.licenses.gpl2Only;
     maintainers = [ ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
     mainProgram = "ofonod";
+    pkgConfigModules = [
+      "ofono"
+    ];
   };
-}
+})
