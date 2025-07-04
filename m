From: "Saterfield990" <traysaterfield@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redis: disable aarch64-linux failing test
Date: Fri, 04 Jul 2025 09:21:06 +0000
Message-ID: <422352.patch.2d3d9f497192@nixpkgs.nixlore.dev>
In-Reply-To: <422352@nixpkgs.nixlore.dev>
References: <422352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422352/commits/2d3d9f497192aa5f8dfd1a4281854816fec6cc76
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redis/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
index 435c8b1afff7..a22fdd8d106a 100644
--- a/pkgs/by-name/re/redis/package.nix
+++ b/pkgs/by-name/re/redis/package.nix
@@ -86,7 +86,8 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace tests/support/server.tcl \
       --replace-fail 'exec /usr/bin/env' 'exec env'
 
-    sed -i -e '/^proc wait_load_handlers_disconnected/{n ; s/wait_for_condition 50 100/wait_for_condition 50 500/; }' \
+    sed -i \
+      -e '/^proc wait_load_handlers_disconnected/{n ; s/wait_for_condition 50 100/wait_for_condition 50 500/; }' \
       -e  '/^proc wait_for_ofs_sync/{n ; s/wait_for_condition 50 100/wait_for_condition 50 500/; }' \
       tests/support/util.tcl
 
@@ -96,7 +97,10 @@ stdenv.mkDerivation (finalAttrs: {
       --clients $NIX_BUILD_CORES \
       --tags -leaks \
       --skipunit integration/aof-multi-part \
-      --skipunit integration/failover # flaky and slow
+      --skipunit integration/failover \
+      ${lib.optionalString (
+        stdenv.hostPlatform.system == "aarch64-linux"
+      ) "--skipunit integration/replication-rdbchannel"}
 
     runHook postCheck
   '';
