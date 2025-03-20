From: "uncenter" <uncenter@uncenter.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] tree-sitter: fix webUISupport
Date: Thu, 20 Mar 2025 20:37:49 +0000
Message-ID: <391655.patch.393793af0425@nixpkgs.nixlore.dev>
In-Reply-To: <391655@nixpkgs.nixlore.dev>
References: <391655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391655/commits/393793af0425ca422f3b24d1134bc2e7aa323a2e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/default.nix       | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index b60d48a6430a..8a52e28fb938 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -8,6 +8,8 @@
   which,
   rustPlatform,
   emscripten,
+  openssl,
+  pkg-config,
   callPackage,
   linkFarm,
   substitute,
@@ -173,8 +175,17 @@ rustPlatform.buildRustPackage {
   useFetchCargoVendor = true;
   cargoHash = "sha256-YaXeApg0U97Bm+kBdFdmfnkgg9GBxxYdaDzgCVN2sbY=";
 
-  buildInputs = [ installShellFiles ];
-  nativeBuildInputs = [ which ] ++ lib.optionals webUISupport [ emscripten ];
+  buildInputs =
+    [ installShellFiles ]
+    ++ lib.optionals webUISupport [
+      openssl
+    ];
+  nativeBuildInputs =
+    [ which ]
+    ++ lib.optionals webUISupport [
+      emscripten
+      pkg-config
+    ];
 
   patches = lib.optionals (!webUISupport) [
     (substitute {
@@ -193,7 +204,7 @@ rustPlatform.buildRustPackage {
   preBuild = lib.optionalString webUISupport ''
     mkdir -p .emscriptencache
     export EM_CACHE=$(pwd)/.emscriptencache
-    bash ./script/build-wasm --debug
+    cargo run --package xtask -- build-wasm --debug
   '';
 
   postInstall =
