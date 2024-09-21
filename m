From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] postgresqlPackages.lantern.tests.extension: fix test
Date: Sat, 21 Sep 2024 12:19:22 +0000
Message-ID: <343486.patch.b6567e0a544f@nixpkgs.nixlore.dev>
In-Reply-To: <343486@nixpkgs.nixlore.dev>
References: <343486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343486/commits/b6567e0a544f493c012b0a76b5255ea599bd373b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The name of the access method was changed upstream a while ago.
---
 pkgs/servers/sql/postgresql/ext/lantern.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/lantern.nix b/pkgs/servers/sql/postgresql/ext/lantern.nix
index 1e632228663b..8181ae0f166e 100644
--- a/pkgs/servers/sql/postgresql/ext/lantern.nix
+++ b/pkgs/servers/sql/postgresql/ext/lantern.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
       CREATE TABLE small_world (id integer, vector real[3]);
       INSERT INTO small_world (id, vector) VALUES (0, '{0,0,0}'), (1, '{0,0,1}');
 
-      CREATE INDEX ON small_world USING hnsw (vector dist_l2sq_ops)
+      CREATE INDEX ON small_world USING lantern_hnsw (vector dist_l2sq_ops)
       WITH (M=2, ef_construction=10, ef=4, dim=3);
     '';
     failureHook = "postgresqlStop";
