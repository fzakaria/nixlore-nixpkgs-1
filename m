From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] kernel/common-config: add note on when to remove conditional and make default yes for bcachefs
Date: Tue, 09 Jan 2024 15:22:05 +0000
Message-ID: <279852.patch.37615c68b436@nixpkgs.nixlore.dev>
In-Reply-To: <279852@nixpkgs.nixlore.dev>
References: <279852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279852/commits/37615c68b436106e27ea6f91242c39ec0f8d0082
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 2aacb88dc87e..ecab205f989a 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -478,6 +478,7 @@ let
 
       BTRFS_FS_POSIX_ACL = yes;
 
+      # FIXME: Make these by default 'yes' when LTS kernel (default) is at least version 6.7
       BCACHEFS_QUOTA = whenAtLeast "6.7" (option yes);
       BCACHEFS_POSIX_ACL = whenAtLeast "6.7" (option yes);
 
