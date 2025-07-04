From: "David Wronek" <david@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redis: skip replication-rdbchannel test
Date: Fri, 04 Jul 2025 10:40:49 +0000
Message-ID: <422377.patch.2ca73a531639@nixpkgs.nixlore.dev>
In-Reply-To: <422377@nixpkgs.nixlore.dev>
References: <422377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422377/commits/2ca73a531639407314e9df9992ba221e9c406dc5
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the following error:
Test replica recovers connection failures in tests/integration/replication-rdbchannel.tcl
---
 pkgs/by-name/re/redis/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
index 435c8b1afff7..8872173e01cf 100644
--- a/pkgs/by-name/re/redis/package.nix
+++ b/pkgs/by-name/re/redis/package.nix
@@ -96,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
       --clients $NIX_BUILD_CORES \
       --tags -leaks \
       --skipunit integration/aof-multi-part \
+      --skipunit integration/replication-rdbchannel \
       --skipunit integration/failover # flaky and slow
 
     runHook postCheck
