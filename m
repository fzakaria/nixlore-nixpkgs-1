From: "Tim Matras" <matras.tim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtorch-bin: 2.5.0 -> 2.7.0
Date: Sun, 01 Jun 2025 10:35:16 +0000
Message-ID: <412902.patch.3554eb308f6a@nixpkgs.nixlore.dev>
In-Reply-To: <412902@nixpkgs.nixlore.dev>
References: <412902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412902/commits/3554eb308f6a2a44bbed7f24dd953d0d1cbcf850
X-GitHub-Login: Artewald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/libtorch/bin.nix   |  2 +-
 .../science/math/libtorch/binary-hashes.nix   | 20 +++++++++----------
 .../science/math/libtorch/prefetch.sh         |  2 +-
 3 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/science/math/libtorch/bin.nix b/pkgs/development/libraries/science/math/libtorch/bin.nix
index 5118017b247d..33241815ee4c 100644
--- a/pkgs/development/libraries/science/math/libtorch/bin.nix
+++ b/pkgs/development/libraries/science/math/libtorch/bin.nix
@@ -20,7 +20,7 @@ let
   # this derivation. However, we should ensure on version bumps
   # that the CUDA toolkit for `passthru.tests` is still
   # up-to-date.
-  version = "2.5.0";
+  version = "2.7.0";
   device = if cudaSupport then "cuda" else "cpu";
   srcs = import ./binary-hashes.nix version;
   unavailable = throw "libtorch is not available for this platform";
diff --git a/pkgs/development/libraries/science/math/libtorch/binary-hashes.nix b/pkgs/development/libraries/science/math/libtorch/binary-hashes.nix
index 9d6e860e3d0b..d806c201d84c 100644
--- a/pkgs/development/libraries/science/math/libtorch/binary-hashes.nix
+++ b/pkgs/development/libraries/science/math/libtorch/binary-hashes.nix
@@ -1,20 +1,20 @@
 version:
 builtins.getAttr version {
-  "2.5.0" = {
+  "2.7.0" = {
     aarch64-darwin-cpu = {
-      name = "libtorch-macos-arm64-2.5.0.zip";
-      url = "https://download.pytorch.org/libtorch/cpu/libtorch-macos-arm64-2.5.0.zip";
-      hash = "sha256-4d9YKUuvAESBeG/WCUsQfEHwdB2z34grnlwWslj4970=";
+      name = "libtorch-macos-arm64-2.7.0.zip";
+      url = "https://download.pytorch.org/libtorch/cpu/libtorch-macos-arm64-2.7.0.zip";
+      sha256 = "1maj742qr4kvzlky8syg3n72xp2hqsskpfh7dwmx3986wj4m9hlr";
     };
     x86_64-linux-cpu = {
-      name = "libtorch-cxx11-abi-shared-with-deps-2.5.0-cpu.zip";
-      url = "https://download.pytorch.org/libtorch/cpu/libtorch-cxx11-abi-shared-with-deps-2.5.0%2Bcpu.zip";
-      hash = "sha256-gUzPhc4Z8rTPhIm89pPoLP0Ww17ono+/xgMW46E/Tro=";
+      name = "libtorch-cxx11-abi-shared-with-deps-2.7.0-cpu.zip";
+      url = "https://download.pytorch.org/libtorch/cpu/libtorch-cxx11-abi-shared-with-deps-2.7.0%2Bcpu.zip";
+      sha256 = "0cvj3yajx9ysy4ych9y1qib2m0z618fwydac8l1r839lw59hq4gi";
     };
     x86_64-linux-cuda = {
-      name = "libtorch-cxx11-abi-shared-with-deps-2.5.0-cu124.zip";
-      url = "https://download.pytorch.org/libtorch/cu124/libtorch-cxx11-abi-shared-with-deps-2.5.0%2Bcu124.zip";
-      hash = "sha256-UaX47GAwyZ6UmzgY85TeAHmy3u52pBHhiyM5NAz7ens=";
+      name = "libtorch-cxx11-abi-shared-with-deps-2.7.0-cu128.zip";
+      url = "https://download.pytorch.org/libtorch/cu128/libtorch-cxx11-abi-shared-with-deps-2.7.0%2Bcu128.zip";
+      sha256 = "1is5g23i2plmfg6lvpqcbnkmwzxn3lxyygklrcsasj762qckmmyr";
     };
   };
 }
diff --git a/pkgs/development/libraries/science/math/libtorch/prefetch.sh b/pkgs/development/libraries/science/math/libtorch/prefetch.sh
index d8680d3a60cf..d64cc7c1a22a 100755
--- a/pkgs/development/libraries/science/math/libtorch/prefetch.sh
+++ b/pkgs/development/libraries/science/math/libtorch/prefetch.sh
@@ -6,7 +6,7 @@ set -eou pipefail
 version=$1
 
 bucket="https://download.pytorch.org/libtorch"
-CUDA_VERSION=cu124
+CUDA_VERSION=cu128
 
 url_and_key_list=(
   "aarch64-darwin-cpu $bucket/cpu/libtorch-macos-arm64-${version}.zip libtorch-macos-arm64-${version}.zip"
