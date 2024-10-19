From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] percona-server_8_{0,4}: fix tests not being found
Date: Sat, 19 Oct 2024 12:14:54 +0000
Message-ID: <349757.patch.6139a8102e99@nixpkgs.nixlore.dev>
In-Reply-To: <349757@nixpkgs.nixlore.dev>
References: <349757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349757/commits/6139a8102e99f4153648bbb26d0c01c9ab8809cc
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/percona-server/8_0.nix | 2 +-
 pkgs/servers/sql/percona-server/8_4.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/percona-server/8_0.nix b/pkgs/servers/sql/percona-server/8_0.nix
index 1d1a64e31643..e48afe07af86 100644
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
index 0b68f84d4b12..01bac0fdef56 100644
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
