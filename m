From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libguestfs: add the appliance by default
Date: Fri, 05 Jan 2024 16:42:24 +0000
Message-ID: <278954.patch.b607913defc9@nixpkgs.nixlore.dev>
In-Reply-To: <278954@nixpkgs.nixlore.dev>
References: <278954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278954/commits/b607913defc951b50198089356d8086ad634538b
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this removes the package 'libguestfs-with-appliance',
and adds the package 'libguestfsMinimal' without the appliance.

This makes nixpkgs packages use the appliance by default,
which fixes the user experienc of having the "no appliance" error
message in certain cases, for example the 'guestmount' command, and
running 'diffoscope' on disk images.
---
 nixos/doc/manual/release-notes/rl-2405.section.md  |  7 +++++++
 pkgs/development/libraries/libguestfs/default.nix  | 14 +++++---------
 .../tools/virtualization/guestfs-tools/default.nix |  8 ++++----
 pkgs/top-level/aliases.nix                         |  1 +
 pkgs/top-level/all-packages.nix                    |  5 ++---
 5 files changed, 19 insertions(+), 16 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index d238e92271c5..636dfe844f7a 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -45,6 +45,13 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - The `power.ups` module now generates `upsd.conf`, `upsd.users` and `upsmon.conf` automatically from a set of new configuration options. This breaks compatibility with existing `power.ups` setups where these files were created manually. Back up these files before upgrading NixOS.
 
+- The package `libguestfs-with-appliance` was removed.
+  With this update, the `libguestfs` package includes the appliance.
+  Because the appliance can be quite big (~4.0 GB),
+  the package `libguestfsMinimal` without the appliance was added.
+  Beware that some features of the "minimal" package won't work,
+  such as the `guestmount` command.
+
 - `k9s` was updated to v0.30. There have been various breaking changes in the config file format,
   check out the changelog of [v0.29](https://github.com/derailed/k9s/releases/tag/v0.29.0) and
   [v0.30](https://github.com/derailed/k9s/releases/tag/v0.30.0) for details. It is recommended
diff --git a/pkgs/development/libraries/libguestfs/default.nix b/pkgs/development/libraries/libguestfs/default.nix
index 0b2b4278a65a..abf2b8186cd4 100644
--- a/pkgs/development/libraries/libguestfs/default.nix
+++ b/pkgs/development/libraries/libguestfs/default.nix
@@ -35,14 +35,12 @@
 , perlPackages
 , ocamlPackages
 , libtirpc
-, appliance ? null
+, libguestfs-appliance
 , javaSupport ? false
 , jdk
 , zstd
 }:
 
-assert appliance == null || lib.isDerivation appliance;
-
 stdenv.mkDerivation rec {
   pname = "libguestfs";
   version = "1.50.1";
@@ -130,13 +128,13 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  postFixup = lib.optionalString (appliance != null) ''
+  postFixup = lib.optionalString (libguestfs-appliance != null) ''
     mkdir -p $out/{lib,lib64}
-    ln -s ${appliance} $out/lib64/guestfs
-    ln -s ${appliance} $out/lib/guestfs
+    ln -s ${libguestfs-appliance} $out/lib64/guestfs
+    ln -s ${libguestfs-appliance} $out/lib/guestfs
   '';
 
-  doInstallCheck = appliance != null;
+  doInstallCheck = libguestfs-appliance != null;
   installCheckPhase = ''
     runHook preInstallCheck
 
@@ -162,7 +160,5 @@ stdenv.mkDerivation rec {
     homepage = "https://libguestfs.org/";
     maintainers = with maintainers; [ offline ];
     platforms = platforms.linux;
-    # this is to avoid "output size exceeded"
-    hydraPlatforms = if appliance != null then appliance.meta.hydraPlatforms else platforms.linux;
   };
 }
diff --git a/pkgs/tools/virtualization/guestfs-tools/default.nix b/pkgs/tools/virtualization/guestfs-tools/default.nix
index 2b7cfb79d870..e32860a7486e 100644
--- a/pkgs/tools/virtualization/guestfs-tools/default.nix
+++ b/pkgs/tools/virtualization/guestfs-tools/default.nix
@@ -12,7 +12,7 @@
 , gnupg
 , hivex
 , jansson
-, libguestfs-with-appliance
+, libguestfs
 , libosinfo
 , libvirt
 , libxml2
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
     glib
     hivex
     jansson
-    libguestfs-with-appliance
+    libguestfs
     libosinfo
     libvirt
     libxml2
@@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
   '';
 
   makeFlags = [
-    "LIBGUESTFS_PATH=${libguestfs-with-appliance}/lib/guestfs"
+    "LIBGUESTFS_PATH=${libguestfs}/lib/guestfs"
   ];
 
   installFlags = [
@@ -104,7 +104,7 @@ stdenv.mkDerivation rec {
       --prefix PATH : ${lib.makeBinPath [ curl gnupg ]}:$out/bin \
       --suffix VIRT_BUILDER_DIRS : /etc:$out/etc
     wrapProgram $out/bin/virt-win-reg \
-      --prefix PERL5LIB : ${with perlPackages; makeFullPerlPath [ hivex libintl-perl libguestfs-with-appliance ]}
+      --prefix PERL5LIB : ${with perlPackages; makeFullPerlPath [ hivex libintl-perl libguestfs ]}
   '';
 
   meta = with lib; {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 53478e4a968f..9e8fefcc1c3b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -482,6 +482,7 @@ mapAliases ({
   libclc = llvmPackages_latest.libclc; # Added 2023-10-28
   libgme = game-music-emu; # Added 2022-07-20
   libgpgerror = libgpg-error; # Added 2021-09-04
+  libguestfs-with-appliance = throw "'libguestfs-with-appliance' has been renamed to/replaced by 'pkgs.libguestfs'"; # Added 2024-01-05
   libheimdal = heimdal; # Added 2022-11-18
   libintlOrEmpty = throw "'libintlOrEmpty' has been replaced by gettext"; # Converted to throw 2023-09-10
   libixp_hg = libixp;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7a4474b608f..39d3afaea59c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22939,12 +22939,11 @@ with pkgs;
   libguestfs = callPackage ../development/libraries/libguestfs {
     autoreconfHook = buildPackages.autoreconfHook264;
   };
-  libguestfs-with-appliance = libguestfs.override {
-    appliance = libguestfs-appliance;
+  libguestfsMinimal = libguestfs.override {
+    libguestfs-appliance = null;
     autoreconfHook = buildPackages.autoreconfHook264;
   };
 
-
   libhangul = callPackage ../development/libraries/libhangul { };
 
   libharu = callPackage ../development/libraries/libharu { };
