From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.lancedb: 0.19.0 -> 0.21.2
Date: Thu, 20 Mar 2025 16:14:06 +0000
Message-ID: <391599.patch.74559bffcf40@nixpkgs.nixlore.dev>
In-Reply-To: <391599@nixpkgs.nixlore.dev>
References: <391599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391599/commits/74559bffcf40593758dee9e5def3b77ec1bf0687
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lancedb/default.nix        | 22 ++++++-------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/lancedb/default.nix b/pkgs/development/python-modules/lancedb/default.nix
index 28dcdb583228..1f946f440893 100644
--- a/pkgs/development/python-modules/lancedb/default.nix
+++ b/pkgs/development/python-modules/lancedb/default.nix
@@ -13,22 +13,18 @@
   protobuf,
 
   # dependencies
-  attrs,
-  cachetools,
   deprecation,
-  nest-asyncio,
   overrides,
   packaging,
+  pyarrow,
   pydantic,
-  pylance,
-  requests,
-  retry,
   tqdm,
 
   # tests
   aiohttp,
   pandas,
   polars,
+  pylance,
   pytest-asyncio,
   pytestCheckHook,
   duckdb,
@@ -37,21 +33,21 @@
 
 buildPythonPackage rec {
   pname = "lancedb";
-  version = "0.19.0";
+  version = "0.21.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lancedb";
     repo = "lancedb";
     tag = "python-v${version}";
-    hash = "sha256-AvISt9YpnHFrxRQYkkycXmsHSRs9QcBUe0DLXMYGrEI=";
+    hash = "sha256-ZPVkMlZz6lSF4ZCIX6fGcfCvni3kXCLPLXZqZw7icpE=";
   };
 
   buildAndTestSubdir = "python";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-0mBCBQTv9nsHiQDUrZfm5+ZUGp3A2k8+DH/T85Vq2KA=";
+    hash = "sha256-Q3ejJsddHLGGbw3peLRtjPqBrS6fNi0C3K2UWpcM/4k=";
   };
 
   build-system = [ rustPlatform.maturinBuildHook ];
@@ -72,16 +68,11 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    attrs
-    cachetools
     deprecation
-    nest-asyncio
     overrides
     packaging
+    pyarrow
     pydantic
-    pylance
-    requests
-    retry
     tqdm
   ];
 
@@ -92,6 +83,7 @@ buildPythonPackage rec {
     duckdb
     pandas
     polars
+    pylance
     pytest-asyncio
     pytestCheckHook
   ];
