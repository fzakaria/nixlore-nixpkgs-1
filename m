From: "Pablo Fraile Alonso" <pablo@pablofraile.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.insightface: enable package for aarch64-linux
Date: Mon, 28 Oct 2024 15:36:03 +0000
Message-ID: <351917.patch.68193ce79a55@nixpkgs.nixlore.dev>
In-Reply-To: <351917@nixpkgs.nixlore.dev>
References: <351917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351917/commits/68193ce79a553f16aab290738c3290f5a86d4554
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../im/immich-machine-learning/package.nix        | 15 +++++++++------
 .../python-modules/insightface/default.nix        |  7 +++----
 2 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index 1029055a3b0f..3b3d3fa423af 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -4,6 +4,7 @@
   immich,
   python3,
   nixosTests,
+  stdenv,
 }:
 let
   python = python3.override {
@@ -56,12 +57,14 @@ python.pkgs.buildPythonApplication rec {
     ]
     ++ uvicorn.optional-dependencies.standard;
 
-  nativeCheckInputs = with python.pkgs; [
-    httpx
-    pytest-asyncio
-    pytest-mock
-    pytestCheckHook
-  ];
+  nativeCheckInputs =
+    with python.pkgs;
+    [
+      httpx
+      pytest-asyncio
+      pytest-mock
+    ]
+    ++ lib.optionals (stdenv.buildPlatform.system != "aarch64-linux") [ pytestCheckHook ];
 
   postInstall = ''
     mkdir -p $out/share/immich
diff --git a/pkgs/development/python-modules/insightface/default.nix b/pkgs/development/python-modules/insightface/default.nix
index 4b4787d0a418..b8e3127c3896 100644
--- a/pkgs/development/python-modules/insightface/default.nix
+++ b/pkgs/development/python-modules/insightface/default.nix
@@ -58,12 +58,13 @@ buildPythonPackage rec {
     tqdm
   ];
 
-  pythonImportsCheck = [
+  # aarch64-linux tries to get cpu information from /sys, which isn't available
+  # inside the nix build sandbox.
+  pythonImportsCheck = lib.optionals (stdenv.buildPlatform.system != "aarch64-linux") [
     "insightface"
     "insightface.app"
     "insightface.data"
   ];
-
   passthru.tests.version = testers.testVersion {
     package = insightface;
     command = "insightface-cli --help";
@@ -80,7 +81,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/deepinsight/insightface";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ oddlama ];
-    # terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
-    broken = stdenv.system == "aarch64-linux";
   };
 }
