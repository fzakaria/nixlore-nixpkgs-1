From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] percona-server_8_{0,4}: fix tests not being found
Date: Sat, 19 Oct 2024 19:56:59 +0000
Message-ID: <349850.patch.bfcbc85a77c2@nixpkgs.nixlore.dev>
In-Reply-To: <349850@nixpkgs.nixlore.dev>
References: <349850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349850/commits/bfcbc85a77c219b4c905dce97a28dd7b48136cd5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6139a8102e99f4153648bbb26d0c01c9ab8809cc)
---
 pkgs/servers/sql/percona-server/8_0.nix | 2 +-
 pkgs/servers/sql/percona-server/8_4.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/percona-server/8_0.nix b/pkgs/servers/sql/percona-server/8_0.nix
index 8ac5d69d7d89..ffb355c54925 100644
--- a/pkgs/servers/sql/percona-server/8_0.nix
+++ b/pkgs/servers/sql/percona-server/8_0.nix
@@ -182,7 +182,7 @@ stdenv.mkDerivation (finalAttrs: {
     connector-c = finalAttrs.finalPackage;
     server = finalAttrs.finalPackage;
     mysqlVersion = lib.versions.majorMinor finalAttrs.version;
-    tests = nixosTests.mysql.percona-server_lts;
+    tests.percona-server = nixosTests.mysql.percona-server_8_0;
   };
 
   meta = with lib; {
diff --git a/pkgs/servers/sql/percona-server/8_4.nix b/pkgs/servers/sql/percona-server/8_4.nix
index e2a1cb1c7e2d..39fa97a6a6e4 100644
--- a/pkgs/servers/sql/percona-server/8_4.nix
+++ b/pkgs/servers/sql/percona-server/8_4.nix
@@ -204,7 +204,7 @@ stdenv.mkDerivation (finalAttrs: {
     connector-c = finalAttrs.finalPackage;
     server = finalAttrs.finalPackage;
     mysqlVersion = lib.versions.majorMinor finalAttrs.version;
-    tests = nixosTests.mysql.percona-server_innovation;
+    tests.percona-server = nixosTests.mysql.percona-server_8_4;
   };
 
   meta = with lib; {
