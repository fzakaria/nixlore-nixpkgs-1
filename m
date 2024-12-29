From: "Alice Carroll" <git@alice-carroll.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tree-sitter: install shell completions
Date: Sun, 29 Dec 2024 01:53:37 +0000
Message-ID: <368976.patch.c2b5e7ba67b2@nixpkgs.nixlore.dev>
In-Reply-To: <368976@nixpkgs.nixlore.dev>
References: <368976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368976/commits/c2b5e7ba67b25f2274c4335d89f3de61080b4ae9
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/default.nix         | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index e267b578ac7f..246b41cd171c 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -13,6 +13,7 @@
   linkFarm,
   substitute,
   CoreServices,
+  installShellFiles,
   enableShared ? !stdenv.hostPlatform.isStatic,
   enableStatic ? stdenv.hostPlatform.isStatic,
   webUISupport ? false,
@@ -172,10 +173,12 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-32CcOb5op+7QOgLSw+8rvMW3GjJ0jaQsryX5DiW+bIk=";
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    Security
-    CoreServices
-  ];
+  buildInputs =
+    [ installShellFiles ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      Security
+      CoreServices
+    ];
   nativeBuildInputs = [ which ] ++ lib.optionals webUISupport [ emscripten ];
 
   patches = lib.optionals webUISupport [
@@ -213,6 +216,10 @@ rustPlatform.buildRustPackage {
     PREFIX=$out make install
     ${lib.optionalString (!enableShared) "rm $out/lib/*.so{,.*}"}
     ${lib.optionalString (!enableStatic) "rm $out/lib/*.a"}
+    installShellCompletion --cmd tree-sitter \
+      --bash <("$out/bin/tree-sitter" complete --shell bash) \
+      --zsh <("$out/bin/tree-sitter" complete --shell zsh) \
+      --fish <("$out/bin/tree-sitter" complete --shell fish)
   '';
 
   # test result: FAILED. 120 passed; 13 failed; 0 ignored; 0 measured; 0 filtered out
