From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] druid: 30.0.0 -> 31.0.0
Date: Mon, 28 Oct 2024 13:15:12 +0000
Message-ID: <351877.patch.a98b8f618bd6@nixpkgs.nixlore.dev>
In-Reply-To: <351877@nixpkgs.nixlore.dev>
References: <351877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351877/commits/a98b8f618bd6fb8385c968cf64af814043bc8790
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2024-45384 and CVE-2024-45537.

Release notes:
https://github.com/apache/druid/releases/tag/druid-31.0.0
https://github.com/apache/druid/releases/tag/druid-30.0.1
---
 nixos/tests/druid/default.nix     | 2 +-
 pkgs/by-name/dr/druid/package.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/druid/default.nix b/nixos/tests/druid/default.nix
index d4b7c9bffa77..300c0cdc3183 100644
--- a/nixos/tests/druid/default.nix
+++ b/nixos/tests/druid/default.nix
@@ -38,7 +38,7 @@ let
   tests = {
     default = testsForPackage {
       druidPackage = pkgs.druid;
-      hadoopPackage = pkgs.hadoop_3_2;
+      hadoopPackage = pkgs.hadoop_3_3;
     };
   };
   testsForPackage =
diff --git a/pkgs/by-name/dr/druid/package.nix b/pkgs/by-name/dr/druid/package.nix
index 312b589bfba3..3877d7d23a43 100644
--- a/pkgs/by-name/dr/druid/package.nix
+++ b/pkgs/by-name/dr/druid/package.nix
@@ -19,11 +19,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "apache-druid";
-  version = "30.0.0";
+  version = "31.0.0";
 
   src = fetchurl {
     url = "mirror://apache/druid/${finalAttrs.version}/apache-druid-${finalAttrs.version}-bin.tar.gz";
-    hash = "sha256-mRYorVkNzM94LP53G78eW20N5UsvMP7Lv4rAysmPwXw=";
+    hash = "sha256-xppAoKNS/qB8WVMwBPxxHbOy5uDGl3IxrCWV1T+YQkE=";
   };
 
   mysqlConnector = fetchurl {
