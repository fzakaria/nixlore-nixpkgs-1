From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] containerd: add override for btrfs support
Date: Sun, 17 Nov 2024 01:59:19 +0000
Message-ID: <356618.patch.5fe62be1168b@nixpkgs.nixlore.dev>
In-Reply-To: <356618@nixpkgs.nixlore.dev>
References: <356618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356618/commits/5fe62be1168b9f885dd192fdb0e6dc68704bdb73
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having an explicit attribute to override for btrfs support is much more
user friendly
---
 pkgs/by-name/co/containerd/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/containerd/package.nix b/pkgs/by-name/co/containerd/package.nix
index e508cdedaecc..a1e387aa94c7 100644
--- a/pkgs/by-name/co/containerd/package.nix
+++ b/pkgs/by-name/co/containerd/package.nix
@@ -8,6 +8,7 @@
   nix-update-script,
   nixosTests,
   util-linux,
+  btrfsSupport ? btrfs-progs != null,
 }:
 
 buildGoModule rec {
@@ -32,9 +33,9 @@ buildGoModule rec {
     util-linux
   ];
 
-  buildInputs = [ btrfs-progs ];
+  buildInputs = lib.optional btrfsSupport btrfs-progs;
 
-  tags = lib.optionals (btrfs-progs == null) [ "no_btrfs" ];
+  tags = lib.optional (!btrfsSupport) "no_btrfs";
 
   makeFlags = [
     "PREFIX=${placeholder "out"}"
