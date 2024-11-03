From: "Sam Rose" <samuel@supabase.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pg_net: update 0.8.0 -> 0.11.0
Date: Sun, 03 Nov 2024 23:20:50 +0000
Message-ID: <353532.patch.b5ff94e94fbb@nixpkgs.nixlore.dev>
In-Reply-To: <353532@nixpkgs.nixlore.dev>
References: <353532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353532/commits/b5ff94e94fbbb8971f324d88e8e89ca9c606e7a9
X-GitHub-Login: samrose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_net.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_net.nix b/pkgs/servers/sql/postgresql/ext/pg_net.nix
index a86f53eeef05..0dd27e8b830b 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_net.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_net.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "pg_net";
-  version = "0.8.0";
+  version = "0.11.0";
 
   buildInputs = [ curl postgresql ];
 
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     owner  = "supabase";
     repo   = pname;
     rev    = "refs/tags/v${version}";
-    hash   = "sha256-ZPsRPWV1G3lMM2mT+H139Wvgoy8QnmeUbzEnGeDJmZA=";
+    hash   = "sha256-XN441jXK1q+I/LZRNwvzbSsebXHgZ8iYsslZvcPFlAs=";
   };
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error";
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     description = "Async networking for Postgres";
     homepage    = "https://github.com/supabase/pg_net";
     changelog   = "https://github.com/supabase/pg_net/releases/tag/v${version}";
-    maintainers = with maintainers; [ thoughtpolice ];
+    maintainers = with maintainers; [ thoughtpolice samrose ];
     platforms   = postgresql.meta.platforms;
     license     = licenses.postgresql;
   };
