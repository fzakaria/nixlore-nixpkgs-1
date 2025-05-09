From: "Peter Marshall" <petms@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd-stage-1: follow systemd /run propagation
Date: Fri, 09 May 2025 19:11:48 +0000
Message-ID: <405687.patch.7d36daa76ab7@nixpkgs.nixlore.dev>
In-Reply-To: <405687@nixpkgs.nixlore.dev>
References: <405687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405687/commits/7d36daa76ab7e3ab3262ec0c34f712b3c343efed
X-GitHub-Login: petm5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently bypass systemd's switch-root logic by premounting
/sysroot/run. Make sure to propagate its sub-mounts with the recursive
flag, in accordance with the default switch-root logic.

This is required for creds at /run/credentials to survive the transition
from initrd -> host.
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
