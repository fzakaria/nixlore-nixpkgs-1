From: "Andy3153" <andy3153@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filesystems: fix values with spaces or tabs in their name
Date: Fri, 23 Aug 2024 16:41:59 +0000
Message-ID: <336817.patch.8950469b9a9b@nixpkgs.nixlore.dev>
In-Reply-To: <336817@nixpkgs.nixlore.dev>
References: <336817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336817/commits/8950469b9a9bd695306c290b3dd6ba898ab641dd
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index cd0ba98ef968..b528e2fd2f1e 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -186,7 +186,7 @@ let
       isBindMount = fs: builtins.elem "bind" fs.options;
       skipCheck = fs: fs.noCheck || fs.device == "none" || builtins.elem fs.fsType fsToSkipCheck || isBindMount fs;
       # https://wiki.archlinux.org/index.php/fstab#Filepath_spaces
-      escape = string: builtins.replaceStrings [ " " "\t" ] [ "\\040" "\\011" ] string;
+      escape = string: builtins.replaceStrings [ " " "\t" ] [ "\\x20" "\\x9" ] string;
     in fstabFileSystems: { }: concatMapStrings (fs:
       (if fs.device != null then escape fs.device
          else if fs.label != null then "/dev/disk/by-label/${escape fs.label}"
