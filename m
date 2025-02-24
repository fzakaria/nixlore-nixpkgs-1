From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.h3-pg: 4.1.4 -> 4.2.2
Date: Mon, 24 Feb 2025 04:38:14 +0000
Message-ID: <384680.patch.e1b7498ca803@nixpkgs.nixlore.dev>
In-Reply-To: <384680@nixpkgs.nixlore.dev>
References: <384680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384680/commits/e1b7498ca803eea40f925525ec3d1fe83779b0b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/h3-pg.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/h3-pg.nix b/pkgs/servers/sql/postgresql/ext/h3-pg.nix
index 67a1b33c968a..88435112e0dd 100644
--- a/pkgs/servers/sql/postgresql/ext/h3-pg.nix
+++ b/pkgs/servers/sql/postgresql/ext/h3-pg.nix
@@ -11,13 +11,13 @@
 
 buildPostgresqlExtension (finalAttrs: {
   pname = "h3-pg";
-  version = "4.1.4";
+  version = "4.2.2";
 
   src = fetchFromGitHub {
     owner = "zachasme";
     repo = "h3-pg";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-uZ4XI/VXRr636CI1r24D6ykPQqO5qZNxNQLUQKmoPtg=";
+    hash = "sha256-2xp9gssPMTroLT/1Me0VWvtIPyouIk9MW0Rp13uYBEw=";
   };
 
   postPatch =
@@ -28,9 +28,6 @@ buildPostgresqlExtension (finalAttrs: {
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       substituteInPlace cmake/AddPostgreSQLExtension.cmake \
         --replace-fail "INTERPROCEDURAL_OPTIMIZATION TRUE" ""
-      # Commented upstream: https://github.com/zachasme/h3-pg/pull/141/files#r1844970927
-      substituteInPlace cmake/FindPostgreSQL.cmake \
-        --replace-fail 'list(APPEND PostgreSQL_INCLUDE_DIRS "/usr/local/include")' ""
     '';
 
   nativeBuildInputs = [
