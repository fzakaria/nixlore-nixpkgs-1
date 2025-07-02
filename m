From: "Vaidas Pilkauskas" <vaidas.pilkauskas@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] percona-server: fix mysqld_safe.sh FIND_PROC resolution
Date: Wed, 02 Jul 2025 11:54:57 +0000
Message-ID: <421766.patch.a48728ec98f8@nixpkgs.nixlore.dev>
In-Reply-To: <421766@nixpkgs.nixlore.dev>
References: <421766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421766/commits/a48728ec98f87e978daf0e133f5e466981beccb1
X-GitHub-Login: vaidas-shopify
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/purescm/manifests/package-lock.json |  2 +-
 pkgs/servers/sql/percona-server/8_4.nix             | 10 +++++++++-
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/purescm/manifests/package-lock.json b/pkgs/by-name/pu/purescm/manifests/package-lock.json
index 979e42ae62fd..fe20d05b7c58 100644
--- a/pkgs/by-name/pu/purescm/manifests/package-lock.json
+++ b/pkgs/by-name/pu/purescm/manifests/package-lock.json
@@ -1,5 +1,5 @@
 {
-  "name": "purescm",
+  "name": "manifests",
   "lockfileVersion": 3,
   "requires": true,
   "packages": {
diff --git a/pkgs/servers/sql/percona-server/8_4.nix b/pkgs/servers/sql/percona-server/8_4.nix
index 5803fd2a6872..2f7c2d896868 100644
--- a/pkgs/servers/sql/percona-server/8_4.nix
+++ b/pkgs/servers/sql/percona-server/8_4.nix
@@ -122,6 +122,15 @@ stdenv.mkDerivation (finalAttrs: {
     "static"
   ];
 
+  # Due to sandbox restriction, ps command detection fails on darwin in mysqld_safe.sh.
+  # As a workaround we set FIND_PROC here.
+  # Due to complicated escaping, it cannot be done in cmakeFlags.
+  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    cmakeFlagsArray+=(
+      "-DFIND_PROC=ps -ef | grep -v mysqld_safe | grep -- \$MYSQLD | grep \$PID > /dev/null"
+    )
+  '';
+
   cmakeFlags =
     [
       # Percona-specific flags.
@@ -147,7 +156,6 @@ stdenv.mkDerivation (finalAttrs: {
       "-DINSTALL_MYSQLTESTDIR="
       "-DINSTALL_DOCDIR=share/mysql/docs"
       "-DINSTALL_SHAREDIR=share/mysql"
-
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       "-DWITH_SYSTEMD=1"
