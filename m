From: "Vaidas Pilkauskas" <vaidas.pilkauskas@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] percona-server_8_0: fix mysqld_safe.sh FIND_PROC resolution
Date: Wed, 02 Jul 2025 11:49:30 +0000
Message-ID: <421764.patch.0dcfe69187c9@nixpkgs.nixlore.dev>
In-Reply-To: <421764@nixpkgs.nixlore.dev>
References: <421764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421764/commits/0dcfe69187c9dfa3373a79076f4b0c2ba1e2fca8
X-GitHub-Login: vaidas-shopify
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/percona-server/8_0.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/sql/percona-server/8_0.nix b/pkgs/servers/sql/percona-server/8_0.nix
index 7a7efd9dbb31..eedae3997999 100644
--- a/pkgs/servers/sql/percona-server/8_0.nix
+++ b/pkgs/servers/sql/percona-server/8_0.nix
@@ -121,6 +121,15 @@ stdenv.mkDerivation (finalAttrs: {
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
   cmakeFlags = [
     # Percona-specific flags.
     "-DPORTABLE=1"
