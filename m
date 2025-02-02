From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pgddl: refactor strictDeps
Date: Sun, 02 Feb 2025 10:14:10 +0000
Message-ID: <378774.patch.d975047add65@nixpkgs.nixlore.dev>
In-Reply-To: <378774@nixpkgs.nixlore.dev>
References: <378774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378774/commits/d975047add65e45bd63f278b923a2f5160b4c169
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now done in buildPostgresqlExtension.
---
 pkgs/servers/sql/postgresql/ext/pgddl.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgddl.nix b/pkgs/servers/sql/postgresql/ext/pgddl.nix
index 61ef2095ccdc..b29e78c02725 100644
--- a/pkgs/servers/sql/postgresql/ext/pgddl.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgddl.nix
@@ -17,10 +17,7 @@ buildPostgresqlExtension (finalAttrs: {
     hash = "sha256-W3G6TGtkj+zXXdGZZR0bmZhsLuFJvuGTlDoo8kL8sf0=";
   };
 
-  strictDeps = true;
-
   nativeBuildInputs = [
-    postgresql
     perl
   ];
 
