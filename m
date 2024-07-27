From: "Juuso Haavisto" <juuso@ponkila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: copy webUI assets to $out/lib
Date: Sat, 27 Jul 2024 17:08:25 +0000
Message-ID: <330463.patch.64af4cf659f5@nixpkgs.nixlore.dev>
In-Reply-To: <330463@nixpkgs.nixlore.dev>
References: <330463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330463/commits/64af4cf659f5b6aafba0beab0322f5a24310573c
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/tree-sitter/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index 6e3390103b34..59283db183da 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -149,6 +149,10 @@ rustPlatform.buildRustPackage {
     PREFIX=$out make install
     ${lib.optionalString (!enableShared) "rm $out/lib/*.so{,.*}"}
     ${lib.optionalString (!enableStatic) "rm $out/lib/*.a"}
+    ${lib.optionalString webUISupport ''
+      cp lib/binding_web/tree-sitter.js $out/lib
+      cp lib/binding_web/tree-sitter.wasm $out/lib
+    ''}
   '';
 
   # test result: FAILED. 120 passed; 13 failed; 0 ignored; 0 measured; 0 filtered out
