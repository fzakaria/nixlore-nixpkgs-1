From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] parquet-tools: use `addBinToPathHook`
Date: Mon, 03 Feb 2025 21:23:03 +0000
Message-ID: <379187.patch.11613c422cf9@nixpkgs.nixlore.dev>
In-Reply-To: <379187@nixpkgs.nixlore.dev>
References: <379187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379187/commits/11613c422cf952ec67adf32c2265790f633f6365
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parquet-tools/package.nix | 31 +++++++++++------------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/pa/parquet-tools/package.nix b/pkgs/by-name/pa/parquet-tools/package.nix
index df25bfd14705..92771bad07f5 100644
--- a/pkgs/by-name/pa/parquet-tools/package.nix
+++ b/pkgs/by-name/pa/parquet-tools/package.nix
@@ -2,11 +2,10 @@
   lib,
   fetchFromGitHub,
   python3Packages,
+  addBinToPathHook,
 }:
 
-with python3Packages;
-
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "parquet-tools";
   version = "0.2.16";
 
@@ -27,7 +26,7 @@ buildPythonApplication rec {
 
   postPatch = ''
     substituteInPlace tests/test_inspect.py \
-      --replace "parquet-cpp-arrow version 5.0.0" "parquet-cpp-arrow version ${pyarrow.version}" \
+      --replace "parquet-cpp-arrow version 5.0.0" "parquet-cpp-arrow version ${python3Packages.pyarrow.version}" \
       --replace "serialized_size: 2222" "serialized_size: 2221" \
       --replace "format_version: 1.0" "format_version: 2.6"
   '';
@@ -38,11 +37,11 @@ buildPythonApplication rec {
     "thrift"
   ];
 
-  nativeBuildInputs = [
+  nativeBuildInputs = with python3Packages; [
     poetry-core
   ];
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with python3Packages; [
     boto3
     colorama
     halo
@@ -52,16 +51,16 @@ buildPythonApplication rec {
     thrift
   ];
 
-  # TestGetMetaData.test_inspect shells out to `parquet-tools` CLI entrypoint
-  preCheck = ''
-    export PATH=$out/bin:$PATH
-  '';
-
-  nativeCheckInputs = [
-    moto
-    pytest-mock
-    pytestCheckHook
-  ];
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      moto
+      pytest-mock
+      pytestCheckHook
+    ]
+    ++ [
+      addBinToPathHook
+    ];
 
   disabledTests = [
     # test file is 2 bytes bigger than expected
