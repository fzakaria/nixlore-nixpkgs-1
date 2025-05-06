From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] systemd: add toggles for nsresourced and mountfsd
Date: Tue, 06 May 2025 18:56:23 +0000
Message-ID: <404715.patch.227700a843f4@nixpkgs.nixlore.dev>
In-Reply-To: <404715@nixpkgs.nixlore.dev>
References: <404715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404715/commits/227700a843f4b5cc29dce7003c73beeecd6ae4fb
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds enable knobs for nsresourced and mountfsd. These toggles are passed-through, so that they can be consumed by the NixOS module.
---
 pkgs/os-specific/linux/systemd/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index a022426b9f9c..58d53b7a87c9 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -169,6 +169,8 @@
   withUserDb ? true,
   withUtmp ? !stdenv.hostPlatform.isMusl,
   withVmspawn ? true,
+  withNsresourced ? true,
+  withMountfsd ? true,
   # kernel-install shouldn't usually be used on NixOS, but can be useful, e.g. for
   # building disk images for non-NixOS systems. To save users from trying to use it
   # on their live NixOS system, we disable it by default.
@@ -594,6 +596,8 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.mesonBool "hwdb" withHwdb)
       (lib.mesonBool "timedated" withTimedated)
       (lib.mesonBool "timesyncd" withTimesyncd)
+      (lib.mesonBool "nsresourced" withNsresourced)
+      (lib.mesonBool "mountfsd" withMountfsd)
       (lib.mesonBool "userdb" withUserDb)
       (lib.mesonBool "coredump" withCoredump)
       (lib.mesonBool "firstboot" withFirstboot)
@@ -900,6 +904,8 @@ stdenv.mkDerivation (finalAttrs: {
       withNetworkd
       withPortabled
       withTimedated
+      withNsresourced
+      withMountfsd
       withTpm2Tss
       withUtmp
       util-linux
