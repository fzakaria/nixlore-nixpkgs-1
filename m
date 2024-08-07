From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vaultwarden: fix eval
Date: Wed, 07 Aug 2024 06:42:21 +0000
Message-ID: <332919.patch.2cd35e2b4591@nixpkgs.nixlore.dev>
In-Reply-To: <332919@nixpkgs.nixlore.dev>
References: <332919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332919/commits/2cd35e2b4591d46dd7b5d0190f2c1dab70d8f0dc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/vaultwarden/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index d95a19a5fac7..11d49b580b31 100644
--- a/nixos/modules/services/security/vaultwarden/default.nix
+++ b/nixos/modules/services/security/vaultwarden/default.nix
@@ -168,7 +168,7 @@ in {
         message = "Backups for database backends other than sqlite will need customization";
       }
       {
-        assertion = !(lib.hasPrefix dataDir cfg.backupDir);
+        assertion = cfg.backupDir != null -> !(lib.hasPrefix dataDir cfg.backupDir);
         message = "Backup directory can not be in ${dataDir}";
       }
     ];
