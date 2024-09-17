From: "name_snrl" <Demogorgon-74@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos-rebuild: make sure nix will not build for `edit`
Date: Tue, 17 Sep 2024 17:56:11 +0000
Message-ID: <342596.patch.de3b6c76b1f2@nixpkgs.nixlore.dev>
In-Reply-To: <342596@nixpkgs.nixlore.dev>
References: <342596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342596/commits/de3b6c76b1f2fe61ce376f013532197e7236f2b0
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment `edit` really doesn't rebuild nix, but that's because of
the order in which the commands are executed. This doesn't seem like a
reliable solution, so I defined it in a more explicit way
---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 66aef9a1467e..7c37d22274fa 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -54,7 +54,9 @@ while [ "$#" -gt 0 ]; do
         ;;
       switch|boot|test|build|edit|repl|dry-build|dry-run|dry-activate|build-vm|build-vm-with-bootloader|list-generations)
         if [ "$i" = dry-run ]; then i=dry-build; fi
-        if [ "$i" = list-generations ]; then
+        # add your command here, if its result does not depend on the nix
+        # version, see `--no-build-nix` option
+        if [[ "$i" = list-generations || "$i" = edit ]]; then
             buildNix=
             fast=1
         fi
