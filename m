From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] linux: drop redundant bcachefs option hint
Date: Tue, 09 Jan 2024 15:22:10 +0000
Message-ID: <279852.patch.874c91834c0b@nixpkgs.nixlore.dev>
In-Reply-To: <279852@nixpkgs.nixlore.dev>
References: <279852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279852/commits/874c91834c0be39e7e9dbb366d2a1d309a4f928c
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index ecab205f989a..2aacb88dc87e 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -478,7 +478,6 @@ let
 
       BTRFS_FS_POSIX_ACL = yes;
 
-      # FIXME: Make these by default 'yes' when LTS kernel (default) is at least version 6.7
       BCACHEFS_QUOTA = whenAtLeast "6.7" (option yes);
       BCACHEFS_POSIX_ACL = whenAtLeast "6.7" (option yes);
 
