From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] nixosTests.postgresql-wal2json: avoid manual imports
Date: Fri, 01 Nov 2024 20:00:38 +0000
Message-ID: <352966.patch.319d82d5c218@nixpkgs.nixlore.dev>
In-Reply-To: <352966@nixpkgs.nixlore.dev>
References: <352966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352966/commits/319d82d5c218514d1cd5b0b6d711c318f11d08f0
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same reasoning as commit before.
---
 nixos/tests/postgresql-wal2json.nix          | 22 +++++++-------------
 pkgs/servers/sql/postgresql/ext/wal2json.nix |  8 ++-----
 2 files changed, 9 insertions(+), 21 deletions(-)

diff --git a/nixos/tests/postgresql-wal2json.nix b/nixos/tests/postgresql-wal2json.nix
index 043ad48cbc6e..2ad1a1ee66a0 100644
--- a/nixos/tests/postgresql-wal2json.nix
+++ b/nixos/tests/postgresql-wal2json.nix
@@ -2,16 +2,12 @@
   system ? builtins.currentSystem,
   config ? { },
   pkgs ? import ../.. { inherit system config; },
-  postgresql ? null,
 }:
 
+with import ../lib/testing-python.nix { inherit system pkgs; };
+
 let
-  makeTest = import ./make-test-python.nix;
-  # Makes a test for a PostgreSQL package, given by name and looked up from `pkgs`.
-  makeTestAttribute = name: {
-    inherit name;
-    value = makePostgresqlWal2jsonTest pkgs."${name}";
-  };
+  inherit (pkgs) lib;
 
   makePostgresqlWal2jsonTest =
     postgresqlPackage:
@@ -50,11 +46,7 @@ let
     };
 
 in
-# By default, create one test per postgresql version
-if postgresql == null then
-  builtins.listToAttrs (
-    map makeTestAttribute (builtins.attrNames (import ../../pkgs/servers/sql/postgresql pkgs))
-  )
-# but if postgresql is set, we're being made as a passthru test for a specific postgres + wal2json version, just run one
-else
-  makePostgresqlWal2jsonTest postgresql
+lib.concatMapAttrs (n: p: { ${n} = makePostgresqlWal2jsonTest p; }) pkgs.postgresqlVersions
+// {
+  passthru.override = p: makePostgresqlWal2jsonTest p;
+}
diff --git a/pkgs/servers/sql/postgresql/ext/wal2json.nix b/pkgs/servers/sql/postgresql/ext/wal2json.nix
index 4a1c9b18b13b..25f56db52222 100644
--- a/pkgs/servers/sql/postgresql/ext/wal2json.nix
+++ b/pkgs/servers/sql/postgresql/ext/wal2json.nix
@@ -4,6 +4,7 @@
   callPackage,
   fetchFromGitHub,
   postgresql,
+  nixosTests,
 }:
 
 stdenv.mkDerivation rec {
@@ -26,12 +27,7 @@ stdenv.mkDerivation rec {
     install -D -t $out/share/postgresql/extension sql/*.sql
   '';
 
-  passthru.tests.wal2json = lib.recurseIntoAttrs (
-    callPackage ../../../../../nixos/tests/postgresql-wal2json.nix {
-      inherit (stdenv) system;
-      inherit postgresql;
-    }
-  );
+  passthru.tests = nixosTests.postgresql-wal2json.passthru.override postgresql;
 
   meta = with lib; {
     description = "PostgreSQL JSON output plugin for changeset extraction";
