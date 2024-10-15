From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sshfs-fuse: use FUSE-T instead of macFUSE
Date: Tue, 15 Oct 2024 15:01:39 +0000
Message-ID: <348804.patch.b2ae293c142f@nixpkgs.nixlore.dev>
In-Reply-To: <348804@nixpkgs.nixlore.dev>
References: <348804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348804/commits/b2ae293c142f9482147f560adc466b752d77c775
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/sshfs-fuse/common.nix        | 10 +++-------
 pkgs/tools/filesystems/sshfs-fuse/default.nix       | 10 +++++++---
 .../filesystems/sshfs-fuse/support-fuse-t.patch     | 13 +++++++++++++
 3 files changed, 23 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/tools/filesystems/sshfs-fuse/support-fuse-t.patch

diff --git a/pkgs/tools/filesystems/sshfs-fuse/common.nix b/pkgs/tools/filesystems/sshfs-fuse/common.nix
index 3654c77cc4b8..1a53870e3a11 100644
--- a/pkgs/tools/filesystems/sshfs-fuse/common.nix
+++ b/pkgs/tools/filesystems/sshfs-fuse/common.nix
@@ -1,15 +1,12 @@
-{ version, sha256, platforms, patches ? [ ] }:
+{ version, sha256, platforms, patches ? [ ], fuse }:
 
 { lib, stdenv, fetchFromGitHub
 , meson, pkg-config, ninja, docutils, makeWrapper
-, fuse3, macfuse-stubs, glib
-, which, python3Packages
+, glib, which, python3Packages
 , openssh
 }:
 
-let
-  fuse = if stdenv.hostPlatform.isDarwin then macfuse-stubs else fuse3;
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "sshfs-fuse";
   inherit version;
 
@@ -53,7 +50,6 @@ in stdenv.mkDerivation rec {
   meta = with lib; {
     inherit platforms;
     description = "FUSE-based filesystem that allows remote filesystems to be mounted over SSH";
-    longDescription = macfuse-stubs.warning;
     homepage = "https://github.com/libfuse/sshfs";
     license = licenses.gpl2Plus;
     mainProgram = "sshfs";
diff --git a/pkgs/tools/filesystems/sshfs-fuse/default.nix b/pkgs/tools/filesystems/sshfs-fuse/default.nix
index bc836ac3abad..a92ba17cd094 100644
--- a/pkgs/tools/filesystems/sshfs-fuse/default.nix
+++ b/pkgs/tools/filesystems/sshfs-fuse/default.nix
@@ -1,12 +1,13 @@
-{ lib, stdenv, callPackage, fetchpatch }:
+{ lib, stdenv, callPackage, fuse-t, fetchpatch, fuse3 }:
 
 let mkSSHFS = args: callPackage (import ./common.nix args) { };
 in if stdenv.hostPlatform.isDarwin then
   mkSSHFS {
-    version = "2.10"; # macFUSE isn't yet compatible with libfuse 3.x
+    version = "2.10"; # FUSE-T isn't yet compatible with libfuse 3.x
     sha256 = "1dmw4kx6vyawcywiv8drrajnam0m29mxfswcp4209qafzx3mjlp1";
+    fuse = fuse-t;
     patches = [
-      # remove reference to fuse_darwin.h which doens't exist on recent macFUSE
+      # remove reference to fuse_darwin.h which doesn't exist on newer macFUSE or FUSE-T
       ./fix-fuse-darwin-h.patch
 
       # From https://github.com/libfuse/sshfs/pull/185:
@@ -17,6 +18,8 @@ in if stdenv.hostPlatform.isDarwin then
         url = "https://github.com/libfuse/sshfs/commit/667cf34622e2e873db776791df275c7a582d6295.patch";
         sha256 = "0d65lawd2g2aisk1rw2vl65dgxywf4vqgv765n9zj9zysyya8a54";
       })
+
+      ./support-fuse-t.patch
     ];
     platforms = lib.platforms.darwin;
   }
@@ -24,5 +27,6 @@ else
   mkSSHFS {
     version = "3.7.3";
     sha256 = "0s2hilqixjmv4y8n67zaq374sgnbscp95lgz5ignp69g3p1vmhwz";
+    fuse = fuse3;
     platforms = lib.platforms.linux;
   }
diff --git a/pkgs/tools/filesystems/sshfs-fuse/support-fuse-t.patch b/pkgs/tools/filesystems/sshfs-fuse/support-fuse-t.patch
new file mode 100644
index 000000000000..78ec011e5554
--- /dev/null
+++ b/pkgs/tools/filesystems/sshfs-fuse/support-fuse-t.patch
@@ -0,0 +1,13 @@
+diff --git a/meson.build b/meson.build
+index 5bbba54..736e3e2 100644
+--- a/meson.build
++++ b/meson.build
+@@ -45,7 +45,7 @@ configure_file(input: 'sshfs.1.in',
+ configure_file(output: 'config.h',
+                configuration : cfg)
+ 
+-sshfs_deps = [ dependency('fuse', version: '>= 2.3'),
++sshfs_deps = [ dependency('fuse-t'),
+                dependency('glib-2.0'),
+                dependency('gthread-2.0') ]
+ 
