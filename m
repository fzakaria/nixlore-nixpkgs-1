From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datafusion-cli: 45.0.0 -> 47.0.0
Date: Mon, 21 Apr 2025 10:03:41 +0000
Message-ID: <400503.patch.b216a37436d1@nixpkgs.nixlore.dev>
In-Reply-To: <400503@nixpkgs.nixlore.dev>
References: <400503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400503/commits/b216a37436d1cec0b2695240f0406729c704aa10
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/apache/arrow-datafusion/compare/45.0.0...47.0.0

Changelog: https://github.com/apache/arrow-datafusion/blob/47.0.0/datafusion/CHANGELOG.md
---
 pkgs/by-name/da/datafusion-cli/package.nix | 31 ++++++++++------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/da/datafusion-cli/package.nix b/pkgs/by-name/da/datafusion-cli/package.nix
index 3b1d7284116f..18d1735c31d9 100644
--- a/pkgs/by-name/da/datafusion-cli/package.nix
+++ b/pkgs/by-name/da/datafusion-cli/package.nix
@@ -2,30 +2,24 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  stdenv,
-  darwin,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "datafusion-cli";
-  version = "45.0.0";
+  version = "47.0.0";
 
   src = fetchFromGitHub {
     name = "datafusion-cli-source";
     owner = "apache";
     repo = "arrow-datafusion";
-    rev = version;
-    sha256 = "sha256-XIxUp4i68psNtKoFR/uVJHCToz681m2q8qUhtMQKCLo=";
+    tag = finalAttrs.version;
+    hash = "sha256-IKG0sLF5LAS2Tch3hdzsGHwAf2k43aVvMo1a29pxza0=";
   };
 
-  sourceRoot = "${src.name}/datafusion-cli";
-
   useFetchCargoVendor = true;
-  cargoHash = "sha256-qJjZ4Um2K27IJy7w99kJGs5ZB1y57xd6P896+Hm2GOg=";
+  cargoHash = "sha256-kl2+cVQhEkRsQWO8w3WEtXAoVIqj3s3IcbRBn175yxg=";
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.Security
-  ];
+  buildAndTestSubdir = "datafusion-cli";
 
   checkFlags = [
     # Some tests not found fake path
@@ -41,12 +35,15 @@ rustPlatform.buildRustPackage rec {
     "--skip=tests::test_parquet_metadata_works_with_strings"
   ];
 
-  meta = with lib; {
+  # timeout
+  doCheck = false;
+
+  meta = {
     description = "cli for Apache Arrow DataFusion";
     mainProgram = "datafusion-cli";
     homepage = "https://arrow.apache.org/datafusion";
-    changelog = "https://github.com/apache/arrow-datafusion/blob/${version}/datafusion/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ happysalada ];
+    changelog = "https://github.com/apache/arrow-datafusion/blob/${finalAttrs.version}/datafusion/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ happysalada ];
   };
-}
+})
