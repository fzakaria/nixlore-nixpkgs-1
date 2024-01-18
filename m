From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] nixos/bcachefs: use linuxPackages_latest
Date: Thu, 18 Jan 2024 01:05:30 +0000
Message-ID: <281664.patch.566bb906e578@nixpkgs.nixlore.dev>
In-Reply-To: <281664@nixpkgs.nixlore.dev>
References: <281664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281664/commits/566bb906e57806d7c6362e8c30c1b6b8cad504ec
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ef190570b8639a8d96c2e1cd25be117d79d5d5ef)
---
 nixos/modules/tasks/filesystems/bcachefs.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
index f28fd5cde9c1..070cf8516c98 100644
--- a/nixos/modules/tasks/filesystems/bcachefs.nix
+++ b/nixos/modules/tasks/filesystems/bcachefs.nix
@@ -115,11 +115,8 @@ in
       # needed for systemd-remount-fs
       system.fsPackages = [ pkgs.bcachefs-tools ];
 
-      # FIXME: Replace this with `linuxPackages_testing` after NixOS 23.11 is released
-      # FIXME: Replace this with `linuxPackages_latest` when 6.7 is released, remove this line when the LTS version is at least 6.7
       boot.kernelPackages = lib.mkDefault (
-        # FIXME: Remove warning after NixOS 23.11 is released
-        lib.warn "Please upgrade to Linux 6.7-rc1 or later: 'linuxPackages_testing_bcachefs' is deprecated. Use 'boot.kernelPackages = pkgs.linuxPackages_testing;' to silence this warning"
+        lib.warn "Please upgrade to Linux 6.7 or later: 'linuxPackages_testing_bcachefs' is deprecated. Use 'boot.kernelPackages = pkgs.linuxPackages_latest;' to silence this warning"
         pkgs.linuxPackages_testing_bcachefs
       );
 
