From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/72] postgresqlPackages.pg_ed25519: modernize
Date: Sun, 16 Mar 2025 20:38:19 +0000
Message-ID: <390487.patch.1fe9671159f7@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/1fe9671159f70d5c6f7a5e521b40b6258a4ba3d1
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_ed25519.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_ed25519.nix b/pkgs/servers/sql/postgresql/ext/pg_ed25519.nix
index 6e823f82b560..4eb97283b5b2 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_ed25519.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_ed25519.nix
@@ -1,9 +1,9 @@
 {
-  lib,
-  stdenv,
+  buildPostgresqlExtension,
   fetchFromGitLab,
+  lib,
   postgresql,
-  buildPostgresqlExtension,
+  stdenv,
 }:
 
 buildPostgresqlExtension rec {
@@ -13,16 +13,16 @@ buildPostgresqlExtension rec {
   src = fetchFromGitLab {
     owner = "dwagin";
     repo = "pg_ed25519";
-    rev = version;
-    sha256 = "16w3qx3wj81bzfhydl2pjhn8b1jak6h7ja9wq1kc626g0siggqi0";
+    tag = version;
+    hash = "sha256-IOL3ogbPCMNmwDwpeaCZSoaFLJRX0Oah+ysgyUfHg5s=";
   };
 
-  meta = with lib; {
+  meta = {
     description = "PostgreSQL extension for signing and verifying ed25519 signatures";
     homepage = "https://gitlab.com/dwagin/pg_ed25519";
-    maintainers = [ maintainers.renzo ];
+    maintainers = with lib.maintainers; [ renzo ];
     platforms = postgresql.meta.platforms;
-    license = licenses.mit;
+    license = lib.licenses.mit;
     # Broken with no upstream fix available.
     broken = lib.versionAtLeast postgresql.version "16";
   };
