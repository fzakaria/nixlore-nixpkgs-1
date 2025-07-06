From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.miniflux: fix test
Date: Sun, 06 Jul 2025 14:21:40 +0000
Message-ID: <422946.patch.1510ee5a2a5b@nixpkgs.nixlore.dev>
In-Reply-To: <422946@nixpkgs.nixlore.dev>
References: <422946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422946/commits/1510ee5a2a5bc15324f84f255210c31f9403f252
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke in 41c5662cbec9930b337a895c7cb010948d9766a9, where $PSQL was
removed and added to PATH instead.
---
 nixos/tests/miniflux.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/miniflux.nix b/nixos/tests/miniflux.nix
index b7c2ec8f38b0..87415eeff7c7 100644
--- a/nixos/tests/miniflux.nix
+++ b/nixos/tests/miniflux.nix
@@ -81,7 +81,7 @@ in
           '';
         };
         systemd.services.postgresql-setup.postStart = lib.mkAfter ''
-          $PSQL -tAd miniflux -c 'CREATE EXTENSION hstore;'
+          psql -tAd miniflux -c 'CREATE EXTENSION hstore;'
         '';
         networking.firewall.allowedTCPPorts = [ config.services.postgresql.settings.port ];
       };
