From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] nixos-rebuild: Make edit action with --file work
Date: Tue, 16 Jul 2024 20:50:26 +0000
Message-ID: <327740.patch.53bd0ead03f2@nixpkgs.nixlore.dev>
In-Reply-To: <327740@nixpkgs.nixlore.dev>
References: <327740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327740/commits/53bd0ead03f233bc151124e5d31f92ffcff31eec
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opens the file that would be built from
---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index f53d7e9b450e..03b39610ca6a 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -479,8 +479,7 @@ fi
 # Find configuration.nix and open editor instead of building.
 if [ "$action" = edit ]; then
     if [[ -n $buildingFile ]]; then
-        log "error: '--file' and '--attr' are not supported with 'edit'"
-        exit 1
+        runCmd exec ${EDITOR:-nano} "$buildFile"
     elif [[ -z $flake ]]; then
         NIXOS_CONFIG=${NIXOS_CONFIG:-$(runCmd nix-instantiate --find-file nixos-config)}
         if [[ -d $NIXOS_CONFIG ]]; then
