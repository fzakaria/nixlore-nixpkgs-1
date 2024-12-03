From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Tue, 03 Dec 2024 15:35:32 +0000
Message-ID: <320783.c2514901215@nixpkgs.nixlore.dev>
In-Reply-To: <320783@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#issuecomment-2514901215
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello everyone, let's wrap this up.

**TLDR:**
- You can build all with: `NIXPKGS_ALLOW_BROKEN=1 NIXPKGS_ALLOW_BROKEN=1 nix-build -A python3Packages.tree-sitter-grammars -k.
`
- I've addressed most of the straightforward comments (e.g., adding comments and minor fixes).
- The generated code may look messy, but it's the best way to make all grammars in nixpkgs work.
- I agree testing is an issue; the provided tests give some information (e.g., it failed for `tree_sitter_nvim_org`) but it is not much.
- I've tried different approaches, and the best solution seems to be enabling tests directly in the `tree-sitter-grammars`.

**Generated Code:**  
With recent versions of tree-sitter, bindings are generated and incorporated into the project. For newer grammars, we could build bindings directly from the source without generating extra files. However, the tree-sitter ecosystem is sparse, and many grammars aren't up-to-date, so they lack bindings. A hybrid solution—generate bindings for old grammars and use direct source for newer ones—might work, but the time-to-benefit ratio might not justify it.

**Testing:**  
Testing is challenging because each grammar defines its own node identifiers in the parsed source tree, making it difficult to have a generic test. The default test checks if the binding can load a language, and tree-sitter has its own testing framework, but it's in Rust and compares code snippets to s-expressions.

I explored three approaches to incorporate tests into the Python modules:

1. **Enable `tree-sitter test` in the `grammar.nix` file (The one that I choose):**
    - This approach revealed broken grammars, which I flagged as broken.
    - I updated the Python script to test the grammar and automatically add the broken flag if the test fails.
2. **Use grammar tests as queries and check them against the root tree:**
    - This worked somewhat, but it's unreliable because the test language (s-expression-based) isn't the same as the query language, and some queries didn't work.
3. **Parse the test language and compare the Python tree with the s-expression:**
    - This approach could work but is too complex and not reliable enough. The test language has many features to implement, and sometimes the generated Python s-expression didn't match the expected s-expression, and I couldn't determine why.

**Usage**

To use the grammars in python, you can install them with (example with rust):

`NIX_PATH=nixpkgs=https://github.com/ngi-nix/nixpkgs/archive/treesitter-python-generated-grammars.tar.gz nix-shell -p 'python3.withPackages(ps : with ps; [ tree-sitter tree-sitter-grammars.tree-sitter-rust ])' --pure`

and execute the following python file `python main.py`:
```python
# main.py
import tree_sitter, tree_sitter_rust

rust = tree_sitter.Language(tree_sitter_rust.language())
parser = tree_sitter.Parser(rust)

tree = parser.parse(
    bytes(
        """
mod english;

mod english {}

mod english {
    mod greetings {}
    mod farewells {}
}

pub mod english;
        """,
        "utf8"
    )
)

print(tree.root_node)
```

That should output something like:

```
(source_file (mod_item name: (identifier)) (mod_item name: (identifier) body: (declaration_list)) (mod_item name: (identifier) body: (declaration_list (mod_item name: (identifier) body: (declaration_list)) (mod_item name: (identifier) body: (declaration_list)))) (mod_item (visibility_modifier) name: (identifier)))
