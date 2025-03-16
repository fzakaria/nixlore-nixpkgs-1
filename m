From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/72] postgresqlPackages.pg_rational: modernize
Date: Sun, 16 Mar 2025 20:38:27 +0000
Message-ID: <390487.patch.5c1b9628b841@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/5c1b9628b841230012a65fe5a4f8dfe063e4728e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_rational.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_rational.nix b/pkgs/servers/sql/postgresql/ext/pg_rational.nix
index d2131b9f8c78..a557006142ec 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_rational.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_rational.nix
@@ -1,9 +1,8 @@
 {
-  stdenv,
+  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
   postgresql,
-  buildPostgresqlExtension,
 }:
 
 buildPostgresqlExtension rec {
@@ -13,15 +12,15 @@ buildPostgresqlExtension rec {
   src = fetchFromGitHub {
     owner = "begriffs";
     repo = "pg_rational";
-    rev = "v${version}";
-    sha256 = "sha256-Sp5wuX2nP3KGyWw7MFa11rI1CPIKIWBt8nvBSsASIEw=";
+    tag = "v${version}";
+    hash = "sha256-Sp5wuX2nP3KGyWw7MFa11rI1CPIKIWBt8nvBSsASIEw=";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Precise fractional arithmetic for PostgreSQL";
     homepage = "https://github.com/begriffs/pg_rational";
-    maintainers = with maintainers; [ netcrns ];
+    maintainers = with lib.maintainers; [ netcrns ];
     platforms = postgresql.meta.platforms;
-    license = licenses.mit;
+    license = lib.licenses.mit;
   };
 }
