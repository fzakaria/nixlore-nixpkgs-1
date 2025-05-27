From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd-stage-1: Mount /sysroot/run with rbind
Date: Tue, 27 May 2025 19:58:49 +0000
Message-ID: <411514.patch.e4fb1e0c0c06@nixpkgs.nixlore.dev>
In-Reply-To: <411514@nixpkgs.nixlore.dev>
References: <411514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411514/commits/e4fb1e0c0c0646af00ee2fdc83a214cb61378639
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When systemd transitions to stage 2, it will move the API file systems
(/run, /dev/, etc.) into /sysroot recursively, but not for any that
are already mounted. So the fact that we already mounted /run prevents
systemd from recursively moving the other file systems underneath
/run, including /run/credentials (which is where systemd stores the
cmdline credentials). This is why cmdline credentials don't work.

TODO: Realistically, I'd like to do this stuff differently. I don't
like that we have our own /sysroot/run mount unit. I'd like to just
run activation with RootDirectory= and MountAPIVFS= but that has
proved more challenging.
---
 nixos/modules/system/boot/systemd/initrd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index fd081d44cbd8..5f39f29e65bb 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -642,7 +642,7 @@ in
         {
           where = "/sysroot/run";
           what = "/run";
-          options = "bind";
+          options = "rbind";
           unitConfig = {
             # See the comment on the mount unit for /run/etc-metadata
             DefaultDependencies = false;
