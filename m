From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm_10.fetchDeps: fix reproducibility
Date: Mon, 27 Jan 2025 07:41:58 +0000
Message-ID: <377231.patch.65f2dc54a771@nixpkgs.nixlore.dev>
In-Reply-To: <377231@nixpkgs.nixlore.dev>
References: <377231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377231/commits/65f2dc54a7715cdab7fc947ce2105877d81d3fd0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0825d5fba1064a252d97edd6f30a7802ade3c543)
---
 pkgs/development/tools/pnpm/fetch-deps/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
index 971f1656ba92..eb4d7ceabbc6 100644
--- a/pkgs/development/tools/pnpm/fetch-deps/default.nix
+++ b/pkgs/development/tools/pnpm/fetch-deps/default.nix
@@ -92,7 +92,7 @@
             runHook preFixup
 
             # Remove timestamp and sort the json files
-            rm -rf $out/v3/tmp
+            rm -rf $out/{v3,v10}/tmp
             for f in $(find $out -name "*.json"); do
               jq --sort-keys "del(.. | .checkedAt?)" $f | sponge $f
             done
