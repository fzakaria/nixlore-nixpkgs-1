From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/incus: condition nvidia support, ensuring nvidia_uvm module is enabled
Date: Fri, 31 Jan 2025 20:55:49 +0000
Message-ID: <378352.patch.0619ac75c27d@nixpkgs.nixlore.dev>
In-Reply-To: <378352@nixpkgs.nixlore.dev>
References: <378352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378352/commits/0619ac75c27dcda2fa19f48623e2a402b8a8acba
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/incus.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index 065cd1213b9a..003d7dd9f702 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -9,6 +9,8 @@ let
   cfg = config.virtualisation.incus;
   preseedFormat = pkgs.formats.yaml { };
 
+  nvidiaEnabled = (lib.elem "nvidia" config.services.xserver.videoDrivers);
+
   serverBinPath = ''/run/wrappers/bin:${pkgs.qemu_kvm}/libexec:${
     lib.makeBinPath (
       with pkgs;
@@ -26,6 +28,7 @@ let
         e2fsprogs
         findutils
         getent
+        gawk
         gnugrep
         gnused
         gnutar
@@ -35,7 +38,6 @@ let
         iptables
         iw
         kmod
-        libnvidia-container
         libxfs
         lvm2
         lxcfs
@@ -73,6 +75,9 @@ let
         config.boot.zfs.package
         "${config.boot.zfs.package}/lib/udev"
       ]
+      ++ lib.optionals nvidiaEnabled [
+        libnvidia-container
+      ]
     )
   }'';
 
@@ -309,7 +314,7 @@ in
       "xt_CHECKSUM"
       "xt_MASQUERADE"
       "vhost_vsock"
-    ] ++ lib.optionals (!config.networking.nftables.enable) [ "iptable_mangle" ];
+    ] ++ lib.optionals nvidiaEnabled [ "nvidia_uvm" ];
 
     environment.systemPackages = [
       cfg.clientPackage
