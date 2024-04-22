From: "ChrisEPhifer" <ChrisEPhifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Regression in `tree-sitter-rust-grammar` between `nixos-23.05` and `nixos-23.11`
Date: Mon, 22 Apr 2024 20:50:30 +0000
Message-ID: <306100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306100
X-GitHub-Login: ChrisEPhifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Disclaimer**: I'm quite new to Nix, so apologies in advance if I don't get all of the lingo exactly right!

### Describe the bug

Consider the following Python script, which is a simplified version of a lint we've written for our project:

```python
# min.py

import os
import tree_sitter

from pathlib import Path

_MISSING_DOCS_QUERY = """
(source_file
  (inner_attribute_item
    (attribute
      (identifier) @deny (#eq? @deny "deny")
      arguments:
        (token_tree
          (identifier) @lint_name (#eq? @lint_name "missing_docs")))))
"""


def _tree_sitter_rust_grammar():
    out = []
    for entry in os.environ["buildInputs"].split():
        if "tree-sitter-rust-grammar" in entry:
            out.append(entry)
    if len(out) != 1:
        raise Exception(
            f"Unexpected tree sitter rust grammar candidate list {repr(out)}"
        )
    return Path(out[0])


def _contains_deny_missing_docs(code) -> bool:
    lang = tree_sitter.Language(_tree_sitter_rust_grammar() / "parser", "rust")
    parser = tree_sitter.Parser()
    parser.set_language(lang)
    query = lang.query(_MISSING_DOCS_QUERY)
    return len(query.captures(parser.parse(code).root_node)) != 0


def main():
    yes = [
        b"#![deny(missing_docs)]",
        b"#![deny(foo, missing_docs)] fn blarg() {}",
        b"#![deny(foo)] #![deny(missing_docs)]",
    ]
    no = [b"let x = 12;", b"// #![deny(missing_docs)]"]

    for x in yes:
        assert _contains_deny_missing_docs(x)
    for x in no:
        assert not _contains_deny_missing_docs(x)


if __name__ == "__main__":
    main()
```

To summarize, this script checks that the `#![deny(missing_docs)]` is found in the parse tree using a tree-sitter query.

I put together the following `shell.nix` to run this script reproducibly:

```nix
let
  version = "23.05";
in
{ pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-${version}") { config = {}; overlays = [];} }:
  pkgs.mkShell {
    buildInputs = with pkgs; [
      (python311.withPackages (py: [
        py.py-tree-sitter
      ]))

      tree-sitter-grammars.tree-sitter-rust      
    ];
  }

```

As written, `nix-shell --run "python min.py"` exits successfully. However, if I change to `version = "23.11";`, the script fails on an assertion error for the positive `yes` examples.

I see the following values of `$buildInputs` for each shell environment:

For 23.05:
```
/nix/store/82zk8s70ldhyxhcbb2jf79rixakhg175-python3-3.11.5-env /nix/store/hr26vgsvvbf8fqgjskmsjpr767rj4a2i-tree-sitter-rust-grammar-0.20.8
```

For 23.11:
```
/nix/store/6xa69x6kz9myai93dz0vl5545pmvkvzq-python3-3.11.8-env /nix/store/p7jv4h7ylmx877hkin0mx65kv2fk4s4s-tree-sitter-rust-grammar-0.20.8
```

Which suggests that I'm using `tree-sitter-rust-grammar` version `0.20.8` in both contexts (despite the differences in behavior).

### Steps To Reproduce

See above. TL;DR: Create `min.py` and `shell.nix` in a directory of your choosing with contents as above. Run `nix-shell --run "python min.py"`. Now update the definition of `version` in `shell.nix` to 23.11, and run the same `nix-shell` command. The first run should produce no output / exit successfully, the second should fail with an assertion error.

### Expected behavior

Given the consistency in version numbering, I would have expected identical (but not necessarily correct; see below) behavior running with NixOS `23.05` vs `23.11`.

### Additional context

The underlying cause of the issue seems to be related to [a quite old commit to the Rust tree-sitter grammar](https://github.com/tree-sitter/tree-sitter-rust/commit/79456e6080f50fc1ca7c21845794308fa5d35a51), where the parsing of shebangs was updated. I believe this to be relevant because of additional testing I've done, where in the buggy/broken 23.11 case I inspected the parse trees for some Rust code and observed the first inner attribute being parsed incorrectly as a shebang.

### Notify maintainers

There are a lot of maintainers for the `tree-sitter` ecosystem; looks like @marsam last updated the grammars.

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                        
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.1.0, macOS 13.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306100
