From: "Bert Proesmans" <bproesmans@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nginx: fix mkDefaultListenVhost mapping for unix sockets
Date: Mon, 06 Jan 2025 21:43:08 +0000
Message-ID: <371561.patch.4c02c43a427c@nixpkgs.nixlore.dev>
In-Reply-To: <371561@nixpkgs.nixlore.dev>
References: <371561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371561/commits/4c02c43a427caaa12ed7d923c3136d69b078675c
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 2ff0c3494e19..bf658564515c 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -339,7 +339,7 @@ let
             map (
               listen:
               {
-                port = cfg.defaultSSLListenPort;
+                port = if (hasPrefix "unix:" listen.addr) then null else cfg.defaultSSLListenPort;
                 ssl = true;
               }
               // listen
@@ -351,7 +351,7 @@ let
             map (
               listen:
               {
-                port = cfg.defaultHTTPListenPort;
+                port = if (hasPrefix "unix:" listen.addr) then null else cfg.defaultHTTPListenPort;
                 ssl = false;
               }
               // listen
