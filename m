From: "Sam Rose" <samuel@supabase.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pg_net: nixfmt
Date: Sun, 03 Nov 2024 23:20:51 +0000
Message-ID: <353532.patch.390f570ba04a@nixpkgs.nixlore.dev>
In-Reply-To: <353532@nixpkgs.nixlore.dev>
References: <353532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353532/commits/390f570ba04ad2467dd94b1f7f412ac3ea3b67f0
X-GitHub-Login: samrose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_net.nix | 34 +++++++++++++++-------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_net.nix b/pkgs/servers/sql/postgresql/ext/pg_net.nix
index 0dd27e8b830b..9e169f545382 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_net.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_net.nix
@@ -1,16 +1,25 @@
-{ lib, stdenv, fetchFromGitHub, curl, postgresql }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  curl,
+  postgresql,
+}:
 
 stdenv.mkDerivation rec {
   pname = "pg_net";
   version = "0.11.0";
 
-  buildInputs = [ curl postgresql ];
+  buildInputs = [
+    curl
+    postgresql
+  ];
 
   src = fetchFromGitHub {
-    owner  = "supabase";
-    repo   = pname;
-    rev    = "refs/tags/v${version}";
-    hash   = "sha256-XN441jXK1q+I/LZRNwvzbSsebXHgZ8iYsslZvcPFlAs=";
+    owner = "supabase";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-XN441jXK1q+I/LZRNwvzbSsebXHgZ8iYsslZvcPFlAs=";
   };
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error";
@@ -25,10 +34,13 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Async networking for Postgres";
-    homepage    = "https://github.com/supabase/pg_net";
-    changelog   = "https://github.com/supabase/pg_net/releases/tag/v${version}";
-    maintainers = with maintainers; [ thoughtpolice samrose ];
-    platforms   = postgresql.meta.platforms;
-    license     = licenses.postgresql;
+    homepage = "https://github.com/supabase/pg_net";
+    changelog = "https://github.com/supabase/pg_net/releases/tag/v${version}";
+    maintainers = with maintainers; [
+      thoughtpolice
+      samrose
+    ];
+    platforms = postgresql.meta.platforms;
+    license = licenses.postgresql;
   };
 }
