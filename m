From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] fixup! nixos/piped: small adjustments
Date: Thu, 11 Jul 2024 02:34:19 +0000
Message-ID: <326238.patch.fe041ba96878@nixpkgs.nixlore.dev>
In-Reply-To: <326238@nixpkgs.nixlore.dev>
References: <326238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326238/commits/fe041ba96878c2cc49023f318e670cdc8cc6915f
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/piped.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/piped.nix b/nixos/modules/services/web-apps/piped.nix
index 630621012585..edc159049066 100644
--- a/nixos/modules/services/web-apps/piped.nix
+++ b/nixos/modules/services/web-apps/piped.nix
@@ -253,7 +253,7 @@ in {
           Group = "piped-backend";
           DynamicUser = true;
           RuntimeDirectory = "piped-backend";
-          WorkingDirectory = "$RUNTIME_DIRECTORY";
+          WorkingDirectory = "%T"; # RuntimeDirectory
           LoadCredential = ["databasePassword:${cfg.backend.database.passwordFile}"];
         };
         environment = cfg.backend.settings; # TODO it reads env vars? That's news to me.
