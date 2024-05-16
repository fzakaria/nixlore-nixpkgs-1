From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: Set scrub default IOSchedulingClass to idle
Date: Thu, 16 May 2024 12:51:08 +0000
Message-ID: <312193.patch.0274fc221216@nixpkgs.nixlore.dev>
In-Reply-To: <312193@nixpkgs.nixlore.dev>
References: <312193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312193/commits/0274fc2212161c451b9c03fcbc2e1dbb3ace779c
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index b75817a011cb..5825e39d1f7a 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -869,6 +869,7 @@ in
         after = [ "zfs-import.target" ];
         serviceConfig = {
           Type = "simple";
+          IOSchedulingClass = "idle";
         };
         script = ''
           ${cfgZfs.package}/bin/zpool scrub -w ${
