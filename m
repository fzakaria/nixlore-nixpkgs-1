From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] systemd-stage-1: multipath
Date: Wed, 25 Oct 2023 19:48:12 +0000
Message-ID: <263417.patch.04ea8d4e61d5@nixpkgs.nixlore.dev>
In-Reply-To: <263417@nixpkgs.nixlore.dev>
References: <263417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263417/commits/04ea8d4e61d57c5a8c34261b53143688af1fb633
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/multipath.nix    | 11 +++++++++++
 nixos/tests/iscsi-multipath-root.nix               |  4 ++++
 pkgs/os-specific/linux/multipath-tools/default.nix |  4 ++++
 3 files changed, 19 insertions(+)

diff --git a/nixos/modules/services/networking/multipath.nix b/nixos/modules/services/networking/multipath.nix
index bd403e109c2a..a987e93c3931 100644
--- a/nixos/modules/services/networking/multipath.nix
+++ b/nixos/modules/services/networking/multipath.nix
@@ -552,5 +552,16 @@ in {
       multipathd -s
       (set -x && sleep 1 && multipath -ll)
     '';
+
+    boot.initrd.systemd = {
+      packages = [ cfg.package ];
+      extraBin.multipath = "${cfg.package}/bin/multipath";
+      extraBin.multipathd = "${cfg.package}/bin/multipathd";
+      storePaths = [ "${cfg.package}/lib/multipath" ];
+      contents."/etc/multipath.conf".source = config.environment.etc."multipath.conf".source;
+      services.multipathd.wantedBy = [ "sysinit.target" ];
+      services.multipathd.after = [ "systemd-modules-load.service" ];
+      sockets.multipathd.wantedBy = [ "sockets.target" ];
+    };
   };
 }
diff --git a/nixos/tests/iscsi-multipath-root.nix b/nixos/tests/iscsi-multipath-root.nix
index 92ae9990c947..edaf9a033771 100644
--- a/nixos/tests/iscsi-multipath-root.nix
+++ b/nixos/tests/iscsi-multipath-root.nix
@@ -82,6 +82,8 @@ import ./make-test-python.nix (
       };
 
       initiatorAuto = { nodes, config, pkgs, ... }: {
+        boot.initrd.systemd.enable = true;
+
         virtualisation.vlans = [ 1 2 ];
 
         services.multipath = {
@@ -119,6 +121,8 @@ import ./make-test-python.nix (
       };
 
       initiatorRootDisk = { config, pkgs, modulesPath, lib, ... }: {
+        boot.initrd.systemd.enable = true;
+
         boot.initrd.network.enable = true;
         boot.loader.grub.enable = false;
 
diff --git a/pkgs/os-specific/linux/multipath-tools/default.nix b/pkgs/os-specific/linux/multipath-tools/default.nix
index 5ec8197451cf..90186e620d6a 100644
--- a/pkgs/os-specific/linux/multipath-tools/default.nix
+++ b/pkgs/os-specific/linux/multipath-tools/default.nix
@@ -63,6 +63,10 @@ stdenv.mkDerivation rec {
     util-linuxMinimal # for libmount
   ];
 
+  # Explicitly link against libgcc_s, to work around the infamous
+  # "libgcc_s.so.1 must be installed for pthread_cancel to work".
+  LDFLAGS = lib.optionalString stdenv.isLinux "-lgcc_s";
+
   makeFlags = [
     "LIB=lib"
     "prefix=$(out)"
