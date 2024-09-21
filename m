From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] postgresqlPackages.pgjwt: add simple create extension check
Date: Sat, 21 Sep 2024 12:19:24 +0000
Message-ID: <343486.patch.37ac1256c4e3@nixpkgs.nixlore.dev>
In-Reply-To: <343486@nixpkgs.nixlore.dev>
References: <343486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343486/commits/37ac1256c4e33c13f8634cd22da3136f76718b10
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgjwt.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgjwt.nix b/pkgs/servers/sql/postgresql/ext/pgjwt.nix
index be088b81f861..a90502c35a4e 100644
--- a/pkgs/servers/sql/postgresql/ext/pgjwt.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgjwt.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, postgresql, unstableGitUpdater, nixosTests }:
+{ lib, stdenv, fetchFromGitHub, postgresql, unstableGitUpdater, nixosTests, postgresqlTestExtension }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pgjwt";
   version = "0-unstable-2023-03-02";
 
@@ -19,7 +19,17 @@ stdenv.mkDerivation {
 
   passthru.updateScript = unstableGitUpdater { };
 
-  passthru.tests = { inherit (nixosTests) pgjwt; };
+  passthru.tests = {
+    inherit (nixosTests) pgjwt;
+
+    extension = postgresqlTestExtension {
+      inherit (finalAttrs) finalPackage;
+      sql = ''
+        CREATE EXTENSION pgjwt CASCADE;
+        SELECT sign('{"sub":"1234567890","name":"John Doe","admin":true}', 'secret');
+      '';
+    };
+  };
 
   meta = with lib; {
     description = "PostgreSQL implementation of JSON Web Tokens";
@@ -30,4 +40,4 @@ stdenv.mkDerivation {
     platforms = postgresql.meta.platforms;
     maintainers = with maintainers; [spinus];
   };
-}
+})
