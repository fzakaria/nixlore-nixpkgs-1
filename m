From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/72] postgresqlPackages.pgjwt: modernize
Date: Sun, 16 Mar 2025 20:38:39 +0000
Message-ID: <390487.patch.6873ba7f2d77@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/6873ba7f2d7717f7ef56ced029b6e8db6a4e4ca2
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgjwt.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgjwt.nix b/pkgs/servers/sql/postgresql/ext/pgjwt.nix
index 9b3afd821dbd..a21ac25e333e 100644
--- a/pkgs/servers/sql/postgresql/ext/pgjwt.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgjwt.nix
@@ -1,12 +1,12 @@
 {
-  lib,
-  stdenv,
+  buildPostgresqlExtension,
   fetchFromGitHub,
-  postgresql,
-  unstableGitUpdater,
+  lib,
   nixosTests,
+  postgresql,
   postgresqlTestExtension,
-  buildPostgresqlExtension,
+  stdenv,
+  unstableGitUpdater,
 }:
 
 buildPostgresqlExtension (finalAttrs: {
@@ -17,7 +17,7 @@ buildPostgresqlExtension (finalAttrs: {
     owner = "michelp";
     repo = "pgjwt";
     rev = "f3d82fd30151e754e19ce5d6a06c71c20689ce3d";
-    sha256 = "sha256-nDZEDf5+sFc1HDcG2eBNQj+kGcdAYRXJseKi9oww+JU=";
+    hash = "sha256-nDZEDf5+sFc1HDcG2eBNQj+kGcdAYRXJseKi9oww+JU=";
   };
 
   passthru.updateScript = unstableGitUpdater { };
@@ -34,13 +34,13 @@ buildPostgresqlExtension (finalAttrs: {
     };
   };
 
-  meta = with lib; {
+  meta = {
     description = "PostgreSQL implementation of JSON Web Tokens";
     longDescription = ''
       sign() and verify() functions to create and verify JSON Web Tokens.
     '';
-    license = licenses.mit;
+    license = lib.licenses.mit;
     platforms = postgresql.meta.platforms;
-    maintainers = with maintainers; [ spinus ];
+    maintainers = with lib.maintainers; [ spinus ];
   };
 })
