From: "Carl Hjerpe" <git@hjerpe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] postgresql: pg_hint_plan self registers shared_preload_libraries
Date: Tue, 13 Aug 2024 11:39:08 +0000
Message-ID: <334365.patch.26e030d86011@nixpkgs.nixlore.dev>
In-Reply-To: <334365@nixpkgs.nixlore.dev>
References: <334365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334365/commits/26e030d86011cfd5484cada8e21b4d75e577e1d3
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
index afc5b9fe6506..835ef2645494 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_hint_plan.nix
@@ -48,6 +48,10 @@ stdenv.mkDerivation {
     install -D -t $out/share/postgresql/extension *.control
   '';
 
+  passthru = {
+    shared_preload_library = "pg_hint_plan";
+  };
+
   meta = with lib; {
     description = "Extension to tweak PostgreSQL execution plans using so-called 'hints' in SQL comments";
     homepage = "https://github.com/ossc-db/pg_hint_plan";
