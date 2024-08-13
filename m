From: "Carl Hjerpe" <git@hjerpe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] postgresql: cstore self-registers shared_preload_libraries
Date: Tue, 13 Aug 2024 11:39:04 +0000
Message-ID: <334365.patch.efbbbbbc08e7@nixpkgs.nixlore.dev>
In-Reply-To: <334365@nixpkgs.nixlore.dev>
References: <334365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334365/commits/efbbbbbc08e75fc76c7b6dab4576f7212a919703
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/cstore_fdw.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix b/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix
index c9f01190c912..9b38ac662845 100644
--- a/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix
+++ b/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, postgresql, protobufc }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "cstore_fdw";
   version = "unstable-2022-03-08";
 
@@ -22,6 +22,10 @@ stdenv.mkDerivation rec {
     cp *.control $out/share/postgresql/extension
   '';
 
+  passthru = {
+    shared_preload_library = "cstore_fdw";
+  };
+
   meta = with lib; {
     broken      = versionAtLeast postgresql.version "14";
     description = "Columnar storage for PostgreSQL";
