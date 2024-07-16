From: "Lukas Werling" <lukas@lwrl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/dokuwiki: Don't force http with Caddy
Date: Tue, 16 Jul 2024 21:17:29 +0000
Message-ID: <327743.patch.1475f480d5a1@nixpkgs.nixlore.dev>
In-Reply-To: <327743@nixpkgs.nixlore.dev>
References: <327743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327743/commits/1475f480d5a16025c7d6dea4ab5b1d5d5c56ad65
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caddy usually expects just a hostname without scheme to do its automatic
HTTPS.  It is possible to get the old behavior (only HTTP) by setting
`services.caddy.virtualHosts.<host>.hostName`.
---
 nixos/modules/services/web-apps/dokuwiki.nix | 2 +-
 nixos/tests/dokuwiki.nix                     | 5 +++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
index b288a08efd85..d6ca14c40ef9 100644
--- a/nixos/modules/services/web-apps/dokuwiki.nix
+++ b/nixos/modules/services/web-apps/dokuwiki.nix
@@ -475,7 +475,7 @@ in
     services.caddy = {
       enable = true;
       virtualHosts = mapAttrs' (hostName: cfg: (
-        nameValuePair "http://${hostName}" {
+        nameValuePair hostName {
           extraConfig = ''
             root * ${pkg hostName cfg}/share/dokuwiki
             file_server
diff --git a/nixos/tests/dokuwiki.nix b/nixos/tests/dokuwiki.nix
index ce3102eec780..6f7ee60fc193 100644
--- a/nixos/tests/dokuwiki.nix
+++ b/nixos/tests/dokuwiki.nix
@@ -78,6 +78,11 @@ let
       };
     };
 
+    services.caddy.virtualHosts = {
+      "site1.local".hostName = "http://site1.local";
+      "site2.local".hostName = "http://site2.local";
+    };
+
     networking.firewall.allowedTCPPorts = [ 80 ];
     networking.hosts."127.0.0.1" = [ "site1.local" "site2.local" ];
   };
