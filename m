From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/taskserver: fix test deprecation warning
Date: Mon, 30 Dec 2024 22:21:22 +0000
Message-ID: <369509.patch.79bf56ec91ed@nixpkgs.nixlore.dev>
In-Reply-To: <369509@nixpkgs.nixlore.dev>
References: <369509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369509/commits/79bf56ec91ede1c218c6405d130755e002453178
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/taskserver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/taskserver.nix b/nixos/tests/taskserver.nix
index bd4dac40da87..31dfea00435c 100644
--- a/nixos/tests/taskserver.nix
+++ b/nixos/tests/taskserver.nix
@@ -114,7 +114,7 @@ import ./make-test-python.nix (
     testScript =
       { nodes, ... }:
       let
-        cfg = nodes.server.config.services.taskserver;
+        cfg = nodes.server.services.taskserver;
         portStr = toString cfg.listenPort;
         specialisations = "${nodes.server.system.build.toplevel}/specialisation";
         newServerSystem = "${specialisations}/manual_config";
