From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pre-commit.tests: fix the eval
Date: Sat, 11 Jan 2025 08:01:13 +0000
Message-ID: <372859.patch.f0204274d3a7@nixpkgs.nixlore.dev>
In-Reply-To: <372859@nixpkgs.nixlore.dev>
References: <372859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372859/commits/f0204274d3a7dd3153d99bf50f322ba5e75dc3a3
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the fix the eval fails as:

    $ nix build --no-link -f. pre-commit.tests
    error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at lib/customisation.nix:304:7:
          303|     if missingArgs == { } then
          304|       makeOverridable f allArgs
             |       ^
          305|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … while evaluating a branch condition
         at lib/customisation.nix:171:7:
          170|       in
          171|       if isAttrs result then
             |       ^
          172|         result

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'anonymous lambda' called with unexpected argument 'git'
       at pkgs/by-name/pr/pre-commit/tests.nix:1:1:
            1| {
             | ^
            2|   gitMinimal,
---
 pkgs/by-name/pr/pre-commit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index 334ab8816faf..cd76cf379845 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -176,7 +176,7 @@ buildPythonApplication rec {
   ];
 
   passthru.tests = callPackage ./tests.nix {
-    inherit git pre-commit;
+    inherit gitMinimal pre-commit;
   };
 
   meta = with lib; {
