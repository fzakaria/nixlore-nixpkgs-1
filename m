From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] tree-sitter-langs: update_defaults.py checks for broken grammars
Date: Thu, 20 Mar 2025 09:09:21 +0000
Message-ID: <391520.patch.40f8ae14da24@nixpkgs.nixlore.dev>
In-Reply-To: <391520@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520/commits/40f8ae14da2491b7c78d667f1f8cd12cdbebc52b
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tree-sitter-langs/update-defaults.py            | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/update-defaults.py b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/update-defaults.py
index 128ce66dda8b..9738a1c8701d 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/update-defaults.py
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/update-defaults.py
@@ -41,6 +41,12 @@ def check_grammar_exists(nixpkgs: str, grammar: str) -> bool:
     )
 
 
+def check_grammar_broken(nixpkgs: str, grammar: str) -> bool:
+    return eval_expr(
+        nixpkgs, f'tree-sitter-grammars.{fmt_grammar(grammar)}.meta.broken'
+    )
+
+
 def build_attr(nixpkgs, attr: str) -> str:
     return (
         subprocess.run(
@@ -65,7 +71,12 @@ if __name__ == "__main__":
     for g in grammars:
         exists = check_grammar_exists(nixpkgs, g)
         if exists:
-            existing.append(fmt_grammar(g))
+            broken = check_grammar_broken(nixpkgs, g)
+            if not broken:
+                existing.append(fmt_grammar(g))
+            else:
+                sys.stderr.write("Grammar is broken: " + fmt_grammar(g) + "\n")
+                sys.stderr.flush()
         else:
             sys.stderr.write("Missing grammar: " + fmt_grammar(g) + "\n")
             sys.stderr.flush()
