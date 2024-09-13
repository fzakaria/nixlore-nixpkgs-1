From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/neo4j: always set http values, even when disabled
Date: Fri, 13 Sep 2024 13:24:18 +0000
Message-ID: <341586.patch.7c545e26a31f@nixpkgs.nixlore.dev>
In-Reply-To: <341586@nixpkgs.nixlore.dev>
References: <341586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341586/commits/7c545e26a31fc86421923c2c65faad309cf7923a
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/neo4j.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
index ff4d47c3cf7f..c4e19a47ac7f 100644
--- a/nixos/modules/services/databases/neo4j.nix
+++ b/nixos/modules/services/databases/neo4j.nix
@@ -52,11 +52,9 @@ let
     server.directories.run=${cfg.directories.home}/run
 
     # HTTP Connector
-    ${lib.optionalString (cfg.http.enable) ''
-      server.http.enabled=${lib.boolToString cfg.http.enable}
-      server.http.listen_address=${cfg.http.listenAddress}
-      server.http.advertised_address=${cfg.http.listenAddress}
-    ''}
+    server.http.enabled=${lib.boolToString cfg.http.enable}
+    server.http.listen_address=${cfg.http.listenAddress}
+    server.http.advertised_address=${cfg.http.listenAddress}
 
     # HTTPS Connector
     server.https.enabled=${lib.boolToString cfg.https.enable}
