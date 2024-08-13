From: "Carl Hjerpe" <git@hjerpe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] postgresql: pgvecto-rs self registers shared_preload_libraries
Date: Tue, 13 Aug 2024 11:39:18 +0000
Message-ID: <334365.patch.7ff91d0d89bf@nixpkgs.nixlore.dev>
In-Reply-To: <334365@nixpkgs.nixlore.dev>
References: <334365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334365/commits/7ff91d0d89bf15f3b0919feb20cd8dfbb630e3bc
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: the docs clearly state vectors.so, not vectors or something else.
---
 pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
index e8b3af416ca7..793d4b8b3704 100644
--- a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
@@ -85,6 +85,10 @@ in
   usePgTestCheckFeature = false;
 
   passthru = {
+    # This looks odd but is correct according to the documentation
+    # https://docs.pgvecto.rs/getting-started/installation.html#from-zip-package
+    shared_preload_library = "vectors.so";
+
     updateScript = nix-update-script { };
     tests = {
       pgvecto-rs = nixosTests.pgvecto-rs;
