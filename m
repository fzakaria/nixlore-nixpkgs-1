From: "Jan Pluskal" <jan.pluskal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neo4j: fix Warning: Use of deprecated setting 'dbms.threads.worker_count'. It is replaced by 'server.threads.worker_count'.
Date: Fri, 12 Jul 2024 14:45:49 +0000
Message-ID: <326573.patch.2e5d8a6fe3d2@nixpkgs.nixlore.dev>
In-Reply-To: <326573@nixpkgs.nixlore.dev>
References: <326573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326573/commits/2e5d8a6fe3d2d9b69fc059b011133914f9500ed1
X-GitHub-Login: pluskal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/neo4j.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
index 27e9c49a752a..7eef0724d0a3 100644
--- a/nixos/modules/services/databases/neo4j.nix
+++ b/nixos/modules/services/databases/neo4j.nix
@@ -38,7 +38,7 @@ let
     server.default_listen_address=${cfg.defaultListenAddress}
     server.databases.default_to_read_only=${boolToString cfg.readOnly}
     ${optionalString (cfg.workerCount > 0) ''
-      dbms.threads.worker_count=${toString cfg.workerCount}
+      server.threads.worker_count=${toString cfg.workerCount}
     ''}
 
     # Directories (readonly)
