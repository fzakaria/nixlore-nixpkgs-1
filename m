From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tree-sitter: incorrect pname for some grammars
Date: Fri, 05 Jul 2024 08:14:22 +0000
Message-ID: <324764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324764
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

__EDIT: skip this and read [the recap](https://github.com/NixOS/nixpkgs/issues/324764#issuecomment-2227340756)__

---

### Describe the bug

The grammars `tree-sitter.builtGrammars.tree-sitter-{org-nvim,markdown-inline}` have a wrong pname: `org-grammar` and `markdown_inline-grammar`, respectively. While the rest of the grammars would have the correct pname; for example `tree-sitter-perl-grammar`.

### Steps To Reproduce
Steps to reproduce the behavior:
```
$ nix eval .#tree-sitter.builtGrammars.tree-sitter-org-nvim.pname
"org-grammar"
$ nix eval .#tree-sitter.builtGrammars.tree-sitter-perl.pname
"tree-sitter-perl-grammar"
```
### Additional context

Discovered during #320783.

Seems to have been introduced in #156911.
Argument `language` seems to never have been used, introduced in cf817454041353a235f02d34245e0873a072f31a.
PR for fixing this coming up.

### Notify maintainers

@Profpatsch

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.11 (Vicuna), 24.11.20240704.1afc544`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.1`
 - channels(mightyiam): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/xxmxxf2s5c4jq98yk5mr9crm2ig4mv28-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

@stepbrobd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324764
