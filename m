From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postgresql: update docs with extraPlugins to extensions rename
Date: Fri, 22 Nov 2024 15:02:18 +0000
Message-ID: <358162.patch.215a5c819a22@nixpkgs.nixlore.dev>
In-Reply-To: <358162@nixpkgs.nixlore.dev>
References: <358162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358162/commits/215a5c819a22e1e26eefc74967e8852fa014635a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3156de49baadecb202abf9b0d0b879f698841f86)
---
 nixos/modules/services/databases/postgresql.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index 41b2e70f334e..f055298499eb 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -290,11 +290,11 @@ postgresql_15.pkgs.pg_partman        postgresql_15.pkgs.pgroonga
 ...
 ```
 
-To add plugins via NixOS configuration, set `services.postgresql.extraPlugins`:
+To add plugins via NixOS configuration, set `services.postgresql.extensions`:
 ```nix
 {
   services.postgresql.package = pkgs.postgresql_17;
-  services.postgresql.extraPlugins = ps: with ps; [
+  services.postgresql.extensions = ps: with ps; [
     pg_repack
     postgis
   ];
