From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pgagroal: 1.5.1 -> 1.6.0
Date: Sat, 24 Feb 2024 02:34:07 +0000
Message-ID: <291041.patch.d5845a9cb894@nixpkgs.nixlore.dev>
In-Reply-To: <291041@nixpkgs.nixlore.dev>
References: <291041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291041/commits/d5845a9cb894be56309ab184ae56d272092a3f61
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/agroal/pgagroal/compare/1.5.1...1.6.0

Changelog: https://github.com/agroal/pgagroal/releases/tag/1.6.0
---
 pkgs/development/tools/database/pgagroal/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/database/pgagroal/default.nix b/pkgs/development/tools/database/pgagroal/default.nix
index e86e19f8f2e1..e1ea2af9f1c2 100644
--- a/pkgs/development/tools/database/pgagroal/default.nix
+++ b/pkgs/development/tools/database/pgagroal/default.nix
@@ -1,27 +1,29 @@
-{ lib, stdenv, fetchFromGitHub, cmake, docutils, libev, openssl, systemd }:
+{ lib, stdenv, fetchFromGitHub, cjson, cmake, docutils, libev, openssl, systemd }:
 
 stdenv.mkDerivation rec {
   pname = "pgagroal";
-  version = "1.5.1";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "agroal";
     repo = "pgagroal";
     rev = version;
-    hash = "sha256-d6icEYlk0qnzmoP/mvSmTw16YfIYWc2WbY7sKguX7Ug=";
+    hash = "sha256-bgJvGJ35RdFopW88o+H1DLpG70anP197y6xrpRRrxUA=";
   };
 
   patches = [ ./do-not-search-libatomic.patch ];
 
   nativeBuildInputs = [ cmake docutils ];
 
-  buildInputs = [ libev openssl systemd ];
+  buildInputs = [ cjson libev openssl ]
+    ++ lib.optionals stdenv.isLinux [ systemd ];
 
   meta = with lib; {
     description = "High-performance connection pool for PostgreSQL";
     homepage = "https://agroal.github.io/pgagroal/";
+    changelog = "https://github.com/agroal/pgagroal/releases/tag/${version}";
     license = licenses.bsd3;
     maintainers = [ maintainers.marsam ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
