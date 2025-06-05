From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: allow Nginx w/ ACME certs & only proxyprotocol listeners
Date: Thu, 05 Jun 2025 20:44:18 +0000
Message-ID: <414331.patch.9392778d035a@nixpkgs.nixlore.dev>
In-Reply-To: <414331@nixpkgs.nixlore.dev>
References: <414331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414331/commits/9392778d035a6cfb201d188de21e249703e642e5
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The HTTP requests made my e.g. LetsEncrypt when validating ACME
certificate requests can be proxied using proxyprotocol just fine.
---
 .../modules/services/web-servers/nginx/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index e557ee92f7a7..8113986c5547 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1378,22 +1378,12 @@ in
           # listen (vhost) > defaultListen (server) > listenAddresses (vhost) > defaultListenAddresses (server)
           assertion =
             let
-              hasAtLeastHttpListener =
-                listenOptions:
-                any (
-                  listenLine: if listenLine ? proxyProtocol then !listenLine.proxyProtocol else true
-                ) listenOptions;
-              hasAtLeastDefaultHttpListener =
-                if cfg.defaultListen != [ ] then
-                  hasAtLeastHttpListener cfg.defaultListen
-                else
-                  (cfg.defaultListenAddresses != [ ]);
+              hasAtLeastDefaultHttpListener = (cfg.defaultListen != [ ]) || (cfg.defaultListenAddresses != [ ]);
             in
             all (
               host:
               let
-                hasAtLeastVhostHttpListener =
-                  if host.listen != [ ] then hasAtLeastHttpListener host.listen else (host.listenAddresses != [ ]);
+                hasAtLeastVhostHttpListener = (host.listen != [ ]) || (host.listenAddresses != [ ]);
                 vhostAuthority = host.listen != [ ] || (cfg.defaultListen == [ ] && host.listenAddresses != [ ]);
               in
               # Either vhost has precedence and we need a vhost specific http listener
