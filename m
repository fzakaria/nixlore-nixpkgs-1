From: "Alessio Caiazza" <code.git@caiazza.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duckdb: 1.2.2 -> 1.3.1
Date: Thu, 03 Jul 2025 11:58:06 +0000
Message-ID: <422065.patch.4433aa4f3fdb@nixpkgs.nixlore.dev>
In-Reply-To: <422065@nixpkgs.nixlore.dev>
References: <422065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422065/commits/4433aa4f3fdb590e0a9e738d812e71cdfb9f754b
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckdb/package.nix   | 3 +--
 pkgs/by-name/du/duckdb/update.sh     | 2 +-
 pkgs/by-name/du/duckdb/versions.json | 6 +++---
 3 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
index c4481a8ece8b..486efe4d0396 100644
--- a/pkgs/by-name/du/duckdb/package.nix
+++ b/pkgs/by-name/du/duckdb/package.nix
@@ -109,8 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
           "test/sql/copy/csv/test_sniff_httpfs.test"
           "test/sql/httpfs/internal_issue_2490.test"
           # fails with incorrect result
-          # Upstream issue https://github.com/duckdb/duckdb/issues/14294
-          "test/sql/copy/file_size_bytes.test"
+          "test/issues/general/test_17757.test"
         ]
         ++ lib.optionals stdenv.hostPlatform.isAarch64 [
           "test/sql/aggregate/aggregates/test_kurtosis.test"
diff --git a/pkgs/by-name/du/duckdb/update.sh b/pkgs/by-name/du/duckdb/update.sh
index c440e2d5b1e2..850550a6c420 100755
--- a/pkgs/by-name/du/duckdb/update.sh
+++ b/pkgs/by-name/du/duckdb/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p cacert jq git moreutils nix nix-prefetch-github
+#!nix-shell -i bash -p cacert jq git moreutils nix nix-prefetch-github gh
 # shellcheck shell=bash
 
 set -euo pipefail
diff --git a/pkgs/by-name/du/duckdb/versions.json b/pkgs/by-name/du/duckdb/versions.json
index e86a40a50599..0ab7601b5f31 100644
--- a/pkgs/by-name/du/duckdb/versions.json
+++ b/pkgs/by-name/du/duckdb/versions.json
@@ -1,5 +1,5 @@
 {
-  "version": "1.2.2",
-  "rev": "7c039464e452ddc3330e2691d3fa6d305521d09b",
-  "hash": "sha256-cHQcEA9Gpza/edEVyXUYiINC/Q2b3bf+zEQbl/Otfr4="
+  "version": "1.3.1",
+  "rev": "2063dda3e6bd955c364ce8e61939c6248a907be6",
+  "hash": "sha256-32wEbYF3immUkwGVeLFNncQ5pRpA4ujbaCNwBUcmMNA="
 }
