From: "MrQubo" <jakub.jakub.nowak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: Fix repl with channels
Date: Tue, 06 Aug 2024 11:42:59 +0000
Message-ID: <332705.patch.a14312cbedf1@nixpkgs.nixlore.dev>
In-Reply-To: <332705@nixpkgs.nixlore.dev>
References: <332705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332705/commits/a14312cbedf13eabd6884cc73668dad7dfe5e251
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 03b2dbfbeb66..5b17b7d1cacb 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -592,7 +592,7 @@ if [ "$action" = repl ]; then
     if [[ -z $buildingAttribute ]]; then
         exec nix repl --file $buildFile $attr "${extraBuildFlags[@]}"
     elif [[ -z $flake ]]; then
-        exec nix repl '<nixpkgs/nixos>' "${extraBuildFlags[@]}"
+        exec nix repl --file '<nixpkgs/nixos>' "${extraBuildFlags[@]}"
     else
         if [[ -n "${lockFlags[0]}" ]]; then
             # nix repl itself does not support locking flags
