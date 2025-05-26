From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etc-overlay: restore default permissions for the metadata mount
Date: Mon, 26 May 2025 08:53:31 +0000
Message-ID: <411060.patch.c512e2680a74@nixpkgs.nixlore.dev>
In-Reply-To: <411060@nixpkgs.nixlore.dev>
References: <411060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411060/commits/c512e2680a74eb6a721a511d4612e8b3f99476e0
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with ssh not coming up seems to be no longer present.
---
 nixos/modules/system/etc/etc-activation.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
index 355e9695d8b9..565c741a0c0f 100644
--- a/nixos/modules/system/etc/etc-activation.nix
+++ b/nixos/modules/system/etc/etc-activation.nix
@@ -54,14 +54,6 @@
             type = "erofs";
             options = "loop,ro,nodev,nosuid";
             unitConfig = {
-              # Since this unit depends on the nix store being mounted, it cannot
-              # be a dependency of local-fs.target, because if it did, we'd have
-              # local-fs.target ordered after the nix store mount which would cause
-              # things like network.target to only become active after the nix store
-              # has been mounted.
-              # This breaks for instance setups where sshd needs to be up before
-              # any encrypted disks can be mounted.
-              DefaultDependencies = false;
               RequiresMountsFor = [
                 "/sysroot/nix/store"
               ];
