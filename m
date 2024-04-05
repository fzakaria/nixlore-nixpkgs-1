From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse: 23.11.1.2711 -> 24.3.2.23
Date: Fri, 05 Apr 2024 00:38:21 +0000
Message-ID: <301689.patch.732d9a7d6105@nixpkgs.nixlore.dev>
In-Reply-To: <301689@nixpkgs.nixlore.dev>
References: <301689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301689/commits/732d9a7d6105beea5cfde6b32299c63b10e314c8
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/clickhouse/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
index db112aad6038..f9e275f698ba 100644
--- a/pkgs/servers/clickhouse/default.nix
+++ b/pkgs/servers/clickhouse/default.nix
@@ -178,6 +178,8 @@ in mkDerivation rec {
     "-DENABLE_TESTS=OFF"
     "-DCOMPILER_CACHE=disabled"
     "-DENABLE_EMBEDDED_COMPILER=ON"
+    # qatlib fails to compile: undefined symbol: __sync_val_compare_and_swap_16
+    "-DENABLE_QATLIB=OFF"
   ];
 
   env = {
