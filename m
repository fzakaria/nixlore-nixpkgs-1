From: "illode" <illode@illode.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/zfs: remove mention of using GUIDs from zfs extraPools options as they cause a boot hang
Date: Sat, 27 Jul 2024 00:48:51 +0000
Message-ID: <330302.patch.408f02775107@nixpkgs.nixlore.dev>
In-Reply-To: <330302@nixpkgs.nixlore.dev>
References: <330302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330302/commits/408f02775107697b6caba6bc605e3eed7b7ce656
X-GitHub-Login: illode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 4d69df52e856..066a24512c0f 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -224,7 +224,7 @@ in
         default = [];
         example = [ "encrypted_data" ];
         description = ''
-          Name or GUID of extra ZFS pools that you wish to import during boot stage 1.
+          Name of extra ZFS pools that you wish to import during boot stage 1.
 
           Most setups should use {option}`boot.zfs.extraPools` to import extra pools during
           stage 2 instead. The root pool(s) do not need to be listed here, as they are
@@ -272,7 +272,7 @@ in
         default = [];
         example = [ "tank" "data" ];
         description = ''
-          Name or GUID of extra ZFS pools that you wish to import during boot.
+          Name of extra ZFS pools that you wish to import during boot.
 
           Usually this is not necessary. Instead, you should set the mountpoint property
           of ZFS filesystems to `legacy` and add the ZFS filesystems to
