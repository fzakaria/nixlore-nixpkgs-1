From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgcopydb: 0.15 -> 0.17
Date: Tue, 20 May 2025 23:49:59 +0000
Message-ID: <409233.patch.8ba524587b83@nixpkgs.nixlore.dev>
In-Reply-To: <409233@nixpkgs.nixlore.dev>
References: <409233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409233/commits/8ba524587b8370fa1a191dcfe5006179f624459a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgcopydb/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pg/pgcopydb/package.nix b/pkgs/by-name/pg/pgcopydb/package.nix
index 86a346c55fdd..f01025740d26 100644
--- a/pkgs/by-name/pg/pgcopydb/package.nix
+++ b/pkgs/by-name/pg/pgcopydb/package.nix
@@ -2,6 +2,7 @@
   lib,
   clangStdenv,
   fetchFromGitHub,
+  boehmgc,
   libkrb5,
   openssl,
   pam,
@@ -15,13 +16,13 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "pgcopydb";
-  version = "0.15";
+  version = "0.17";
 
   src = fetchFromGitHub {
     owner = "dimitri";
     repo = "pgcopydb";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-m9iIF8h6V3wWLUQuPntXtRAh16RrmR3uqZZIljGCY08=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-g5MC4F0BYgTimpJZDX+PepFLXv1QuH7XGlzV66xM11M=";
   };
 
   nativeBuildInputs = [
@@ -31,6 +32,7 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   buildInputs =
     [
+      boehmgc
       libkrb5
       openssl
       postgresql
@@ -58,13 +60,13 @@ clangStdenv.mkDerivation (finalAttrs: {
     };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Copy a Postgres database to a target Postgres server (pg_dump | pg_restore on steroids";
     homepage = "https://github.com/dimitri/pgcopydb";
     changelog = "https://github.com/dimitri/pgcopydb/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    license = licenses.postgresql;
+    license = lib.licenses.postgresql;
     maintainers = [ ];
     mainProgram = "pgcopydb";
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
   };
 })
