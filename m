From: "Carl Hjerpe" <git@hjerpe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] postgresql: pg_safeupdate self registers shared_preload_libraries
Date: Tue, 13 Aug 2024 11:39:13 +0000
Message-ID: <334365.patch.233e12615819@nixpkgs.nixlore.dev>
In-Reply-To: <334365@nixpkgs.nixlore.dev>
References: <334365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334365/commits/233e12615819f74c801b916f8a8686ad31381d8b
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix b/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix
index 6637c98c9565..f627b22fa35e 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix
@@ -40,6 +40,10 @@ stdenv.mkDerivation rec {
     install -D safeupdate${postgresql.dlSuffix} -t $out/lib
   '';
 
+  passthru = {
+    shared_preload_library = "safeupdate";
+  };
+
   meta = with lib; {
     description = "Simple extension to PostgreSQL that requires criteria for UPDATE and DELETE";
     homepage    = "https://github.com/eradman/pg-safeupdate";
