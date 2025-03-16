From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/72] postgresqlPackages.pg_net: modernize
Date: Sun, 16 Mar 2025 20:38:25 +0000
Message-ID: <390487.patch.df033d0eef07@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/df033d0eef073b769f97268736b06631ea32eb25
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_net.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_net.nix b/pkgs/servers/sql/postgresql/ext/pg_net.nix
index 61ee9572467e..fbc8d213a235 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_net.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_net.nix
@@ -1,33 +1,33 @@
 {
-  lib,
-  stdenv,
-  fetchFromGitHub,
+  buildPostgresqlExtension,
   curl,
+  fetchFromGitHub,
+  lib,
   postgresql,
-  buildPostgresqlExtension,
+  stdenv,
 }:
 
 buildPostgresqlExtension rec {
   pname = "pg_net";
   version = "0.14.0";
 
-  buildInputs = [ curl ];
-
   src = fetchFromGitHub {
     owner = "supabase";
-    repo = pname;
-    rev = "refs/tags/v${version}";
+    repo = "pg_net";
+    tag = "v${version}";
     hash = "sha256-c1pxhTyrE5j6dY+M5eKAboQNofIORS+Dccz+7HKEKQI=";
   };
 
+  buildInputs = [ curl ];
+
   env.NIX_CFLAGS_COMPILE = "-Wno-error";
 
-  meta = with lib; {
+  meta = {
     description = "Async networking for Postgres";
     homepage = "https://github.com/supabase/pg_net";
     changelog = "https://github.com/supabase/pg_net/releases/tag/v${version}";
-    maintainers = with maintainers; [ thoughtpolice ];
+    maintainers = with lib.maintainers; [ thoughtpolice ];
     platforms = postgresql.meta.platforms;
-    license = licenses.postgresql;
+    license = lib.licenses.postgresql;
   };
 }
