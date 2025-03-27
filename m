From: "Leif Huhn" <lb.github@lisbethmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Include amdsmi python package as a dependency for vllm.
Date: Thu, 27 Mar 2025 23:56:47 +0000
Message-ID: <393864.patch.583beb7400a3@nixpkgs.nixlore.dev>
In-Reply-To: <393864@nixpkgs.nixlore.dev>
References: <393864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393864/commits/583beb7400a30bc1d042036090fde4351daf02c5
X-GitHub-Login: volfyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vllm/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 4b5e208f7d57..67ef3c3b4730 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -58,6 +58,7 @@
   depyf,
   opencv-python-headless,
   python-multipart,
+  python-amdsmi,
 
   awscli,
   boto3,
@@ -118,6 +119,7 @@ let
       rocm-runtime
       clr.icd
       hipify
+      amdsmi
     ];
 
     # Fix `setuptools` not being found
@@ -413,6 +415,9 @@ buildPythonPackage rec {
     ++ lib.optionals cudaSupport [
       cupy
       pynvml
+    ]
+    ++ lib.optionals rocmSupport [
+      python-amdsmi
     ];
 
   dontUseCmakeConfigure = true;
@@ -476,6 +481,12 @@ buildPythonPackage rec {
   # updates the cutlass fetcher instead
   passthru.skipBulkUpdate = true;
 
+  postFixup =
+    # expose runtime libraries necessary to use the gpu
+    lib.optionalString rocmSupport ''
+      wrapProgram "$out/bin/vllm" --set-default ROCM_PATH '${rocmtoolkit_joined}'
+    '';
+
   meta = with lib; {
     description = "High-throughput and memory-efficient inference and serving engine for LLMs";
     changelog = "https://github.com/vllm-project/vllm/releases/tag/v${version}";
