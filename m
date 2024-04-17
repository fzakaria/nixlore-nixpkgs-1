From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/vaultwarden: drop bogus ownership requirements for environmentFile
Date: Wed, 17 Apr 2024 15:57:04 +0000
Message-ID: <304825.patch.598be4741ebb@nixpkgs.nixlore.dev>
In-Reply-To: <304825@nixpkgs.nixlore.dev>
References: <304825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304825/commits/598be4741ebb14bc3f1e33a896e575c7d28d2b1c
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd's EnvironmentFile (which the `services.vaultwarden.environmentFile`
option uses) reads in the specified file path as the priviliged service
mananger.

as such, contrary to what was previously documented in `environmentFile`'s
description, the permissions do not need to be

> [ensured using] [...] e.g. `chown vaultwarden:vaultwarden /var/lib/vaultwarden.env`

see https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#EnvironmentFile=
---
 nixos/modules/services/security/vaultwarden/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index 463752dba679..f7a7235d5386 100644
--- a/nixos/modules/services/security/vaultwarden/default.nix
+++ b/nixos/modules/services/security/vaultwarden/default.nix
@@ -139,13 +139,7 @@ in {
         As a concrete example, to make the Admin UI available
         (from which new users can be invited initially),
         the secret {env}`ADMIN_TOKEN` needs to be defined as described
-        [here](https://github.com/dani-garcia/vaultwarden/wiki/Enabling-admin-page).
-        Setting `environmentFile` to `/var/lib/vaultwarden.env`
-        and ensuring permissions with e.g.
-        `chown vaultwarden:vaultwarden /var/lib/vaultwarden.env`
-        (the `vaultwarden` user will only exist after activating with
-        `enable = true;` before this), we can set the contents of the file to have
-        contents such as:
+        [here](https://github.com/dani-garcia/vaultwarden/wiki/Enabling-admin-page):
 
         ```
         # Admin secret token, see
