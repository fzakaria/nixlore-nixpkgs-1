From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tokenizers: 0.21.2 -> 0.21.3
Date: Fri, 04 Jul 2025 20:45:28 +0000
Message-ID: <422520.patch.d987228eafc9@nixpkgs.nixlore.dev>
In-Reply-To: <422520@nixpkgs.nixlore.dev>
References: <422520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422520/commits/d987228eafc9e9cacb02021295380b2c0eaa5e10
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/huggingface/tokenizers/compare/v0.21.2...v0.21.3

Changelog:
https://github.com/huggingface/tokenizers/releases/tag/v0.21.3
---
 .../python-modules/tokenizers/Cargo.lock      | 12 +++++-----
 .../python-modules/tokenizers/default.nix     | 24 +++----------------
 2 files changed, 9 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/tokenizers/Cargo.lock b/pkgs/development/python-modules/tokenizers/Cargo.lock
index 165fc03a65ff..f03afca9b75f 100644
--- a/pkgs/development/python-modules/tokenizers/Cargo.lock
+++ b/pkgs/development/python-modules/tokenizers/Cargo.lock
@@ -95,9 +95,9 @@ checksum = "1b8e56985ec62d17e9c1001dc89c88ecd7dc08e47eba5ec7c29c7b5eeecde967"
 
 [[package]]
 name = "bumpalo"
-version = "3.18.1"
+version = "3.19.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "793db76d6187cd04dff33004d8e6c9cc4e05cd330500379d2394209271b4aeee"
+checksum = "46c5e41b57b8bba42a04676d81cb89e9ee8e859a1a66f80a5a72e1cb76b34d43"
 
 [[package]]
 name = "castaway"
@@ -110,9 +110,9 @@ dependencies = [
 
 [[package]]
 name = "cc"
-version = "1.2.27"
+version = "1.2.28"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "d487aa071b5f64da6f19a3e848e3578944b726ee5a4854b82172f02aa876bfdc"
+checksum = "4ad45f4f74e4e20eaa392913b7b33a7091c87e59628f4dd27888205ad888843c"
 dependencies = [
  "shlex",
 ]
@@ -983,7 +983,7 @@ dependencies = [
 
 [[package]]
 name = "tokenizers"
-version = "0.21.2"
+version = "0.21.4-dev.0"
 dependencies = [
  "ahash",
  "aho-corasick",
@@ -1015,7 +1015,7 @@ dependencies = [
 
 [[package]]
 name = "tokenizers-python"
-version = "0.21.2"
+version = "0.21.4-dev.0"
 dependencies = [
  "ahash",
  "env_logger",
diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
index ec5c76768f20..3238d04dc860 100644
--- a/pkgs/development/python-modules/tokenizers/default.nix
+++ b/pkgs/development/python-modules/tokenizers/default.nix
@@ -75,40 +75,22 @@ let
 in
 buildPythonPackage rec {
   pname = "tokenizers";
-  version = "0.21.2";
+  version = "0.21.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "tokenizers";
     tag = "v${version}";
-    hash = "sha256-HO7Zg/yLY6yxjOo5Jf6Iu2zCreCyv7IaNrWtBKrspqQ=";
+    hash = "sha256-8z1jgH0Nj7D+joN42AA2ORNSLvcfWiYHn4dpTq1HWB0=";
   };
 
-  # Cargo.lock shipped with 0.21.2 is invalid:
-  # error: no matching package found
-  # searched package name: `ahash`
-  # perhaps you meant:      wasi
-  # location searched: directory source `/build/tokenizers-0.21.2-vendor` (which is replacing registry `crates-io`)
-  # required by package `tokenizers-python v0.21.2 (/build/source/bindings/python)`
-  #
-  # Hence, I (@GaetanLepage) re-generated the lockfile and embedded it here for now.
-  # TODO: Try to switch back to `rustPlatform.fetchCargoVendor` at the next release.
   postPatch = ''
-    ln -sf '${./Cargo.lock}' Cargo.lock
+    ln -s ${./Cargo.lock} Cargo.lock
   '';
   cargoDeps = rustPlatform.importCargoLock {
     lockFile = ./Cargo.lock;
   };
-  # cargoDeps = rustPlatform.fetchCargoVendor {
-  #   inherit
-  #     pname
-  #     version
-  #     src
-  #     sourceRoot
-  #     ;
-  #   hash = "sha256-EKiHjcXUjU8CWe2CB2EgAQlRcZebwe4EpD7P8lWbCjw=";
-  # };
 
   sourceRoot = "${src.name}/bindings/python";
 
