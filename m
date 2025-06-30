From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitea: loosen SENDMAIL_PATH type
Date: Mon, 30 Jun 2025 12:27:06 +0000
Message-ID: <421230.patch.41c3c329c87e@nixpkgs.nixlore.dev>
In-Reply-To: <421230@nixpkgs.nixlore.dev>
References: <421230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421230/commits/41c3c329c87e3581b2737fc81a29fd82956bb25e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitea.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index d3b7e3b2e766..160e777f1f80 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -464,7 +464,7 @@ in
                 };
 
                 SENDMAIL_PATH = lib.mkOption {
-                  type = lib.types.path;
+                  type = lib.types.str;
                   # somewhat duplicated with useSendmail but cannot be deduped because of infinite recursion
                   default =
                     if config.mailer.ENABLED && config.mailer.PROTOCOL == "sendmail" then
