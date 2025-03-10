From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresqlPackages.pgsodium: patch shebangs properly
Date: Mon, 10 Mar 2025 21:13:21 +0000
Message-ID: <388809.patch.f9823a68efb4@nixpkgs.nixlore.dev>
In-Reply-To: <388809@nixpkgs.nixlore.dev>
References: <388809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388809/commits/f9823a68efb49918fed3b8ebce4a894c6ba3c43a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some scripts in the package were not patched correctly, which made the
passthru test fail.
---
 pkgs/servers/sql/postgresql/ext/pgsodium.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/pgsodium.nix b/pkgs/servers/sql/postgresql/ext/pgsodium.nix
index c92cd819cafe..8525fd81947a 100644
--- a/pkgs/servers/sql/postgresql/ext/pgsodium.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgsodium.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bash,
   libsodium,
   postgresql,
   postgresqlTestExtension,
@@ -20,6 +21,7 @@ buildPostgresqlExtension (finalAttrs: {
   };
 
   buildInputs = [
+    bash # required for patchShebangs
     libsodium
   ];
 
