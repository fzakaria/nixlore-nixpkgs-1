From: "Brian May" <brian@linuxpenguins.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] fix: use peer auth for postgresql test
Date: Mon, 03 Mar 2025 23:54:03 +0000
Message-ID: <386878.patch.d05109e1ec29@nixpkgs.nixlore.dev>
In-Reply-To: <386878@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878/commits/d05109e1ec29358f813579aca9dc9e8a17388989
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/openbao-postgresql.nix | 27 ++++++++-------------------
 1 file changed, 8 insertions(+), 19 deletions(-)

diff --git a/nixos/tests/openbao-postgresql.nix b/nixos/tests/openbao-postgresql.nix
index 5b099c30b6f1..df3b0d25def2 100644
--- a/nixos/tests/openbao-postgresql.nix
+++ b/nixos/tests/openbao-postgresql.nix
@@ -30,30 +30,19 @@
       # systemd.services.openbao.unitConfig.RequiresMountsFor = "/run/keys/";
 
       services.postgresql.enable = true;
-      services.postgresql.initialScript = pkgs.writeText "init.psql" ''
-        CREATE USER openbaouser WITH ENCRYPTED PASSWORD 'thisisthepass';
-        GRANT CONNECT ON DATABASE postgres TO openbaouser;
-
-        -- https://www.openbaoproject.io/docs/configuration/storage/postgresql
-        CREATE TABLE openbao_kv_store (
-          parent_path TEXT COLLATE "C" NOT NULL,
-          path        TEXT COLLATE "C",
-          key         TEXT COLLATE "C",
-          value       BYTEA,
-          CONSTRAINT pkey PRIMARY KEY (path, key)
-        );
-        CREATE INDEX parent_path_idx ON openbao_kv_store (parent_path);
-        ALTER TABLE openbao_kv_store OWNER TO openbaouser;
-
-        GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO openbaouser;
-        GRANT CREATE ON SCHEMA public TO openbaouser;
-      '';
+      services.postgresql.ensureDatabases = [ "openbao" ];
+      services.postgresql.ensureUsers = [
+        {
+          name = "openbao";
+          ensureDBOwnership = true;
+        }
+      ];
     };
 
   testScript = ''
     secretConfig = """
         storage "postgresql" {
-          connection_url = "postgres://openbaouser:thisisthepass@localhost/postgres?sslmode=disable"
+          connection_url = "postgres:///openbao?sslmode=disable"
         }
         """
 
