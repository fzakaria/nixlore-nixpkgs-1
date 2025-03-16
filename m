From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/72] postgresqlPackages.pgvecto-rs: modernize
Date: Sun, 16 Mar 2025 20:37:59 +0000
Message-ID: <390487.patch.d53a22062568@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/d53a2206256872d89f2068af119c154a1bfc63ee
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sql/postgresql/ext/pgvecto-rs/default.nix    | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
index b7a1496a37fe..800a0b1fa279 100644
--- a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
@@ -1,17 +1,17 @@
 {
-  lib,
   buildPgrxExtension,
   cargo-pgrx_0_12_0_alpha_1,
   clang_16,
   fetchFromGitHub,
+  lib,
   nix-update-script,
   nixosTests,
   openssl,
   pkg-config,
   postgresql,
+  replaceVars,
   rustPlatform,
   stdenv,
-  replaceVars,
 }:
 
 let
@@ -50,7 +50,7 @@ in
     src = fetchFromGitHub {
       owner = "tensorchord";
       repo = "pgvecto.rs";
-      rev = "v${version}";
+      tag = "v${version}";
       hash = "sha256-X7BY2Exv0xQNhsS/GA7GNvj9OeVDqVCd/k3lUkXtfgE=";
     };
 
@@ -90,18 +90,18 @@ in
       tests = nixosTests.postgresql.pgvecto-rs.passthru.override postgresql;
     };
 
-    meta = with lib; {
+    meta = {
       # Upstream removed support for PostgreSQL 13 on 0.3.0: https://github.com/tensorchord/pgvecto.rs/issues/343
       broken =
-        (versionOlder postgresql.version "14")
+        (lib.versionOlder postgresql.version "14")
         ||
           # PostgreSQL 17 support issue upstream: https://github.com/tensorchord/pgvecto.rs/issues/607
           # Check after next package update.
-          versionAtLeast postgresql.version "17" && version == "0.3.0";
+          lib.versionAtLeast postgresql.version "17" && version == "0.3.0";
       description = "Scalable, Low-latency and Hybrid-enabled Vector Search in Postgres";
       homepage = "https://github.com/tensorchord/pgvecto.rs";
-      license = licenses.asl20;
-      maintainers = with maintainers; [
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [
         diogotcorreia
         esclear
       ];
