From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.safetensors: 0.4.4 -> 0.4.5
Date: Sat, 07 Sep 2024 07:09:53 +0000
Message-ID: <340262.patch.7adf21bd3e32@nixpkgs.nixlore.dev>
In-Reply-To: <340262@nixpkgs.nixlore.dev>
References: <340262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340262/commits/7adf21bd3e32de72143080f1afa325d85fc74c22
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/safetensors/compare/refs/tags/v0.4.4...v0.4.5

Changelog: https://github.com/huggingface/safetensors/releases/tag/v0.4.5
---
 .../python-modules/safetensors/default.nix    | 29 ++++++++++---------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/safetensors/default.nix b/pkgs/development/python-modules/safetensors/default.nix
index 9d818bb3808d..7228a840d668 100644
--- a/pkgs/development/python-modules/safetensors/default.nix
+++ b/pkgs/development/python-modules/safetensors/default.nix
@@ -1,48 +1,51 @@
 {
-  stdenv,
   lib,
+  stdenv,
   buildPythonPackage,
-  cargo,
   fetchFromGitHub,
+  rustPlatform,
+
+  # nativeBuildInputs
+  cargo,
+  rustc,
+  setuptools-rust,
+
+  # buildInputs
+  libiconv,
+
+  # tests
   h5py,
   numpy,
-  pythonOlder,
   pytestCheckHook,
-  rustc,
-  rustPlatform,
-  setuptools-rust,
   torch,
-  libiconv,
 }:
 
 buildPythonPackage rec {
   pname = "safetensors";
-  version = "0.4.4";
+  version = "0.4.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "safetensors";
     rev = "refs/tags/v${version}";
-    hash = "sha256-7tJeWs7kodK4Su8EaCjBuuWoMb93Ty3uiBrHZHdeTJc=";
+    hash = "sha256-gr4hBbecaGHaoNhRQQXWfLfNB0/wQPKftSiTnGgngog=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     sourceRoot = "${src.name}/bindings/python";
-    hash = "sha256-Frcru/GGWHDxd027mvjJu3iR30KO2ddpPz54kGD6mjc=";
+    hash = "sha256-zDXzEVvmJF1dEVUFGBc3losr9U1q/qJCjNFkdJ/pCd4=";
   };
 
   sourceRoot = "${src.name}/bindings/python";
 
   nativeBuildInputs = [
-    setuptools-rust
     cargo
     rustc
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
+    setuptools-rust
   ];
 
   buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
