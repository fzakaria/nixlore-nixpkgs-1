From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/vaultwarden: use stronger wording for passing secrets using environmentFile
Date: Wed, 17 Apr 2024 15:57:03 +0000
Message-ID: <304825.patch.778b66fb7ce3@nixpkgs.nixlore.dev>
In-Reply-To: <304825@nixpkgs.nixlore.dev>
References: <304825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304825/commits/778b66fb7ce332cf65ba8e68d70bae9c8ba36363
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this patch changes the description of the `services.vaultwarden.environmentFile`
to read

> Secrets [...] should be passed to the service without adding them to the
> world-readable Nix store.

instead of

> Secrets [...] may be passed

to encourage passing secrets properly.
---
 nixos/modules/services/security/vaultwarden/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index b2920931f9a9..463752dba679 100644
--- a/nixos/modules/services/security/vaultwarden/default.nix
+++ b/nixos/modules/services/security/vaultwarden/default.nix
@@ -131,7 +131,7 @@ in {
         Additional environment file as defined in {manpage}`systemd.exec(5)`.
 
         Secrets like {env}`ADMIN_TOKEN` and {env}`SMTP_PASSWORD`
-        may be passed to the service without adding them to the world-readable Nix store.
+        should be passed to the service without adding them to the world-readable Nix store.
 
         Note that this file needs to be available on the host on which
         `vaultwarden` is running.
