From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: fix cross build
Date: Mon, 27 Jan 2025 15:43:43 +0000
Message-ID: <377333.patch.f0dae93284ea@nixpkgs.nixlore.dev>
In-Reply-To: <377333@nixpkgs.nixlore.dev>
References: <377333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377333/commits/f0dae93284ea4753be3591773134ce2b1962f583
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/default.nix     | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index fd10f7877a9d..21f1fe4214c8 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -12,6 +12,7 @@
   linkFarm,
   substitute,
   installShellFiles,
+  buildPackages,
   enableShared ? !stdenv.hostPlatform.isStatic,
   enableStatic ? stdenv.hostPlatform.isStatic,
   webUISupport ? false,
@@ -194,15 +195,24 @@ rustPlatform.buildRustPackage {
     bash ./script/build-wasm --debug
   '';
 
-  postInstall = ''
-    PREFIX=$out make install
-    ${lib.optionalString (!enableShared) "rm $out/lib/*.so{,.*}"}
-    ${lib.optionalString (!enableStatic) "rm $out/lib/*.a"}
-    installShellCompletion --cmd tree-sitter \
-      --bash <("$out/bin/tree-sitter" complete --shell bash) \
-      --zsh <("$out/bin/tree-sitter" complete --shell zsh) \
-      --fish <("$out/bin/tree-sitter" complete --shell fish)
-  '';
+  postInstall =
+    ''
+      PREFIX=$out make install
+      ${lib.optionalString (!enableShared) "rm $out/lib/*.so{,.*}"}
+      ${lib.optionalString (!enableStatic) "rm $out/lib/*.a"}
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd tree-sitter \
+        --bash <("$out/bin/tree-sitter" complete --shell bash) \
+        --zsh <("$out/bin/tree-sitter" complete --shell zsh) \
+        --fish <("$out/bin/tree-sitter" complete --shell fish)
+    ''
+    + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd tree-sitter \
+        --bash "${buildPackages.tree-sitter}"/share/bash-completion/completions/*.bash \
+        --zsh "${buildPackages.tree-sitter}"/share/zsh/site-functions/* \
+        --fish "${buildPackages.tree-sitter}"/share/fish/*/*
+    '';
 
   # test result: FAILED. 120 passed; 13 failed; 0 ignored; 0 measured; 0 filtered out
   doCheck = false;
