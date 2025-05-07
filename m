From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/systemd: enable {nsresourced,mountfsd}
Date: Wed, 07 May 2025 07:42:11 +0000
Message-ID: <404864.patch.2944a5b2ae12@nixpkgs.nixlore.dev>
In-Reply-To: <404864@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864/commits/2944a5b2ae12260b30b48a6b872530cace8bab5e
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This conditionally enables the nsresourced and mountfsd services, which are used to enable rootless systemd-nspawn containers.
---
 nixos/modules/system/boot/systemd.nix      | 8 ++++++++
 pkgs/os-specific/linux/systemd/default.nix | 7 +++++++
 pkgs/top-level/all-packages.nix            | 2 ++
 3 files changed, 17 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 26ee1c46caf4..a60dac8474eb 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -205,6 +205,14 @@ let
     "dbus-org.freedesktop.portable1.service"
     "systemd-portabled.service"
   ]
+  ++ optionals cfg.package.withNsresourced [
+    "systemd-nsresourced.service"
+    "systemd-nsresourced.socket"
+  ]
+  ++ optionals cfg.package.withMountfsd [
+    "systemd-mountfsd.service"
+    "systemd-mountfsd.socket"
+  ]
   ++ [
     "systemd-exit.service"
     "systemd-update-done.service"
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 5d60e6ca7b92..a55786ffa982 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -165,6 +165,8 @@
   withUserDb ? true,
   withUtmp ? !stdenv.hostPlatform.isMusl,
   withVmspawn ? true,
+  withNsresourced ? true,
+  withMountfsd ? true,
   # kernel-install shouldn't usually be used on NixOS, but can be useful, e.g. for
   # building disk images for non-NixOS systems. To save users from trying to use it
   # on their live NixOS system, we disable it by default.
@@ -196,6 +198,7 @@ assert withImportd -> (withGcrypt || withOpenSSL);
 assert withUkify -> (withEfi && withBootloader);
 assert withRepart -> withCryptsetup;
 assert withBootloader -> withEfi;
+assert withNsresourced -> withLibBPF;
 
 let
   wantCurl = withRemote || withImportd;
@@ -603,6 +606,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "hwdb" withHwdb)
     (lib.mesonBool "timedated" withTimedated)
     (lib.mesonBool "timesyncd" withTimesyncd)
+    (lib.mesonBool "nsresourced" withNsresourced)
+    (lib.mesonBool "mountfsd" withMountfsd)
     (lib.mesonBool "userdb" withUserDb)
     (lib.mesonBool "coredump" withCoredump)
     (lib.mesonBool "firstboot" withFirstboot)
@@ -941,6 +946,8 @@ stdenv.mkDerivation (finalAttrs: {
       withPortabled
       withSysupdate
       withTimedated
+      withNsresourced
+      withMountfsd
       withTpm2Tss
       withUtmp
       util-linux
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 954e4bac1117..6906eeba18fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10752,6 +10752,8 @@ with pkgs;
     withVmspawn = false;
     withQrencode = false;
     withLibarchive = false;
+    withNsresourced = false;
+    withMountfsd = false;
   };
   systemdLibs = systemdMinimal.override {
     pname = "systemd-minimal-libs";
