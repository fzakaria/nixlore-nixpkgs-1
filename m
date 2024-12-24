From: "Avimitin" <dev@avimit.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-initrd: fix activation for other distro
Date: Tue, 24 Dec 2024 12:35:54 +0000
Message-ID: <367900.patch.e4f32b234702@nixpkgs.nixlore.dev>
In-Reply-To: <367900@nixpkgs.nixlore.dev>
References: <367900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367900/commits/e4f32b234702a82b1f297d9229bd82797635b8c7
X-GitHub-Login: Avimitin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some use cases that utilize the NixOS initrd to boot other
distro. And for those distro, there is no prepare-root util in closure
path and their init path might be a symlink to `/usr/lib/systemd`. So
the chroot command and realpath command will all fail in these cases.

This commit add new option `externalInit` to control whether the
`initrd-nixos-actionvation` should run or not.

Signed-off-by: Avimitin <dev@avimit.in>
---
 nixos/modules/system/boot/systemd/initrd.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 4a38e7ed1db6..ead2251877fd 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -233,6 +233,16 @@ in
       default = { };
     };
 
+    externalInit = mkOption {
+      description = ''
+        When the `externalInit` option is set to `true`, the initrd will not
+        use NixOS utilities to boot the system. This enables users to utilize
+        init in other rootfs.
+      '';
+      type = types.bool;
+      default = false;
+    };
+
     suppressedStorePaths = mkOption {
       description = ''
         Store paths specified in the storePaths option that
@@ -658,7 +668,7 @@ in
         }
       ];
 
-      services.initrd-nixos-activation = {
+      services.initrd-nixos-activation = lib.optionalAttr (!cfg.externalInit) {
         after = [ "initrd-switch-root.target" ];
         requiredBy = [ "initrd-switch-root.service" ];
         before = [ "initrd-switch-root.service" ];
