From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: fix build with webUISupport
Date: Fri, 14 Mar 2025 13:03:39 +0000
Message-ID: <389807.patch.0fbd4c4b778d@nixpkgs.nixlore.dev>
In-Reply-To: <389807@nixpkgs.nixlore.dev>
References: <389807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389807/commits/0fbd4c4b778dd6a747d2c02310554ba3dde12ae7
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/default.nix          | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index b60d48a6430a..82801aa5cdc9 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -5,9 +5,11 @@
   fetchFromGitHub,
   nix-update-script,
   runCommand,
+  symlinkJoin,
   which,
   rustPlatform,
   emscripten,
+  openssl,
   callPackage,
   linkFarm,
   substitute,
@@ -164,7 +166,13 @@ let
     );
 
   allGrammars = builtins.attrValues builtGrammars;
-
+  opensslAll = symlinkJoin {
+    name = "tree-sitter-openssl";
+    paths = [
+      openssl.dev
+      openssl.out
+    ];
+  };
 in
 rustPlatform.buildRustPackage {
   pname = "tree-sitter";
@@ -182,6 +190,8 @@ rustPlatform.buildRustPackage {
     })
   ];
 
+  env.OPENSSL_DIR = lib.optionalString webUISupport (builtins.toString opensslAll);
+
   postPatch = lib.optionalString webUISupport ''
     substituteInPlace cli/loader/src/lib.rs \
         --replace-fail 'let emcc_name = if cfg!(windows) { "emcc.bat" } else { "emcc" };' 'let emcc_name = "${lib.getExe' emscripten "emcc"}";'
@@ -193,7 +203,7 @@ rustPlatform.buildRustPackage {
   preBuild = lib.optionalString webUISupport ''
     mkdir -p .emscriptencache
     export EM_CACHE=$(pwd)/.emscriptencache
-    bash ./script/build-wasm --debug
+    cargo run --package xtask -- build-wasm --debug
   '';
 
   postInstall =
