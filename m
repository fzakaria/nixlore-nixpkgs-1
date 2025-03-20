From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sssd: 2.9.5 -> 2.10.2
Date: Thu, 20 Mar 2025 08:45:47 +0000
Message-ID: <391513.patch.d3a6fbd9e0c3@nixpkgs.nixlore.dev>
In-Reply-To: <391513@nixpkgs.nixlore.dev>
References: <391513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391513/commits/d3a6fbd9e0c355015424eeaafbd1b2e81a39b0cf
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sssd/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
index fef42f0b48ab..ea62e3d0f7e3 100644
--- a/pkgs/os-specific/linux/sssd/default.nix
+++ b/pkgs/os-specific/linux/sssd/default.nix
@@ -34,6 +34,7 @@
   keyutils,
   dbus,
   fakeroot,
+  libcap,
   libxslt,
   libxml2,
   libuuid,
@@ -54,6 +55,7 @@
   nix-update-script,
   nixosTests,
   withSudo ? false,
+  ensureNewerSourcesForZipFilesHook,
 }:
 
 let
@@ -61,13 +63,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sssd";
-  version = "2.9.5";
+  version = "2.10.2";
 
   src = fetchFromGitHub {
     owner = "SSSD";
     repo = "sssd";
     tag = finalAttrs.version;
-    hash = "sha256-wr6qFgM5XN3aizYVquj0xF+mVRgrkLWWhA3/gQOK8hQ=";
+    hash = "sha256-S4OJtG4hNQ0G5Qg1eD1pvJ6wihW7m+zB3i5izV3ZkR8=";
   };
 
   postPatch = ''
@@ -93,7 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
         --with-os=fedora
         --with-pid-path=/run
         --with-python3-bindings
+        --without-python2-bindings
         --with-syslog=journald
+        --with-initscript=systemd
+        --with-systemdunitdir=$out/etc/systemd/system
         --without-selinux
         --without-semanage
         --with-xml-catalog-path=''${SGML_CATALOG_FILES%%:*}
@@ -114,6 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     pkg-config
     doxygen
+    ensureNewerSourcesForZipFilesHook
   ];
   buildInputs = [
     augeas
@@ -132,6 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
       p: with p; [
         distutils
         python-ldap
+        setuptools
       ]
     ))
     popt
@@ -148,6 +155,7 @@ stdenv.mkDerivation (finalAttrs: {
     keyutils
     dbus
     fakeroot
+    libcap
     libxslt
     libxml2
     libuuid
