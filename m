From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/bcachefs: no longer default to the latest kernel
Date: Tue, 03 Dec 2024 14:02:06 +0000
Message-ID: <361461.patch.925254918eb2@nixpkgs.nixlore.dev>
In-Reply-To: <361461@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461/commits/925254918eb2e2b6c36478fbacb7f3fb449b9704
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linuxPackages is bumped to 6.12 in #370410
---
 nixos/modules/tasks/filesystems/bcachefs.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
index d7e83464391c..dde4f3af5a4e 100644
--- a/nixos/modules/tasks/filesystems/bcachefs.nix
+++ b/nixos/modules/tasks/filesystems/bcachefs.nix
@@ -136,8 +136,6 @@ in
       inherit assertions;
       # needed for systemd-remount-fs
       system.fsPackages = [ pkgs.bcachefs-tools ];
-      # FIXME: Remove this line when the LTS (default) kernel is at least version 6.7
-      boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
       services.udev.packages = [ pkgs.bcachefs-tools ];
 
       systemd = {
