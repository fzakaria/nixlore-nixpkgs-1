From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/drupal: make https default for caddy
Date: Thu, 19 Jun 2025 20:20:41 +0000
Message-ID: <418254.patch.ae9adb2fa1d5@nixpkgs.nixlore.dev>
In-Reply-To: <418254@nixpkgs.nixlore.dev>
References: <418254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418254/commits/ae9adb2fa1d5b26327a8b51555a36696dcd2260a
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/drupal.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
index 8e4b1bf1dc0d..38e511cae3a9 100644
--- a/nixos/modules/services/web-apps/drupal.nix
+++ b/nixos/modules/services/web-apps/drupal.nix
@@ -461,7 +461,7 @@ in
         enable = true;
         virtualHosts = mapAttrs' (
           hostName: cfg:
-          (nameValuePair "http://${hostName}" {
+          (nameValuePair hostName {
             extraConfig = ''
               root * ${pkg hostName cfg}/share/php/drupal
               file_server
