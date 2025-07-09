From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] clickhouse: Add nix-update-script
Date: Wed, 09 Jul 2025 16:41:56 +0000
Message-ID: <423835.patch.67710e33186e@nixpkgs.nixlore.dev>
In-Reply-To: <423835@nixpkgs.nixlore.dev>
References: <423835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423835/commits/67710e33186e91925085e9a1e8570c821cb036c4
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/generic.nix | 10 +++++++++-
 pkgs/by-name/cl/clickhouse/lts.nix     |  6 ++++++
 pkgs/by-name/cl/clickhouse/package.nix |  6 ++++++
 3 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
index e64ddb29e05d..2edf80df1895 100644
--- a/pkgs/by-name/cl/clickhouse/generic.nix
+++ b/pkgs/by-name/cl/clickhouse/generic.nix
@@ -2,6 +2,7 @@
   lts ? false,
   version,
   hash,
+  nixUpdateExtraArgs ? [ ],
 }:
 
 {
@@ -23,6 +24,7 @@
   rustc,
   cargo,
   rustPlatform,
+  nix-update-script,
 }:
 
 llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
@@ -156,7 +158,13 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
   # Builds in 7+h with 2 cores, and ~20m with a big-parallel builder.
   requiredSystemFeatures = [ "big-parallel" ];
 
-  passthru.tests.clickhouse = nixosTests.clickhouse;
+  passthru = {
+    tests.clickhouse = nixosTests.clickhouse;
+
+    updateScript = nix-update-script {
+      extraArgs = nixUpdateExtraArgs;
+    };
+  };
 
   meta = with lib; {
     homepage = "https://clickhouse.com";
diff --git a/pkgs/by-name/cl/clickhouse/lts.nix b/pkgs/by-name/cl/clickhouse/lts.nix
index f9b1d901b6fa..01dd749858e0 100644
--- a/pkgs/by-name/cl/clickhouse/lts.nix
+++ b/pkgs/by-name/cl/clickhouse/lts.nix
@@ -2,4 +2,10 @@ import ./generic.nix {
   version = "25.3.5.42-lts";
   hash = "sha256-LvGl9XJK6Emt7HnV/Orp7qEmJSr3TBJZtApL6GrWIMg=";
   lts = true;
+  nixUpdateExtraArgs = [
+    "--version-regex"
+    "^v?(.*-lts)$"
+    "--override-filename"
+    "pkgs/by-name/cl/clickhouse/lts.nix"
+  ];
 }
diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
index 3e1698261abe..00a28b3a7226 100644
--- a/pkgs/by-name/cl/clickhouse/package.nix
+++ b/pkgs/by-name/cl/clickhouse/package.nix
@@ -2,4 +2,10 @@ import ./generic.nix {
   version = "25.5.6.14-stable";
   hash = "sha256-gaKozR/QvvyZ3v21XEZLHV2YrhEStKuuAdOjjkd3+uc";
   lts = false;
+  nixUpdateExtraArgs = [
+    "--version-regex"
+    "^v?(.*-stable)$"
+    "--override-filename"
+    "pkgs/by-name/cl/clickhouse/package.nix"
+  ];
 }
