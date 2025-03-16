From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/72] postgresqlPackages.timescaledb: modernize
Date: Sun, 16 Mar 2025 20:38:57 +0000
Message-ID: <390487.patch.07fff4ea8464@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/07fff4ea84642cb616cda03bdc7be7665903a5c1
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sql/postgresql/ext/timescaledb.nix        | 25 ++++++++++---------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
index 8f93c32aed78..db4cf085b1cf 100644
--- a/pkgs/servers/sql/postgresql/ext/timescaledb.nix
+++ b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
@@ -1,7 +1,6 @@
 {
   buildPostgresqlExtension,
   cmake,
-  enableUnfree ? true,
   fetchFromGitHub,
   lib,
   libkrb5,
@@ -9,25 +8,27 @@
   openssl,
   postgresql,
   stdenv,
+
+  enableUnfree ? true,
 }:
 
 buildPostgresqlExtension rec {
   pname = "timescaledb${lib.optionalString (!enableUnfree) "-apache"}";
   version = "2.18.2";
 
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    openssl
-    libkrb5
-  ];
-
   src = fetchFromGitHub {
     owner = "timescale";
     repo = "timescaledb";
-    rev = version;
+    tag = version;
     hash = "sha256-/PKk8/cS6jqL+mhSqFU6gybqDx3ld77RLF/uB+1XJCQ=";
   };
 
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    openssl
+    libkrb5
+  ];
+
   cmakeFlags =
     [
       "-DSEND_TELEMETRY_DEFAULT=OFF"
@@ -53,13 +54,13 @@ buildPostgresqlExtension rec {
 
   passthru.tests = nixosTests.postgresql.timescaledb.passthru.override postgresql;
 
-  meta = with lib; {
+  meta = {
     description = "Scales PostgreSQL for time-series data via automatic partitioning across time and space";
     homepage = "https://www.timescale.com/";
     changelog = "https://github.com/timescale/timescaledb/blob/${version}/CHANGELOG.md";
-    maintainers = [ maintainers.kirillrdy ];
+    maintainers = with lib.maintainers; [ kirillrdy ];
     platforms = postgresql.meta.platforms;
-    license = with licenses; if enableUnfree then tsl else asl20;
-    broken = versionOlder postgresql.version "14";
+    license = with lib.licenses; if enableUnfree then tsl else asl20;
+    broken = lib.versionOlder postgresql.version "14";
   };
 }
