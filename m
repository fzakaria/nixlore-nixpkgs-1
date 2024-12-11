From: "Riley Bruins" <ribru17@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: add shell completions
Date: Wed, 11 Dec 2024 07:31:12 +0000
Message-ID: <364155.patch.1e284fa5382a@nixpkgs.nixlore.dev>
In-Reply-To: <364155@nixpkgs.nixlore.dev>
References: <364155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364155/commits/1e284fa5382adc67d071b256dcfc16e9c49da81d
X-GitHub-Login: ribru17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds shell completions for `bash`, `fish`, and `zsh`. Tree-sitter also
supports `elvish` and `powershell`, and will support `nushell` in the
next release.

Note that I have only tested the bash completions!
---
 pkgs/development/tools/parsing/tree-sitter/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index aa876a4d29dd..ec9f973f81b7 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -5,6 +5,7 @@
 , nix-update-script
 , runCommand
 , which
+, installShellFiles
 , rustPlatform
 , emscripten
 , Security
@@ -116,7 +117,7 @@ rustPlatform.buildRustPackage {
   buildInputs =
     lib.optionals stdenv.hostPlatform.isDarwin [ Security CoreServices ];
   nativeBuildInputs =
-    [ which ]
+    [ which installShellFiles ]
     ++ lib.optionals webUISupport [ emscripten ];
 
   patches = lib.optionals webUISupport [
@@ -150,6 +151,11 @@ rustPlatform.buildRustPackage {
     PREFIX=$out make install
     ${lib.optionalString (!enableShared) "rm $out/lib/*.so{,.*}"}
     ${lib.optionalString (!enableStatic) "rm $out/lib/*.a"}
+  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd tree-sitter \
+      --bash <($out/bin/tree-sitter complete --shell bash) \
+      --fish <($out/bin/tree-sitter complete --shell fish) \
+      --zsh <($out/bin/tree-sitter complete --shell zsh)
   '';
 
   # test result: FAILED. 120 passed; 13 failed; 0 ignored; 0 measured; 0 filtered out
