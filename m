From: "Will Owens" <ghthor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tabby: 0.11.0 -> 0.14.0
Date: Tue, 01 Oct 2024 16:24:11 +0000
Message-ID: <345724.patch.c6fda478ae7b@nixpkgs.nixlore.dev>
In-Reply-To: <345724@nixpkgs.nixlore.dev>
References: <345724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345724/commits/c6fda478ae7b4f4bb26466d3a05ab9cb3e6c0a27
X-GitHub-Login: ghthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.11.0 was broken due to llama-cpp updates and fixing 0.11 was not going
to work. Thus updating tabby to 0.14.0 which doesn't perform linking
with llama-cpp and instead supervises a llama-server was the best way
forward.
---
 pkgs/by-name/ta/tabby/package.nix | 87 +++++++++++--------------------
 1 file changed, 30 insertions(+), 57 deletions(-)

diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
index 10f0de7d787d..4bf01be933e1 100644
--- a/pkgs/by-name/ta/tabby/package.nix
+++ b/pkgs/by-name/ta/tabby/package.nix
@@ -13,8 +13,8 @@
 , protobuf
 
 , llama-cpp
+, makeWrapper
 
-, autoAddDriverRunpath
 , cudaSupport ? config.cudaSupport
 , cudaPackages ? { }
 
@@ -36,8 +36,7 @@ let
   # https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/ollama/default.nix
 
   pname = "tabby";
-  version = "0.11.1";
-
+  version = "0.14.0";
 
   availableAccelerations = flatten [
     (optional cudaSupport "cuda")
@@ -81,77 +80,62 @@ let
   enableVulkan = validAccel && (featureDevice == "vulkan") && (warnIfNotLinux "vulkan");
   enableMetal = validAccel && (featureDevice == "metal") && (warnIfNotDarwinAarch64 "metal");
 
-  # We have to use override here because tabby doesn't actually tell llama-cpp
-  # to use a specific device type as it is relying on llama-cpp only being
-  # built to use one type of device.
-  #
-  # See: https://github.com/TabbyML/tabby/blob/v0.11.1/crates/llama-cpp-bindings/include/engine.h#L20
-  #
-  llamacppPackage = (llama-cpp.override {
+  # Ensuring llama-cpp is built with expected acceleration
+  llamacppPackage = llama-cpp.override {
     rocmSupport = enableRocm;
     cudaSupport = enableCuda;
     metalSupport = enableMetal;
     vulkanSupport = enableVulkan;
-  }).overrideAttrs {
-    version = "2717";
-    src = fetchFromGitHub {
-      owner = "ggerganov";
-      repo = "llama.cpp";
-      rev = "refs/tags/b2717";
-      hash = "sha256-qqmSGOQoZy1JquZtgLPi2SoJ5hkLQcLBj6QldICLZIA=";
-    };
   };
 
   # TODO(ghthor): some of this can be removed
-  darwinBuildInputs = [ llamaccpPackage ]
-  ++ optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [
+  darwinBuildInputs = optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
     Foundation
     Accelerate
     CoreVideo
     CoreGraphics
-  ]
-  ++ optionals enableMetal [ Metal MetalKit ]);
+  ]);
 
-  cudaBuildInputs = [ llamacppPackage ];
-  rocmBuildInputs = [ llamacppPackage ];
-  vulkanBuildInputs = [ llamacppPackage ];
+  # TODO(ghthor): support linux aarch64
+  buildTarget = if stdenv.isDarwin then "aarch64-apple-darwin" else "x86_64-unknown-linux-gnu";
 
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
   inherit featureDevice;
