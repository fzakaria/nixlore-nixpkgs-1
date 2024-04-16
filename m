From: "Pavel Roskin" <plroskin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timescaledb: Use pg_config from buildPackages if cross-compiling
Date: Tue, 16 Apr 2024 20:49:24 +0000
Message-ID: <304635.patch.a1f23c877dcb@nixpkgs.nixlore.dev>
In-Reply-To: <304635@nixpkgs.nixlore.dev>
References: <304635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304635/commits/a1f23c877dcbadcfbf980556946479cf1792b641
X-GitHub-Login: proski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/timescaledb.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
index 8e1147630a84..2726e66d13ed 100644
--- a/pkgs/servers/sql/postgresql/ext/timescaledb.nix
+++ b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake, postgresql, openssl, libkrb5, enableUnfree ? true }:
+{ lib, stdenv, fetchFromGitHub, cmake, postgresql, openssl, libkrb5, buildPackages, enableUnfree ? true }:
 
 stdenv.mkDerivation rec {
   pname = "timescaledb${lib.optionalString (!enableUnfree) "-apache"}";
@@ -15,6 +15,10 @@ stdenv.mkDerivation rec {
   };
 
   cmakeFlags = [ "-DSEND_TELEMETRY_DEFAULT=OFF" "-DREGRESS_CHECKS=OFF" "-DTAP_CHECKS=OFF" ]
+    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+    [
+      "-DPG_CONFIG=${buildPackages.postgresql}/bin/pg_config"
+    ]
     ++ lib.optionals (!enableUnfree) [ "-DAPACHE_ONLY=ON" ]
     ++ lib.optionals stdenv.isDarwin [ "-DLINTER=OFF" ];
 
