From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.safetensors: 0.5.2 -> 0.5.3
Date: Wed, 26 Feb 2025 09:30:37 +0000
Message-ID: <385210.patch.cdf29635ffee@nixpkgs.nixlore.dev>
In-Reply-To: <385210@nixpkgs.nixlore.dev>
References: <385210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385210/commits/cdf29635ffee70f07a568e9165968a6e29053511
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/safetensors/compare/v0.5.2...v0.5.3

Changelog:
https://github.com/huggingface/safetensors/releases/tag/v0.5.3
---
 .../python-modules/safetensors/default.nix        | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/safetensors/default.nix b/pkgs/development/python-modules/safetensors/default.nix
index 2a5e5648765d..eb7d1b502d91 100644
--- a/pkgs/development/python-modules/safetensors/default.nix
+++ b/pkgs/development/python-modules/safetensors/default.nix
@@ -5,11 +5,6 @@
   fetchFromGitHub,
   rustPlatform,
 
-  # nativeBuildInputs
-  cargo,
-  rustc,
-  setuptools-rust,
-
   # tests
   h5py,
   numpy,
@@ -29,20 +24,16 @@ buildPythonPackage rec {
     hash = "sha256-dtHHLiTgrg/a/SQ/Z1w0BsuFDClgrMsGiSTCpbJasUs=";
   };
 
+  sourceRoot = "${src.name}/bindings/python";
+
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit src;
-    sourceRoot = "${src.name}/bindings/python";
+    inherit pname src sourceRoot;
     hash = "sha256-hjV2cfS/0WFyAnATt+A8X8sQLzQViDzkNI7zN0ltgpU=";
   };
 
-  sourceRoot = "${src.name}/bindings/python";
-
   nativeBuildInputs = [
-    cargo
-    rustc
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
-    setuptools-rust
   ];
 
   nativeCheckInputs = [
