From: "Natsu Kagami" <nki@nkagami.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Address review
Date: Tue, 11 Jun 2024 21:14:32 +0000
Message-ID: <319138.patch.c4081548ce83@nixpkgs.nixlore.dev>
In-Reply-To: <319138@nixpkgs.nixlore.dev>
References: <319138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319138/commits/c4081548ce837001e19c6a1803ff541270874448
X-GitHub-Login: natsukagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/writefreely.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/writefreely.nix b/nixos/modules/services/web-apps/writefreely.nix
index 42ecab67afae..88b7dea7475d 100644
--- a/nixos/modules/services/web-apps/writefreely.nix
+++ b/nixos/modules/services/web-apps/writefreely.nix
@@ -107,14 +107,15 @@ let
       optionalString (cfg.database.passwordFile != null)
       "$(head -n1 ${cfg.database.passwordFile})"
     }
-    oauth_client_secret=${
-      optionalString cfg.oauth.enable
-      "$(head -n1 ${cfg.oauth.clientSecretFile})"
-    }
+    ${optionalString cfg.oauth.enable ''
+    oauth_client_secret="$(head -n1 ${cfg.oauth.clientSecretFile})"
+    ''}
 
     cp -f ${configFile} '${cfg.stateDir}/config.ini'
     sed -e "s,#dbpass#,$db_pass,g" -i '${cfg.stateDir}/config.ini'
+    ${optionalString cfg.oauth.enable ''
     sed -e "s,#oauth_client_secret#,$oauth_client_secret,g" -i '${cfg.stateDir}/config.ini'
+    ''}
     chmod 440 '${cfg.stateDir}/config.ini'
 
     ${text}
