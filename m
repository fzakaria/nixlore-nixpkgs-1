From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] nixos/piped: fix WorkingDirectory
Date: Thu, 11 Jul 2024 02:34:20 +0000
Message-ID: <326238.patch.baf5699fa42b@nixpkgs.nixlore.dev>
In-Reply-To: <326238@nixpkgs.nixlore.dev>
References: <326238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326238/commits/baf5699fa42ba72c6f7a0580d7a050f8147393f5
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/piped.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/piped.nix b/nixos/modules/services/web-apps/piped.nix
index edc159049066..4692c30369ad 100644
--- a/nixos/modules/services/web-apps/piped.nix
+++ b/nixos/modules/services/web-apps/piped.nix
@@ -253,7 +253,7 @@ in {
           Group = "piped-backend";
           DynamicUser = true;
           RuntimeDirectory = "piped-backend";
-          WorkingDirectory = "%T"; # RuntimeDirectory
+          WorkingDirectory = "%t/piped-backend"; # %t is the RuntimeDirectory root
           LoadCredential = ["databasePassword:${cfg.backend.database.passwordFile}"];
         };
         environment = cfg.backend.settings; # TODO it reads env vars? That's news to me.
