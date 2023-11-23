From: "Finn Behrens" <me@kloenk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: fix bcachefs filesystem with symlinks
Date: Thu, 23 Nov 2023 07:16:14 +0000
Message-ID: <269388.patch.5bac8a4b4863@nixpkgs.nixlore.dev>
In-Reply-To: <269388@nixpkgs.nixlore.dev>
References: <269388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269388/commits/5bac8a4b4863bf8e21e6ecf43d7f97b481fd36c0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6d461357c1350109aa5ce93ec31ef3e27f953980)
---
 nixos/modules/tasks/filesystems/bcachefs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
index d144ce62dc27..1a1bbf8f6a81 100644
--- a/nixos/modules/tasks/filesystems/bcachefs.nix
+++ b/nixos/modules/tasks/filesystems/bcachefs.nix
@@ -20,6 +20,7 @@ let
         printf "waiting for device to appear $path"
         for try in $(seq 10); do
           if [ -e $path ]; then
+              target=$(readlink -f $path)
               success=true
               break
           else
