From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] postgresql: add passthru.tests.postgresql-tls-client-cert
Date: Fri, 01 Nov 2024 20:00:40 +0000
Message-ID: <352966.patch.139c5466764b@nixpkgs.nixlore.dev>
In-Reply-To: <352966@nixpkgs.nixlore.dev>
References: <352966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352966/commits/139c5466764b62fe5f9b7b5efa8c765f757d0a71
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same reasoning as commit before.
---
 nixos/tests/postgresql-tls-client-cert.nix | 18 ++++--------------
 pkgs/servers/sql/postgresql/generic.nix    |  1 +
 2 files changed, 5 insertions(+), 14 deletions(-)

diff --git a/nixos/tests/postgresql-tls-client-cert.nix b/nixos/tests/postgresql-tls-client-cert.nix
index c1678ed733be..86dada85f272 100644
--- a/nixos/tests/postgresql-tls-client-cert.nix
+++ b/nixos/tests/postgresql-tls-client-cert.nix
@@ -1,7 +1,6 @@
 { system ? builtins.currentSystem
 , config ? { }
 , pkgs ? import ../.. { inherit system config; }
-, package ? null
 }:
 
 with import ../lib/testing-python.nix { inherit system pkgs; };
@@ -9,13 +8,6 @@ with import ../lib/testing-python.nix { inherit system pkgs; };
 let
   lib = pkgs.lib;
 
-  # Makes a test for a PostgreSQL package, given by name and looked up from `pkgs`.
-  makeTestAttribute = name:
-    {
-      inherit name;
-      value = makePostgresqlTlsClientCertTest pkgs."${name}";
-    };
-
   makePostgresqlTlsClientCertTest = pkg:
     let
       runWithOpenSSL = file: cmd: pkgs.runCommand file
@@ -133,9 +125,7 @@ let
     };
 
 in
-if package == null then
-# all-tests.nix: Maps the generic function over all attributes of PostgreSQL packages
-  builtins.listToAttrs (map makeTestAttribute (builtins.attrNames (import ../../pkgs/servers/sql/postgresql pkgs)))
-else
-# Called directly from <package>.tests
-  makePostgresqlTlsClientCertTest package
+lib.concatMapAttrs (n: p: { ${n} = makePostgresqlTlsClientCertTest p; }) pkgs.postgresqlVersions
+// {
+  passthru.override = p: makePostgresqlTlsClientCertTest p;
+}
diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 587f150bc6da..6c8530ce8b54 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -313,6 +313,7 @@ let
 
       tests = {
         postgresql = nixosTests.postgresql.passthru.override finalAttrs.finalPackage;
+        postgresql-tls-client-cert = nixosTests.postgresql-tls-client-cert.passthru.override finalAttrs.finalPackage;
         postgresql-wal-receiver = nixosTests.postgresql-wal-receiver.passthru.override finalAttrs.finalPackage;
         pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
       } // lib.optionalAttrs jitSupport {
