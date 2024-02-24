From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pgagroal: use finalAttrs pattern
Date: Sat, 24 Feb 2024 02:34:08 +0000
Message-ID: <291041.patch.13bc570966cb@nixpkgs.nixlore.dev>
In-Reply-To: <291041@nixpkgs.nixlore.dev>
References: <291041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291041/commits/13bc570966cb197aeada7a1c3886c9c37c5df62d
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/pgagroal/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/database/pgagroal/default.nix b/pkgs/development/tools/database/pgagroal/default.nix
index e1ea2af9f1c2..8ba0803d96bc 100644
--- a/pkgs/development/tools/database/pgagroal/default.nix
+++ b/pkgs/development/tools/database/pgagroal/default.nix
@@ -1,13 +1,13 @@
 { lib, stdenv, fetchFromGitHub, cjson, cmake, docutils, libev, openssl, systemd }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pgagroal";
   version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "agroal";
     repo = "pgagroal";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-bgJvGJ35RdFopW88o+H1DLpG70anP197y6xrpRRrxUA=";
   };
 
@@ -21,9 +21,9 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "High-performance connection pool for PostgreSQL";
     homepage = "https://agroal.github.io/pgagroal/";
-    changelog = "https://github.com/agroal/pgagroal/releases/tag/${version}";
+    changelog = "https://github.com/agroal/pgagroal/releases/tag/${finalAttrs.version}";
     license = licenses.bsd3;
     maintainers = [ maintainers.marsam ];
     platforms = platforms.unix;
   };
-}
+})
