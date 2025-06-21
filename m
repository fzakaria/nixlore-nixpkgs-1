From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wrappers: mount/fuse: replace setuid with capability
Date: Sat, 21 Jun 2025 13:34:08 +0000
Message-ID: <418751.patch.ec07d4d354d8@nixpkgs.nixlore.dev>
In-Reply-To: <418751@nixpkgs.nixlore.dev>
References: <418751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418751/commits/ec07d4d354d8bb7dff87d098937e5766ec578305
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://man7.org/linux/man-pages/man2/mount.2.html ,  CAP_SYS_ADMIN is all that is required for mount.
---
 nixos/modules/security/wrappers/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index 3f861ef7a257..5113b5006553 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -257,19 +257,19 @@ in
 
     security.wrappers =
       let
-        mkSetuidRoot = source: {
-          setuid = true;
+        mkMountCap = source: {
+          capabilities = "cap_net_admin+eip";
           owner = "root";
           group = "root";
           inherit source;
         };
       in
       {
-        # These are mount related wrappers that require the +s permission.
-        fusermount = mkSetuidRoot "${lib.getBin pkgs.fuse}/bin/fusermount";
-        fusermount3 = mkSetuidRoot "${lib.getBin pkgs.fuse3}/bin/fusermount3";
-        mount = mkSetuidRoot "${lib.getBin pkgs.util-linux}/bin/mount";
-        umount = mkSetuidRoot "${lib.getBin pkgs.util-linux}/bin/umount";
+        # These are mount related wrappers that require CAP_SYS_ADMIN.
+        fusermount = mkMountCap "${lib.getBin pkgs.fuse}/bin/fusermount";
+        fusermount3 = mkMountCap "${lib.getBin pkgs.fuse3}/bin/fusermount3";
+        mount = mkMountCap "${lib.getBin pkgs.util-linux}/bin/mount";
+        umount = mkMountCap "${lib.getBin pkgs.util-linux}/bin/umount";
       };
 
     # Make sure our wrapperDir exports to the PATH env variable when
