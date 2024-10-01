From: "Will Owens" <ghthor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tabby: replace commited path w/ remote loaded patch
Date: Tue, 01 Oct 2024 16:24:10 +0000
Message-ID: <345724.patch.68683c4e5198@nixpkgs.nixlore.dev>
In-Reply-To: <345724@nixpkgs.nixlore.dev>
References: <345724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345724/commits/68683c4e5198d4e030d96341b64d7eb7e0ff2b2b
X-GitHub-Login: ghthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...ild-use-nix-native-llama-cpp-package.patch | 38 -------------------
 pkgs/by-name/ta/tabby/package.nix             |  8 +++-
 2 files changed, 7 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/ta/tabby/0001-nix-build-use-nix-native-llama-cpp-package.patch

diff --git a/pkgs/by-name/ta/tabby/0001-nix-build-use-nix-native-llama-cpp-package.patch b/pkgs/by-name/ta/tabby/0001-nix-build-use-nix-native-llama-cpp-package.patch
deleted file mode 100644
index 57a9060606fe..000000000000
--- a/pkgs/by-name/ta/tabby/0001-nix-build-use-nix-native-llama-cpp-package.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-From f5df3d739a56b42c2544f9c1901a1febc383ca01 Mon Sep 17 00:00:00 2001
-From: Will Owens <ghthor@gmail.com>
-Date: Wed, 24 Apr 2024 10:28:10 -0400
-Subject: [PATCH] nix-build: use nix native llama-cpp package
-
----
- crates/llama-cpp-bindings/build.rs | 11 ++---------
- 1 file changed, 2 insertions(+), 9 deletions(-)
-
-diff --git a/crates/llama-cpp-bindings/build.rs b/crates/llama-cpp-bindings/build.rs
-index 8c0da8a7..d55e5a9f 100644
---- a/crates/llama-cpp-bindings/build.rs
-+++ b/crates/llama-cpp-bindings/build.rs
-@@ -3,19 +3,12 @@ use std::{env, path::Path};
- use cmake::Config;
- 
- fn main() {
--    const LLAMA_CMAKE_PATH: &str = "llama.cpp/CMakeLists.txt";
--
--    assert!(
--        Path::new(LLAMA_CMAKE_PATH).exists(),
--        "Please init submodules with `git submodule update --init --recursive` and try again"
--    );
--
-     println!("cargo:rerun-if-changed=include/engine.h");
-     println!("cargo:rerun-if-changed=src/engine.cc");
-+    println!("cargo:rustc-link-search=native={}", env::var("LLAMA_CPP_LIB").unwrap());
-     println!("cargo:rustc-link-lib=llama");
--    println!("cargo:rustc-link-lib=ggml_static");
-+    println!("cargo:rustc-link-lib=ggml_shared");
- 
--    build_llama_cpp();
-     build_cxx_binding();
- }
- 
--- 
-2.44.0
-
diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
index 92b4f127ecdb..10f0de7d787d 100644
--- a/pkgs/by-name/ta/tabby/package.nix
+++ b/pkgs/by-name/ta/tabby/package.nix
@@ -5,6 +5,7 @@
 , nix-update-script
 , stdenv
 , fetchurl
+, fetchpatch
 
 , git
 , openssl
@@ -171,7 +172,12 @@ rustPlatform.buildRustPackage {
   ;
 
   env.LLAMA_CPP_LIB = "${lib.getLib llamacppPackage}/lib";
-  patches = [ ./0001-nix-build-use-nix-native-llama-cpp-package.patch ];
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/TabbyML/tabby/compare/v0.11.1...ghthor:tabby:dylink-llama-cpp.patch";
+      sha256 = "sha256-piNWtxBAC30eV6ycNnpa0fWDZajYNwKqc4J3yk+7wQE=";
+    })
+  ];
 
   # Fails with:
   # file cannot create directory: /var/empty/local/lib64/cmake/Llama
