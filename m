From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: pkgs.zfs -> config.boot.zfs.package
Date: Wed, 23 Apr 2025 04:05:30 +0000
Message-ID: <401016.patch.7b695c5ddc73@nixpkgs.nixlore.dev>
In-Reply-To: <401016@nixpkgs.nixlore.dev>
References: <401016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401016/commits/7b695c5ddc73b901398f9b385c6d3360360e7ddd
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In most cases this should not matter much as the ZFS userland tools
should generally be compatible across Kernel versions, but previously to
this we had a mix of references to *both* `pkgs.zfs` &
`config.boot.zfs.package`  in NixOS modules, so we should probably
mostly have just one. Further, upstream has had at [least one recent
issue][1] where userland tools broke backwards compatibility. This may
also reduce the closure size for users who have selected a non-default
`config.boot.zfs.package`.

[1]: https://github.com/openzfs/zfs/pull/17137
---
 nixos/modules/services/monitoring/cadvisor.nix | 2 +-
 nixos/modules/system/boot/loader/grub/grub.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/cadvisor.nix b/nixos/modules/services/monitoring/cadvisor.nix
index c376fad895fe..25a1d9d138ed 100644
--- a/nixos/modules/services/monitoring/cadvisor.nix
+++ b/nixos/modules/services/monitoring/cadvisor.nix
@@ -119,7 +119,7 @@ in
           "influxdb.service"
         ];
 
-        path = lib.optionals config.boot.zfs.enabled [ pkgs.zfs ];
+        path = lib.optionals config.boot.zfs.enabled [ config.boot.zfs.package ];
 
         postStart = lib.mkBefore ''
           until ${pkgs.curl.bin}/bin/curl -s -o /dev/null 'http://${cfg.listenAddress}:${toString cfg.port}/containers/'; do
diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index c18d5431bd8a..27a3d85ab2d6 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -691,8 +691,8 @@ in
       zfsPackage = mkOption {
         type = types.package;
         internal = true;
-        default = pkgs.zfs;
-        defaultText = literalExpression "pkgs.zfs";
+        default = config.boot.zfs.package;
+        defaultText = literalExpression "config.boot.zfs.package";
         description = ''
           Which ZFS package to use if `config.boot.loader.grub.zfsSupport` is true.
         '';