+  inherit buildTarget;
 
   src = fetchFromGitHub {
     owner = "TabbyML";
     repo = "tabby";
     rev = "v${version}";
-    hash = "sha256-OgAE526aW3mVqf6fVmBmL5/B4gH9B54QLEITQk9Kgsg=";
-    fetchSubmodules = true;
+    hash = "sha256-NA+Shkn+m5yZh9kOkvt+280JvFykReMrz7R0OP5x3AA=";
+    fetchSubmodules = false;
   };
 
   cargoLock = {
     lockFile = fetchurl {
       url = "https://raw.githubusercontent.com/TabbyML/tabby/v${version}/Cargo.lock";
-      hash = "sha256-fePXAEypmcaAEih6geKonl14mnUNGsf1ofjILoJ2UrQ=";
+      hash = "sha256-BWGaapDmCmzlK1XsXJ8ZE6X1FC4NqRJSWVk4EC5LWtc=";
     };
     outputHashes = {
-      "apalis-0.5.1" = "sha256-hGvVuSy32lSTR5DJdiyf8q1sXbIeuLSGrtyq6m2QlUQ=";
-      "tree-sitter-c-0.20.6" = "sha256-Etl4s29YSOxiqPo4Z49N6zIYqNpIsdk/Qd0jR8jdvW4=";
-      "tree-sitter-cpp-0.20.3" = "sha256-UrQ48CoUMSHmlHzOMu22c9N4hxJtHL2ZYRabYjf5byA=";
-      "tree-sitter-solidity-0.0.3" = "sha256-b+LthCf+g19sjKeNgXZmUV0RNi94O3u0WmXfgKRpaE0=";
+      "ollama-rs-0.1.9" = "sha256-d6sKUxc8VQbRkVqMOeNFqDdKesq5k32AQShK67y2ssg=";
+      "oneshot-0.1.6" = "sha256-PmYuHuNTqToMyMHPRFDUaHUvFkVftx9ZCOBwXj+4Hc4=";
+      "ownedbytes-0.7.0" = "sha256-p0+ohtW0VLmfDTZw/LfwX2gYfuYuoOBcE+JsguK7Wn8=";
+      "tantivy-0.23.0" = "sha256-p0+ohtW0VLmfDTZw/LfwX2gYfuYuoOBcE+JsguK7Wn8=";
+      "tree-sitter-c-0.21.3" = "sha256-ucbHLS2xyGo1uyKZv/K1HNXuMo4GpTY327cgdVS9F3c=";
+      "tree-sitter-cpp-0.22.1" = "sha256-3akSuQltFMF6I32HwRU08+Hcl9ojxPGk2ZuOX3gAObw=";
+      "tree-sitter-solidity-1.2.6" = "sha256-S00hdzMoIccPYBEvE092/RIMnG8YEnDGk6GJhXlr4ng=";
     };
   };
 
   # https://github.com/TabbyML/tabby/blob/v0.7.0/.github/workflows/release.yml#L39
   cargoBuildFlags = [
+    "--no-default-features"
+    "--features" "prod"
     "--release"
+    "--target" buildTarget
     "--package" "tabby"
-  ] ++ optionals enableRocm [
-    "--features" "rocm"
-  ] ++ optionals enableCuda [
-    "--features" "cuda"
-  ] ++ optionals enableVulkan [
-    "--features vulkan"
   ];
 
   OPENSSL_NO_VENDOR = 1;
@@ -160,35 +144,24 @@ rustPlatform.buildRustPackage {
     pkg-config
     protobuf
     git
-  ] ++ optionals enableCuda [
-    autoAddDriverRunpath
+    makeWrapper
   ];
 
   buildInputs = [ openssl ]
-  ++ optionals stdenv.hostPlatform.isDarwin darwinBuildInputs
-  ++ optionals enableCuda cudaBuildInputs
-  ++ optionals enableRocm rocmBuildInputs
-  ++ optionals enableVulkan vulkanBuildInputs
+  ++ optionals stdenv.isDarwin darwinBuildInputs
   ;
 
-  env.LLAMA_CPP_LIB = "${lib.getLib llamacppPackage}/lib";
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/TabbyML/tabby/compare/v0.11.1...ghthor:tabby:dylink-llama-cpp.patch";
-      sha256 = "sha256-piNWtxBAC30eV6ycNnpa0fWDZajYNwKqc4J3yk+7wQE=";
-    })
-  ];
-
   # Fails with:
   # file cannot create directory: /var/empty/local/lib64/cmake/Llama
   doCheck = false;
 
   passthru.updateScript = nix-update-script { };
 
-  postPatch = ''
-    [ -f  crates/tabby-inference/src/chat.rs ] || exit 1
-    sed -i 's|default = "0.1"|default = "0.75"|g' crates/tabby-inference/src/chat.rs
-    sed -i 's|default = "0.1"|default = "0.4"|g' crates/tabby-inference/src/lib.rs
+  patches = [ ];
+
+  postInstall = ''
+    wrapProgram $out/bin/tabby \
+      --prefix PATH : ${lib.makeBinPath [ llamacppPackage ]}
   '';
 
   meta = with lib; {
@@ -198,6 +171,6 @@ rustPlatform.buildRustPackage {
     mainProgram = "tabby";
     license = licenses.asl20;
     maintainers = [ maintainers.ghthor ];
-    broken = stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isAarch64;
+    broken = (stdenv.isDarwin && !stdenv.isAarch64) || (stdenv.isLinux && stdenv.isAarch64);
   };
 }
