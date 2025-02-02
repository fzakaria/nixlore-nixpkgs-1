From: "SEKUN" <software@sekun.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqitchSqlite: init at 1.5.0
Date: Sun, 02 Feb 2025 05:26:45 +0000
Message-ID: <378734.patch.62313ff35fb3@nixpkgs.nixlore.dev>
In-Reply-To: <378734@nixpkgs.nixlore.dev>
References: <378734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378734/commits/62313ff35fb34d08cf4b5f2cf6823989b28ba715
X-GitHub-Login: sekunho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/sqitch/default.nix | 2 ++
 pkgs/top-level/all-packages.nix                | 4 ++++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/tools/misc/sqitch/default.nix b/pkgs/development/tools/misc/sqitch/default.nix
index ee88ee76415e..7e23adee7bfd 100644
--- a/pkgs/development/tools/misc/sqitch/default.nix
+++ b/pkgs/development/tools/misc/sqitch/default.nix
@@ -6,6 +6,7 @@
   shortenPerlShebang,
   mysqlSupport ? false,
   postgresqlSupport ? false,
+  sqliteSupport ? false,
   templateToolkitSupport ? false,
 }:
 
@@ -16,6 +17,7 @@ let
     [ AlgorithmBackoff ]
     ++ lib.optional mysqlSupport DBDmysql
     ++ lib.optional postgresqlSupport DBDPg
+    ++ lib.optional sqliteSupport DBDSQLite
     ++ lib.optional templateToolkitSupport TemplateToolkit;
 in
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f625b4590645..413cc3d3cbc4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11097,6 +11097,10 @@ with pkgs;
     postgresqlSupport = true;
   }).overrideAttrs { pname = "sqitch-pg"; };
 
+  sqitchSqlite = (callPackage ../development/tools/misc/sqitch {
+    sqliteSupport = true;
+  }).overrideAttrs { pname = "sqitch-sqlite"; };
+
   ### DEVELOPMENT / R MODULES
 
   R = darwin.apple_sdk_11_0.callPackage ../applications/science/math/R {
