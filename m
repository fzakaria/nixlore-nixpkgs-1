From: "Sam Rose" <samuel@supabase.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] postgresqlPackages.pljava: keep versions in sync
Date: Sun, 03 Nov 2024 23:11:45 +0000
Message-ID: <353530.patch.8613a561eeca@nixpkgs.nixlore.dev>
In-Reply-To: <353530@nixpkgs.nixlore.dev>
References: <353530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353530/commits/8613a561eecafadd785bf0a46ad6c0348e95e639
X-GitHub-Login: samrose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pljava.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pljava.nix b/pkgs/servers/sql/postgresql/ext/pljava.nix
index 7359676c016f..e4eb37bb3fc7 100644
--- a/pkgs/servers/sql/postgresql/ext/pljava.nix
+++ b/pkgs/servers/sql/postgresql/ext/pljava.nix
@@ -21,7 +21,7 @@ maven.buildMavenPackage rec {
   src = fetchFromGitHub {
     owner = "tada";
     repo = "pljava";
-    rev = "V1_6_7";
+    rev = "V${lib.replaceStrings [ "." ] [ "_" ] version}";
     sha256 = "sha256-M17adSLsw47KZ2BoUwxyWkXKRD8TcexDAy61Yfw4fNU=";
 
   };
@@ -36,7 +36,6 @@ maven.buildMavenPackage rec {
     openjdk
     postgresql
     openssl
-    postgresql
     gcc
     libkrb5
     pkg-config
