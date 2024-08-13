From: "Carl Hjerpe" <git@hjerpe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] postgresql: pg_auto_failover self registers shared_preload_libraries
Date: Tue, 13 Aug 2024 11:39:05 +0000
Message-ID: <334365.patch.0dac0d6caf86@nixpkgs.nixlore.dev>
In-Reply-To: <334365@nixpkgs.nixlore.dev>
References: <334365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334365/commits/0dac0d6caf86b8c9459f44732272a150bbbfbbb8
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_auto_failover.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_auto_failover.nix b/pkgs/servers/sql/postgresql/ext/pg_auto_failover.nix
index 42d055a029ae..2a9c46fdd635 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_auto_failover.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_auto_failover.nix
@@ -20,6 +20,10 @@ stdenv.mkDerivation rec {
     install -D -t $out/share/postgresql/extension src/monitor/pgautofailover.control
   '';
 
+  passthru = {
+    shared_preload_library = "pgautofailover";
+  };
+
   meta = with lib; {
     description = "PostgreSQL extension and service for automated failover and high-availability";
     mainProgram = "pg_autoctl";
