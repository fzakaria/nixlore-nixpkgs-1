From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/users-groups: only add lingering activation code when there is a user using it
Date: Sat, 14 Oct 2023 20:27:31 +0000
Message-ID: <261110.patch.6e47c2f59a6e@nixpkgs.nixlore.dev>
In-Reply-To: <261110@nixpkgs.nixlore.dev>
References: <261110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261110/commits/6e47c2f59a6e190f036ed9cdfb2f44a45404813b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 97268a8d83ef..f11de1304805 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -694,13 +694,13 @@ in {
       lingeringUsersFile = builtins.toFile "lingering-users"
         (concatStrings (map (s: "${s}\n")
           (sort (a: b: a < b) lingeringUsers)));  # this sorting is important for `comm` to work correctly
-    in stringAfter [ "users" ] ''
+    in lib.mkIf (lingeringUsers != []) (stringAfter [ "users" ] ''
       if [ -e ${lingerDir} ] ; then
         cd ${lingerDir}
         ls ${lingerDir} | sort | comm -3 -1 ${lingeringUsersFile} - | xargs -r ${pkgs.systemd}/bin/loginctl disable-linger
         ls ${lingerDir} | sort | comm -3 -2 ${lingeringUsersFile} - | xargs -r ${pkgs.systemd}/bin/loginctl  enable-linger
       fi
-    '';
+    '');
 
     # Warn about user accounts with deprecated password hashing schemes
     system.activationScripts.hashes = {
