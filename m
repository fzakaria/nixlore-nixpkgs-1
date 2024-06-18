From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doc/packages/python-tree-sitter: add documentation
Date: Tue, 18 Jun 2024 13:33:48 +0000
Message-ID: <320783.patch.7b1f63b03358@nixpkgs.nixlore.dev>
In-Reply-To: <320783@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783/commits/7b1f63b03358dbe7e79f53010036e48a6b00056e
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packages/index.md                      |  1 +
 doc/packages/python-tree-sitter.section.md | 52 ++++++++++++++++++++++
 doc/redirects.json                         |  3 ++
 3 files changed, 56 insertions(+)
 create mode 100644 doc/packages/python-tree-sitter.section.md

diff --git a/doc/packages/index.md b/doc/packages/index.md
index 35bb6c1fe4ff..5484ac4400df 100644
--- a/doc/packages/index.md
+++ b/doc/packages/index.md
@@ -24,6 +24,7 @@ etc-files.section.md
 nginx.section.md
 opengl.section.md
 shell-helpers.section.md
+python-tree-sitter.section.md
 steam.section.md
 cataclysm-dda.section.md
 urxvt.section.md
diff --git a/doc/packages/python-tree-sitter.section.md b/doc/packages/python-tree-sitter.section.md
new file mode 100644
index 000000000000..e314e4f18f15
--- /dev/null
+++ b/doc/packages/python-tree-sitter.section.md
@@ -0,0 +1,52 @@
+# Python Tree Sitter {#python-tree-sitter}
+
+[Tree Sitter](https://tree-sitter.github.io/tree-sitter/) is a framework for building grammars for programming languages. It generates and uses syntax trees from source files, which are useful for code analysis, tooling, and syntax highlighting.
+
+Python bindings for Tree Sitter grammars are provided through the [py-tree-sitter](https://github.com/tree-sitter/py-tree-sitter) module. The Nix package `python3Packages.tree-sitter-grammars` provides pre-built grammars for various languages.
+
+For example, to experiment with the Rust grammar, you can create a shell environment with the following configuration:
+
+```nix
+{ pkgs ? <nixpkgs> {} }:
+
+pkgs.mkShell {
+  name = "py-tree-sitter-dev-shell";
+
+  buildInputs = with pkgs; [
+    (python3.withPackages (ps: with ps; [
+      tree-sitter
+      tree-sitter-grammars.tree-sitter-rust
+    ]))
+  ];
+}
+```
+
+Once inside the shell, the following Python code demonstrates how to parse a Rust code snippet:
+
+```python
+# Import the Tree Sitter library and Rust grammar
+import tree_sitter
+import tree_sitter_rust
+
+# Load the Rust grammar and initialize the parser
+rust = tree_sitter.Language(tree_sitter_rust.language())
+parser = tree_sitter.Parser(rust)
+
+# Parse a Rust snippet
+tree = parser.parse(
+    bytes(
+        """
+        fn main() {
+          println!("Hello, world!");
+        }
+        """,
+        "utf8"
+    )
+)
+
+# Display the resulting syntax tree
+print(tree.root_node)
+```
+
+The `tree_sitter_rust.language()` function references the Rust grammar loaded in the Nix shell. The resulting tree allows you to inspect the structure of the code programmatically.
+
diff --git a/doc/redirects.json b/doc/redirects.json
index 2c44eb3ed4a9..733302cc36e0 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -50,6 +50,9 @@
   "chap-packageconfig": [
     "index.html#chap-packageconfig"
   ],
+  "python-tree-sitter": [
+    "index.html#python-tree-sitter"
+  ],
   "sec-allow-broken": [
     "index.html#sec-allow-broken"
   ],
