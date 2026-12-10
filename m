From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libmbim: enable structuredAttrs, modernize
Date: Thu, 10 Dec 2026 11:57:26 +0000
Message-ID: <600308.patch.a94966c67e9d@nixpkgs.nixlore.dev>
In-Reply-To: <600308@nixpkgs.nixlore.dev>
References: <600308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600308/commits/a94966c67e9dbd48d066b14bcab6e408294c434b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmbim/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmbim/package.nix b/pkgs/by-name/li/libmbim/package.nix
index 9a61356c8463..2df106944486 100644
--- a/pkgs/by-name/li/libmbim/package.nix
+++ b/pkgs/by-name/li/libmbim/package.nix
@@ -16,6 +16,7 @@
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
   withDocs ? stdenv.hostPlatform == stdenv.buildPlatform,
   gobject-introspection,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -32,12 +33,12 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "gitlab.freedesktop.org";
     owner = "mobile-broadband";
     repo = "libmbim";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-NhSjW1ZK4XFv7L/IaoTjN5ojwjTDQa178k73zoaneuE=";
   };
 
   mesonFlags = [
-    "-Dudevdir=${placeholder "out"}/lib/udev"
+    (lib.mesonOption "udevdir" "${placeholder "out"}/lib/udev")
     (lib.mesonBool "introspection" withIntrospection)
     (lib.mesonBool "man" withDocs)
   ];
@@ -70,6 +71,10 @@ stdenv.mkDerivation (finalAttrs: {
       build-aux/mbim-codegen/mbim-codegen
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.freedesktop.org/wiki/Software/libmbim/";
     description = "Library for talking to WWAN modems and devices which speak the Mobile Interface Broadband Model (MBIM) protocol";
@@ -77,5 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
     teams = [ lib.teams.freedesktop ];
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Plus;
+    pkgConfigModules = [ "mbim-glib" ];
   };
 })
