From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse: add patch for CVE-2024-6873
Date: Fri, 30 Aug 2024 00:38:05 +0000
Message-ID: <338284.patch.66423ba4eff0@nixpkgs.nixlore.dev>
In-Reply-To: <338284@nixpkgs.nixlore.dev>
References: <338284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338284/commits/66423ba4eff01db42b20b311add9137e8002c315
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/clickhouse/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
index db112aad6038..1f35e652378d 100644
--- a/pkgs/servers/clickhouse/default.nix
+++ b/pkgs/servers/clickhouse/default.nix
@@ -74,6 +74,11 @@ in mkDerivation rec {
       revert = true;
       hash = "sha256-nbb/GV2qWEZ+BEfT6/9//yZf4VWdhOdJCI3PLeh6o0M=";
     })
+    (fetchpatch {
+      name = "CVE-2024-6873.patch";
+      url = "https://github.com/ClickHouse/ClickHouse/commit/d6edd8f64de74c4967078ffcd98af4361f0ad15e.patch";
+      hash = "sha256-8XwTghR4xGBcDl970hGvBLAGM6vqmo45OhR1Yk/FhTw=";
+    })
   ];
 
   strictDeps = true;
