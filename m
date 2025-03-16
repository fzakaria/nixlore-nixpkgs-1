From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/72] postgresqlPackages.systems_stats: modernize
Date: Sun, 16 Mar 2025 20:38:54 +0000
Message-ID: <390487.patch.1acb51891761@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/1acb5189176107416697d3ac9cff4444d0be9d05
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/system_stats.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/system_stats.nix b/pkgs/servers/sql/postgresql/ext/system_stats.nix
index bf2930807417..5bedbb758df6 100644
--- a/pkgs/servers/sql/postgresql/ext/system_stats.nix
+++ b/pkgs/servers/sql/postgresql/ext/system_stats.nix
@@ -1,9 +1,9 @@
 {
+  buildPostgresqlExtension,
   fetchFromGitHub,
   lib,
-  stdenv,
   postgresql,
-  buildPostgresqlExtension,
+  stdenv,
 }:
 buildPostgresqlExtension rec {
   pname = "system_stats";
@@ -12,18 +12,18 @@ buildPostgresqlExtension rec {
   src = fetchFromGitHub {
     owner = "EnterpriseDB";
     repo = "system_stats";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-/xXnui0S0ZjRw7P8kMAgttHVv8T41aOhM3pM8P0OTig=";
   };
 
   buildFlags = [ "PG_CFLAGS=-Wno-error=vla" ];
 
-  meta = with lib; {
-    description = "A Postgres extension for exposing system metrics such as CPU, memory and disk information";
+  meta = {
+    description = "Postgres extension for exposing system metrics such as CPU, memory and disk information";
     homepage = "https://github.com/EnterpriseDB/system_stats";
     changelog = "https://github.com/EnterpriseDB/system_stats/raw/v${version}/CHANGELOG.md";
-    maintainers = with maintainers; [ shivaraj-bh ];
+    maintainers = with lib.maintainers; [ shivaraj-bh ];
     platforms = postgresql.meta.platforms;
-    license = licenses.postgresql;
+    license = lib.licenses.postgresql;
   };
 }
