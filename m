From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/72] postgresqlPackages.tsja: modernize
Date: Sun, 16 Mar 2025 20:38:59 +0000
Message-ID: <390487.patch.5018714b3183@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/5018714b3183beafb38a6b6cb4a44758292be0c0
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/tsja.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/tsja.nix b/pkgs/servers/sql/postgresql/ext/tsja.nix
index 15df1763e2bf..0aafc6772363 100644
--- a/pkgs/servers/sql/postgresql/ext/tsja.nix
+++ b/pkgs/servers/sql/postgresql/ext/tsja.nix
@@ -1,10 +1,10 @@
 {
-  lib,
   fetchzip,
-  nixosTests,
-  stdenv,
+  lib,
   mecab,
+  nixosTests,
   postgresql,
+  stdenv,
 }:
 
 stdenv.mkDerivation rec {
@@ -37,12 +37,12 @@ stdenv.mkDerivation rec {
 
   passthru.tests = nixosTests.postgresql.tsja.passthru.override postgresql;
 
-  meta = with lib; {
+  meta = {
     description = "PostgreSQL extension implementing Japanese text search";
     homepage = "https://www.amris.jp/tsja/index.html";
-    maintainers = with maintainers; [ chayleaf ];
+    maintainers = with lib.maintainers; [ chayleaf ];
     # GNU-specific linker options are used
-    platforms = platforms.gnu;
-    license = licenses.gpl2Only;
+    platforms = lib.platforms.gnu;
+    license = lib.licenses.gpl2Only;
   };
 }
