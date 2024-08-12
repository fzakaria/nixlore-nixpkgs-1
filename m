From: "Benji Vesterby" <benji@devnw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix: correct an issue with the 'rm' command in restic for new instances
Date: Mon, 12 Aug 2024 18:21:02 +0000
Message-ID: <334200.patch.d62f5eedb22b@nixpkgs.nixlore.dev>
In-Reply-To: <334200@nixpkgs.nixlore.dev>
References: <334200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334200/commits/d62f5eedb22b9186568b5293fc5804c10ed3c1fc
X-GitHub-Login: benjivesterby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index a7c2ef2eacd5..999abe6c219d 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -386,7 +386,7 @@ in
                 ${pkgs.writeScript "backupCleanupCommand" backup.backupCleanupCommand}
               ''}
               ${optionalString doBackup ''
-                rm ${filesFromTmpFile}
+                rm -f ${filesFromTmpFile}
               ''}
             '';
           })
