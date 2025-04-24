From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresqlPackages.timescaledb_toolkit: fix passthru tests
Date: Thu, 24 Apr 2025 08:22:06 +0000
Message-ID: <401351.patch.28136b54b54e@nixpkgs.nixlore.dev>
In-Reply-To: <401351@nixpkgs.nixlore.dev>
References: <401351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401351/commits/28136b54b54e369e2e8343e658245b2b14a321b9
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missed the second reference to the VM tests in
e06b22b25468c790815aa3e6d897e2a4b6047c1f.
---
 pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix b/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
index 9954e1143d22..50ec99c21712 100644
--- a/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
+++ b/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   lib,
   nix-update-script,
-  nixosTests,
   postgresql,
 }:
 
@@ -27,7 +26,7 @@
 
   passthru = {
     updateScript = nix-update-script { };
-    tests = nixosTests.postgresql.timescaledb.passthru.override postgresql;
+    tests = postgresql.pkgs.timescaledb.tests;
   };
 
   # tests take really long
