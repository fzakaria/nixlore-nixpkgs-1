From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/vaultwarden: check for attachments, too
Date: Sat, 02 Mar 2024 19:33:24 +0000
Message-ID: <292857.patch.b4cb66799aa5@nixpkgs.nixlore.dev>
In-Reply-To: <292857@nixpkgs.nixlore.dev>
References: <292857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292857/commits/b4cb66799aa51addcbf18e1d3bb36fff7844a278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/vaultwarden.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
index 5b1d55f406b5..3aba3f6845fa 100644
--- a/nixos/tests/vaultwarden.nix
+++ b/nixos/tests/vaultwarden.nix
@@ -204,6 +204,7 @@ builtins.mapAttrs (k: v: makeVaultwardenTest k v) {
       with subtest("Check that backup exists"):
           server.succeed('[ -d "/var/lib/vaultwarden/backups" ]')
           server.succeed('[ -f "/var/lib/vaultwarden/backups/db.sqlite3" ]')
+          server.succeed('[ -d "/var/lib/vaultwarden/backups/attachments" ]')
     '';
   };
 }
