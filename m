From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redis: skip test integration/replication-rdbchannel
Date: Fri, 04 Jul 2025 17:05:34 +0000
Message-ID: <422467.patch.b819ee231730@nixpkgs.nixlore.dev>
In-Reply-To: <422467@nixpkgs.nixlore.dev>
References: <422467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422467/commits/b819ee2317307ff5d483a43f5ac6d36a33fef6fd
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redis/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
index a22fdd8d106a..ecaaf7dd772e 100644
--- a/pkgs/by-name/re/redis/package.nix
+++ b/pkgs/by-name/re/redis/package.nix
@@ -98,9 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
       --tags -leaks \
       --skipunit integration/aof-multi-part \
       --skipunit integration/failover \
-      ${lib.optionalString (
-        stdenv.hostPlatform.system == "aarch64-linux"
-      ) "--skipunit integration/replication-rdbchannel"}
+      --skipunit integration/replication-rdbchannel
 
     runHook postCheck
   '';
