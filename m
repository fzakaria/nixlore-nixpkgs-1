From: "Quinn Flavel" <quinnydf@yahoo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postfix: fix in secure systemd-nspawn containers
Date: Sat, 12 Jul 2025 20:48:45 +0000
Message-ID: <424675.patch.f2eda9a6a9d6@nixpkgs.nixlore.dev>
In-Reply-To: <424675@nixpkgs.nixlore.dev>
References: <424675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424675/commits/f2eda9a6a9d63793409f581ede99d450b0f76243
X-GitHub-Login: Invariance-NaN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/postfix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index 85e04b992259..7b2d62e1fc97 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -894,7 +894,7 @@ in
             ${lib.concatStringsSep "\n" (
               lib.mapAttrsToList (to: from: ''
                 ln -sf ${from} /var/lib/postfix/conf/${to}
-                ${pkgs.postfix}/bin/postmap /var/lib/postfix/conf/${to}
+                ${pkgs.postfix}/bin/postmap -o -p /var/lib/postfix/conf/${to}
               '') cfg.mapFiles
             )}
 
